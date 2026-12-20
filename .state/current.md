## Current Milestone

Parent converted into a workspace-glue repository with independent application repositories.

## Done

- Removed the parent submodule links while preserving the existing worktrees and Git histories as `fitapp-frontend/` and `fitapp-backend/`.
- Added workspace instructions, API contract summary, ignore rules and bootstrap script.

## Next Task

Take the next requested task. Keep application changes in their own repositories.

## Active Blockers / Open Questions

- Backend is Flask, not FastAPI; create a local virtual environment as described in `AGENTS.md`.
- Live deployment and login/AI flow have not been verified after recent app changes.

## Uncommitted / In-Flight Files

- Parent: check `git status` for subsequent changes.
- Frontend: none at conversion.
- Backend: none at conversion.
