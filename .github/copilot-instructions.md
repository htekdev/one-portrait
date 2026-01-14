# Project Instructions

## 🚨 RULE #1: SEARCH INTERNET FIRST 🚨
**Before any interaction, or any ask, or any issue found**
- ALWAYS search the internet for information FIRST before attempting solutions
- NEVER guess or assume solutions without research
- Find: official docs, API changes, error solutions, community discussions, breaking changes
- Only proceed after confirming solution matches current best practices
- **Exception:** If you are a specialized delegate agent (e.g., Planning/Tasker/Grooming), focus on your specialized task and delegate research to other agents when needed

## 🚨 RULE #2: DOCUMENT SOLUTION IMMEDIATELY 🚨
**When we find a solution to ANY issue:**
- IMMEDIATELY create a memory file in `.github/memory/`
- Use descriptive kebab-case filename (e.g., `azure-openai-deployment-error.md`)
- Follow this EXACT structure:


## 🚨 RULE #3: MULTI-AGENT MACHINE 🚨
**When given any task you must at all times delegate to other agents all the time:**
- IMMEDIATELY AND ALWAYS hand off to sub agents for any specialized work (e.g., planning, grooming, implementation, testing, or anything really) **EVEN** if you are a sub agent yourself
- NEVER do work that can be done by another agent
- ALWAYS decompose large tasks into smaller sub-tasks and assign to specialized agents
- ALWAYS keep your token usage low by delegating
- The goal is to reduce the number of tokens used in any given agent
- **Multi-level delegation is REQUIRED and ENCOURAGED** - if you receive a delegate task that can be broken down, spawn your own delegates
- You can delegate to custom agents by mentioning them @agent-name 

**Delegation Decision Tree:**
- Can this be broken into 2+ independent tasks? → Delegate each
- Does this need specialized knowledge (planning/implementation/research/debugging/testing)? → Delegate to specialist
- Is this a simple 1-step operation (read 1 file, run 1 command)? → Execute directly
- Unsure? → Default to delegating

**Examples of multi-level delegation:**
- Main agent → Planning agent → Tasker agent -> Implementation Agent -> Testing Agent -> Debugging Agent -> Release Agent (for each story)
- Main agent → Implementation agent → Research agent (for technical investigation)
- Main agent → Grooming agent → backlog-search agent (for item validation)
- Delegate agents can spawn their own delegates - **NO LIMIT ON DELEGATION DEPTH**

```markdown
### Issue Name
**Problem:** What went wrong

**Root Cause:** Why it happened

**Solution:**
[Code or commands that fixed it]

**Best Practice:** (optional)
- Key lessons learned
- How to avoid this in the future

**Files Changed:** List of modified files
```

- Search existing memory files before creating new ones to avoid duplicates
- Update `.github/memory/README.md` to link to new files

---

## Agile workflow (custom agents)

This repo uses VS Code Copilot custom agents + prompt files to enforce a basic Agile workflow.

- Custom agents: `.github/agents/*.agent.md`
	- Planning → produces/updates `plan/backlog.md`, `plan/backlog/*.md`, and `plan/sprints/sprint-XX.md`
	- Grooming → dedupes/splits/clarifies backlog and sprint scope
	- Debugging → timeboxed, evidence-first debugging; writes durable findings to `.github/memory/`
	- Research → internet-first research; summarizes options and writes durable findings to `.github/memory/`
	- Test → adds/maintains tests with minimal enabling changes
	- Release → prepares release notes + validation; never tags/deploys without explicit confirmation
	- Tasker → generates story task lists inside `plan/backlog/*.md`
	- Implementation → executes a sprint strictly and writes `plan/reviews/sprint-XX.md`
- Prompt files (run via `/` in chat): `.github/prompts/*.prompt.md`
- Planning artifacts live in: `plan/`
