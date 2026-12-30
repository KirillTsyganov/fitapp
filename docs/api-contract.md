# API contract

Working summary; update when backend routes or schemas change. See `fitapp-backend/api/index.py` and `fitapp-backend/api/schemas.py` for complete behavior and validation. This is a Flask API, not FastAPI/OpenAPI.

## Base URL and auth

Local server: `http://localhost:5000`; routes begin with `/api`. Vite proxies `/api` to it. Google OAuth starts at `GET /api/auth/google`; its callback redirects to `/auth/callback` on the frontend with a JWT (7-day expiry) in the URL fragment, or to `/login?error=google` if sign-in is cancelled, fails or the email is unverified. Authenticated API calls use `Authorization: Bearer <JWT>`. `GET /api/auth/me` returns the current user. JWTs are stateless: the client signs out by dropping its token. `GET /api/auth/dev` signs in a local test user; it exists only with SQLite, off Vercel and with `DEV_LOGIN=1`. Deployments need `DATABASE_URL`, Google OAuth credentials, `JWT_SECRET_KEY`, `SECRET_KEY` and `FRONTEND_URL` (localhost needs none of them; see `fitapp-backend/README.md`); coach generation also needs `OPENAI_API_KEY`.

## Coach and flows

- `POST /api/coach/chat`: `message` and optional `conversation_id` (omit it to start a new chat). The server keeps the history. Returns `conversation` (`id`, `title`, `updated_at`) and `message` (`id`, `role`, `content`, `flow`). The coach asks what it needs, lists exercises, and creates and saves the flow itself once the user agrees; `flow` is then the flow record, otherwise null. The server rejects a flow when no exercises were listed since the previous one. Changes make a new flow and never edit an existing one. 404 for an unknown chat; coach failures return 502 with `error` and store nothing.
- `GET /api/coach/conversations`: the user's chats, most recently used first.
- `GET /api/coach/conversations/<id>`: one chat with all `messages`. `flow` is null when the flow was deleted.
- `DELETE /api/coach/conversations/<id>`: deletes a chat (204). Flows created in it stay.
- `POST /api/coach/flows`: `{"routine": <routine with blocks>}` saves a finished routine unchanged (201), without AI use, such as an exercise entered by hand (`rpe` optional).
- `GET /api/coach/flows`: lists the authenticated user's flows; stored flows that do not match the current schema are left out.
- `PUT /api/coach/flows/<id>/customization`: saves user order and exercise overrides separately from `routine_data`; send `version`, `blocks` (original `block:index` identifiers) and `edits` keyed by identifier. Returns updated flow; stale version returns 409.
- `DELETE /api/coach/flows/<id>`: deletes the owner's flow (204).

The chat endpoint has per-user and app-wide usage caps (`api/usage.py`). A reached cap returns 429 with `error`, `retry_after_seconds` and a `Retry-After` header.

Flow records include `id`, `name`, `target_focus`, `duration_minutes`, `routine_data`, `customization`, `customization_version`, and `created_at`. Routine blocks contain exercises with sets, reps/duration, timing, and `primary_areas`/`secondary_areas` (values in `api/body_areas.py`). Customization permits sets, reps/duration and active seconds. Consult Pydantic schemas for constraints; validation errors generally return 422.

`animation_slug` is one of the values in `api/animations.py` or null; unknown values are read as null.

- `POST /api/animation-gaps`: `flow_id` and `exercises` (original `block:index` identifiers) the app could not illustrate. Stores each exercise name once per user, with details taken from the saved flow, and ignores unknown identifiers. Returns 204; 404 for an unknown flow.

## Workouts

- `POST /api/workouts`: `client_id` (unique per workout, makes retries safe), `flow_id`, `elapsed_seconds` (real time, without pauses or skipped parts) and `sets_completed` (`{"block:index": sets}`, original identifiers). Works for finished and partial workouts. Returns 201, or 200 with the first record when repeated; 404 for an unknown flow; 422 when no set was done. The server takes exercises and body areas from the stored flow. History is kept when a flow is deleted.
- `POST /api/activities`: training done outside the app. `client_id`, `name`, `modality`, `minutes` (1-600), `primary_areas` (at least one), optional `secondary_areas`, `sets` (otherwise estimated at one per 5 minutes, up to 12) and `performed_at` (with time zone, within the last year). Returns 201, or 200 when repeated.
- `DELETE /api/workouts/<id>`: removes any entry from the user's history (204).
- `GET /api/body`: sessions and minutes for 7 and 28 days, sets per body area, `low_attention` areas (once `balance_known`), and the 20 latest entries. It is the same summary the coach receives.
