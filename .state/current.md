## Current Milestone

Convert the parent into a workspace-glue repository with independent application repositories.

## Done

- Removed the parent submodule links while preserving the existing worktrees and Git histories as `fitapp-frontend/` and `fitapp-backend/`.
- Added workspace instructions, API contract summary, ignore rules and bootstrap script.

## Next Task

Review and push the parent conversion when ready. Keep application changes in their own repositories.

## Active Blockers / Open Questions

- Backend is Flask, not FastAPI; create a local virtual environment as described in `AGENTS.md`.
- Live deployment and login/AI flow have not been verified after recent app changes.

## Uncommitted / In-Flight Files

- Parent: conversion is committed locally; check `git status` for subsequent changes.
- Frontend: none at conversion.
- Backend: none at conversion.
