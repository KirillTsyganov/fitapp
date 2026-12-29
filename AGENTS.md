# Workspace guide

## Repositories
`fitapp/` tracks workspace glue only. `fitapp-frontend/` (Vue 3, JavaScript, CSS) and `fitapp-backend/` (Python Flask, SQLAlchemy, configured database URL) are independent Git repositories ignored by the parent. The backend uses PostgreSQL configuration in deployment and SQLite in tests; it is not FastAPI. Both deploy to Vercel.

Key places:
- Backend: routes in `api/index.py` (no migration tool: `create_all` adds missing tables but never alters or drops existing ones, so a changed column needs a deliberate step; `scripts/reset_database.py` starts over and keeps accounts), tables in `api/models.py`, validation in `api/schemas.py`, workout history in `api/workouts.py` (body areas in `api/body_areas.py`), AI usage caps in `api/usage.py`, AI prompts, generation and safety rules in `coach/`.
- Frontend: screens in `src/views/`, shared API state in `src/composables/`, timing, customization and pose logic in `src/utils/` (tests in `__tests__/`).

Keep in sync across repos: workout timing (`coach/rules.py` `total_seconds` and `TRANSITION_BUFFER_SECONDS` with `src/utils/flowSteps.js`), block names (`api/schemas.py`, `coach/rules.py`, `flowSteps.js`), body areas (`api/body_areas.py` with `src/utils/bodyAreas.js` and `src/types/coach.ts`), and animation slugs (`api/animations.py` with `src/assets/poses/poseLibrary.json`; checked by `tests/test_animations.py`). Coach requests must finish within the 60s `maxDuration` in the backend `vercel.json`; see `coach/config.py`.

Use `git -C fitapp-frontend ...` or `git -C fitapp-backend ...` for app changes. Parent `git diff` and `git commit` do not include application changes. When searching, provide explicit paths, e.g. `rg 'pattern' fitapp-frontend/` or `rg 'pattern' fitapp-backend/`.

`docs/api-contract.md` is the workspace API contract; update it when backend routes or schemas change. The implementation and schemas in the backend are authoritative for runtime behavior.

## Commit and push
Once requested work is complete and appropriately tested, commit and push the intended changes in each affected repository (`fitapp/`, `fitapp-frontend/`, and/or `fitapp-backend/`) without asking for confirmation. Routine updates to `.state/current.md` are an exception: leave them local unless they are worth sharing or the user explicitly requests a commit or push. Check each repository's status and avoid including unrelated changes, including local handoff updates. These repos are independent: push each changed repo separately. Report what was tested and any limitations. Do not force-push or overwrite remote work without specific approval; if tests fail or a normal push is rejected, report the issue rather than claiming completion.

## Development and tests
- Frontend, from `fitapp-frontend/`: `npm install`, `npm run dev`, `npm test`, `npm run build`. Vite proxies `/api` to `http://localhost:5000`.
- Backend, from `fitapp-backend/`: create a local environment with `python3 -m venv .venv`, activate it with `. .venv/bin/activate`, and install dependencies with `pip install -r requirements.txt`. Run `python api/index.py` and test with `python -m unittest discover -s tests` (or `.venv/bin/python -m unittest discover -s tests` without activating; system Python lacks the dependencies).
- Localhost without credentials: `DEV_LOGIN=1 python api/index.py` plus `npm run dev`, then "Local dev sign-in". It uses SQLite (`local.db`); the coach also needs `OPENAI_API_KEY`. Keep the local fallbacks unreachable from real deployments (`IS_LOCAL` in `api/index.py`, `tests/test_local_mode.py`).
- The `overrides` entry in the frontend `package.json` keeps `workbox-build` on a patched `glob`; remove it once `workbox-build` depends on one itself.

## Handoff
Read `.state/current.md` at session start. Update it before concluding a session or running `/new`, but do not automatically commit or push routine handoff updates; be selective about sharing them. The file is tracked, so preserve any local changes and never put secrets in it.
