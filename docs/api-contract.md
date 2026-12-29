# API contract

Working summary; update when backend routes or schemas change. See `fitapp-backend/api/index.py` and `fitapp-backend/api/schemas.py` for complete behavior and validation. This is a Flask API, not FastAPI/OpenAPI.

## Base URL and auth

Local server: `http://localhost:5000`; routes begin with `/api`. Vite proxies `/api` to it. Google OAuth starts at `GET /api/auth/google`; its callback redirects to `/auth/callback` on the frontend with a JWT (7-day expiry) in the URL fragment, or to `/login?error=google` if sign-in is cancelled, fails or the email is unverified. Authenticated API calls use `Authorization: Bearer <JWT>`. `GET /api/auth/me` returns the current user; `GET /api/auth/logout` is a no-op: JWTs are stateless, so the client signs out by dropping its token. Configure `DATABASE_URL`, Google OAuth credentials, JWT/session secrets and `FRONTEND_URL`; coach generation also needs `OPENAI_API_KEY`.

## Coach and flows

- `POST /api/coach/chat`: message, optional history and context; returns coach response. Nothing is saved. Coach failures return 502 with `error`.
- `POST /api/coach/flow`: focus, duration and optional context; generates and saves a flow (201).
- `GET /api/coach/flows`: lists the authenticated user's flows.
- `PUT /api/coach/flows/<id>/customization`: saves user order and exercise overrides separately from `routine_data`; send `version`, `blocks` (original `block:index` identifiers) and `edits` keyed by identifier. Returns updated flow; stale version returns 409.
- `DELETE /api/coach/flows/<id>`: deletes the owner's flow (204).

Flow records include `id`, `name`, `target_focus`, `duration_minutes`, `routine_data`, `customization`, `customization_version`, and `created_at`. Routine blocks contain exercises with sets, reps/duration and optional timing. Customization permits sets, reps/duration and active seconds. Consult Pydantic schemas for constraints; validation errors generally return 422.

## Legacy tracking

- `POST /api/users`
- `GET /api/sessions/today`, `GET /api/sessions`, `POST /api/sessions`, `DELETE /api/sessions/<id>`
- `POST /api/sessions/<id>/sets`, `POST /api/sessions/<id>/rounds`
- `GET|PUT /api/users/<id>/settings`, `GET /api/users/<id>/stats`

The current frontend calls none of these endpoints. Stored sets still feed the coach's fatigue context (`coach/memory.py`). `POST /api/users` is unauthenticated. Check the implementation for authorization and payloads before changing them.
