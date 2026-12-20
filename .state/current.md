## Current Milestone

Parent converted into a workspace-glue repository with independent application repositories.

## Done

- Removed the parent submodule links while preserving the existing worktrees and Git histories as `fitapp-frontend/` and `fitapp-backend/`.
- Added workspace instructions, API contract summary, ignore rules and bootstrap script.
- Checked local authentication: mocked Google callback and token validation, plus frontend signed-out and callback routing, passed.
- Added Pi session workflow notes in `docs/pi-session-workflow.md`.
- Documented automatic commit and push after testing for each affected repository.

## Next Task

Take the next requested task. Keep application changes in their own repositories.

## Active Blockers / Open Questions

- Backend is Flask, not FastAPI; create a local virtual environment as described in `AGENTS.md`.
- A real Google sign-in and AI flow on the deployed app remain unverified; the local authentication checks used mocks.

## Uncommitted / In-Flight Files

- Parent: check `git status` for subsequent changes.
- Frontend: none at conversion.
- Backend: none at conversion.
