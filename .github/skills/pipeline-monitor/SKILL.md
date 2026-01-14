---
name: pipeline-monitor
description: Monitor GitHub Actions workflow runs efficiently. Use when you need to wait for a workflow/pipeline to complete instead of using repeated sleep commands. Handles workflow status checking, error reporting, and automatic polling until completion or failure.
---

# Pipeline Monitor

Monitor GitHub Actions workflow runs efficiently with automatic polling until completion.

## When to Use This Skill

Use this skill when:
- Triggering a GitHub Actions workflow and need to wait for results
- Checking if a deployment or CI/CD pipeline has completed
- Monitoring infrastructure deployments via GitHub Actions
- Avoiding manual sleep commands and repeated status checks

## Core Workflow

### 1. Monitor a Workflow Run

After triggering a workflow, use the provided PowerShell script to monitor it:

```powershell
.\scripts\monitor-workflow.ps1 -Owner "htekdev" -Repo "video-clipper" -WorkflowFile "infrastructure.yml"
```

The script will:
1. Find the most recent run of the specified workflow
2. Poll every 10 seconds until completion
3. Display real-time status updates
4. Show final status (success/failure)
5. Exit with appropriate error code

### 2. Monitor Specific Run by ID

If you have a specific run ID:

```powershell
.\scripts\monitor-workflow.ps1 -Owner "htekdev" -Repo "video-clipper" -RunId 12345678
```

### 3. Get Error Logs on Failure

When a workflow fails, the script automatically shows:
- Which jobs failed
- Error messages from failed steps
- Link to view full logs in GitHub

## Script Parameters

The `monitor-workflow.ps1` script accepts:

- `-Owner`: Repository owner (required if using -WorkflowFile)
- `-Repo`: Repository name (required if using -WorkflowFile)
- `-WorkflowFile`: Workflow file name (e.g., "infrastructure.yml")
- `-RunId`: Specific run ID to monitor
- `-PollInterval`: Seconds between checks (default: 10)
- `-Timeout`: Maximum wait time in seconds (default: 1800 = 30 minutes)

## Integration Pattern

When executing deployment workflows:

1. Trigger the workflow (via push, manual trigger, etc.)
2. Immediately call the monitor script
3. Script handles all polling and status updates
4. Continue with next steps only after completion

Example integration:

```powershell
# Trigger deployment
git push origin main

# Monitor until complete
.\scripts\monitor-workflow.ps1 -Owner "owner" -Repo "repo" -WorkflowFile "deploy.yml"

# Continue with post-deployment steps
# This only runs after workflow completes
Write-Host "Deployment complete! Running verification..."
```

## Error Handling

The script exits with:
- **0**: Workflow completed successfully
- **1**: Workflow failed
- **2**: Timeout reached
- **3**: Workflow not found or other error

Use PowerShell's `$LASTEXITCODE` to check the result and handle accordingly.
