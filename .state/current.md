## Current Milestone

Improve flow customization UX in the independent frontend repository.

## Done

- Replaced the inline exercise editor with a modal dialog in the flow detail view.
- Replaced reorder arrows with a pointer drag handle and keyboard reordering; moves across sections retain fixed section sizes and require confirmation.
- Added reorder utility coverage. Frontend tests and production build passed.
- Parent remains a workspace-glue repository; frontend and Flask backend are independent repositories.

## Next Task

Take the next requested task. Keep application changes in their own repositories.

## Active Blockers / Open Questions

- Dragging and the dialog have not been manually checked in a browser or on a touch device.
- This environment initially lacked GitHub's SSH host key; its fingerprint was verified against GitHub's documentation and added to `~/.ssh/known_hosts`. The parent remote uses HTTPS and may need SSH or HTTPS credentials for future pushes.
- A real Google sign-in and AI flow on the deployed app remain unverified; earlier local authentication checks used mocks.

## Uncommitted / In-Flight Files

- Check each repository's `git status` for subsequent changes.
