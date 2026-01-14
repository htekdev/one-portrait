[CmdletBinding()]
param(
    [Parameter(Mandatory=$false)]
    [string]$Owner,
    
    [Parameter(Mandatory=$false)]
    [string]$Repo,
    
    [Parameter(Mandatory=$false)]
    [string]$WorkflowFile,
    
    [Parameter(Mandatory=$false)]
    [string]$RunId,
    
    [Parameter(Mandatory=$false)]
    [int]$PollInterval = 10,
    
    [Parameter(Mandatory=$false)]
    [int]$Timeout = 1800
)

# Validate parameters
if (-not $RunId -and (-not $Owner -or -not $Repo -or -not $WorkflowFile)) {
    Write-Error "Either -RunId or (-Owner, -Repo, -WorkflowFile) must be provided"
    exit 3
}

# Check if gh CLI is available
try {
    $null = Get-Command gh -ErrorAction Stop
} catch {
    Write-Error "GitHub CLI (gh) is not installed or not in PATH"
    exit 3
}

# Get the run ID if not provided
if (-not $RunId) {
    Write-Host "Finding latest run for workflow: $WorkflowFile" -ForegroundColor Cyan
    $runs = gh run list --repo "$Owner/$Repo" --workflow $WorkflowFile --limit 1 --json databaseId | ConvertFrom-Json
    
    if (-not $runs -or $runs.Count -eq 0) {
        Write-Error "No runs found for workflow: $WorkflowFile"
        exit 3
    }
    
    $RunId = $runs[0].databaseId
    Write-Host "Monitoring run ID: $RunId" -ForegroundColor Cyan
}

$startTime = Get-Date
$lastStatus = $null

Write-Host ""
Write-Host "Monitoring workflow run..." -ForegroundColor Green
Write-Host "Press Ctrl+C to stop monitoring (workflow will continue running)" -ForegroundColor Yellow
Write-Host ""

while ($true) {
    # Check timeout
    $elapsed = (Get-Date) - $startTime
    if ($elapsed.TotalSeconds -gt $Timeout) {
        Write-Error "Timeout reached after $Timeout seconds"
        exit 2
    }
    
    # Get run status
    $runInfoCmd = "gh run view $RunId"
    if ($Owner -and $Repo) {
        $runInfoCmd += " --repo $Owner/$Repo"
    }
    $runInfoCmd += " --json status,conclusion,name,workflowName,createdAt,updatedAt"
    
    $runInfo = Invoke-Expression $runInfoCmd | ConvertFrom-Json
    
    if (-not $runInfo) {
        Write-Error "Failed to get run information for run ID: $RunId"
        exit 3
    }
    
    $status = $runInfo.status
    $conclusion = $runInfo.conclusion
    $workflowName = $runInfo.workflowName
    
    # Show status update if changed
    if ($status -ne $lastStatus) {
        $timestamp = Get-Date -Format "HH:mm:ss"
        Write-Host "[$timestamp] Status: $status" -ForegroundColor Cyan
        $lastStatus = $status
    }
    
    # Check if completed
    if ($status -eq "completed") {
        Write-Host ""
        Write-Host "Workflow completed!" -ForegroundColor Green
        Write-Host "Name: $workflowName"
        Write-Host "Conclusion: $conclusion"
        
        if ($conclusion -eq "success") {
            Write-Host ""
            Write-Host "SUCCESS: Workflow succeeded!" -ForegroundColor Green
            exit 0
        } else {
            Write-Host ""
            Write-Host "FAILED: Workflow failed with conclusion: $conclusion" -ForegroundColor Red
            Write-Host ""
            Write-Host "Fetching error logs..." -ForegroundColor Yellow
            
            # Get failed jobs
            $jobsCmd = "gh run view $RunId"
            if ($Owner -and $Repo) {
                $jobsCmd += " --repo $Owner/$Repo"
            }
            $jobsCmd += " --json jobs"
            $jobs = Invoke-Expression $jobsCmd | ConvertFrom-Json
            
            foreach ($job in $jobs.jobs) {
                if ($job.conclusion -eq "failure") {
                    Write-Host ""
                    Write-Host "Failed Job: $($job.name)" -ForegroundColor Red
                    
                    # Show failed steps
                    foreach ($step in $job.steps) {
                        if ($step.conclusion -eq "failure") {
                            Write-Host "  Failed Step: $($step.name)" -ForegroundColor Red
                        }
                    }
                }
            }
            
            Write-Host ""
            $url = "https://github.com/$Owner/$Repo/actions/runs/$RunId"
            Write-Host "View full logs at: $url" -ForegroundColor Yellow
            exit 1
        }
    }
    
    # Wait before next poll
    Start-Sleep -Seconds $PollInterval
}
