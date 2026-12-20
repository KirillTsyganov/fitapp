## Current Milestone

Improve flow customization UX in the independent frontend repository.

## Done

- Replaced the inline exercise editor with a modal and reorder arrows with drag handles and keyboard controls.
- Added a visible reset-order control in the flow overview. It restores the coach's exercise order and sections while preserving exercise edits; save changes to persist a reset of saved order. The existing full-plan restore also resets exercise settings.
- The existing backend customization API stores both exercise order and edits; no API change was needed.
- Frontend tests (108) and production build passed. Changes were committed and pushed in frontend commits `a34ea41` and `6f75709`.
- Reordering across sections requires confirmation; the runner uses the customized order. Saved changes are versioned and conflicts require reloading.

## Vue file inventory

All paths below are relative to `fitapp-frontend/src/`. Views are route-level screens; components are reusable UI pieces.

| File | Route / purpose | Description |
| --- | --- | --- |
| `App.vue` | App shell | Loads the current view, navigation and startup state; hides navigation during immersive workouts. |
| `views/LoginView.vue` | `/login` | Google sign-in page. |
| `views/AuthCallbackView.vue` | `/auth/callback` | Completes sign-in and redirects. |
| `views/CoachView.vue` | `/coach` | AI coach chat and flow generation. |
| `views/FlowsLibraryView.vue` | `/flows` | My Flows: search, filter, open and delete saved flows. |
| `views/FlowDetailView.vue` | `/flows/:id` | Flow overview, exercise editing and reordering, reset, save and start. |
| `views/FlowRunnerView.vue` | `/flows/:id/run` | Guided workout player, timer, animation and controls. |
| `views/MovementLibraryView.vue` | `/movement-library` | Browse and preview movement animations. |
| `components/BrandLogo.vue` | Branding | Quokka logo and name. |
| `components/ExerciseRow.vue` | Exercise display | Exercise summary and details preview with animation and cues. |
| `components/FlowCardPreview.vue` | Flow card | Linked flow summary used in the library and coach chat. |
| `components/FlowLibraryCard.vue` | Library card | Flow card with press-and-hold and keyboard-accessible delete actions. |
| `components/NavBar.vue` | Navigation | Responsive sidebar, account information and sign-out. |
| `components/NavIcon.vue` | Navigation | SVG navigation icons. |
| `components/StickmanPlayer.vue` | Animation | Renders and animates movement illustrations. |
| `components/TimerRing.vue` | Timer | Circular progress display for workout timing. |

## Next Task

Take the next requested task. Keep application changes in their own repositories.

## Active Blockers / Open Questions

- Flow customization UI has not been manually checked in a browser or on a touch device.
- The parent remote uses HTTPS; in this environment SSH worked using a temporary Git URL rewrite.
- A real Google sign-in and AI flow on the deployed app remain unverified; earlier local authentication checks used mocks.

## Uncommitted / In-Flight Files

- Check each repository's `git status` for subsequent changes.
