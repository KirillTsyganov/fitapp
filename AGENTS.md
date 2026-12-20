# Workspace guide

## Repositories
`fitapp/` tracks workspace glue only. `fitapp-frontend/` (Vue 3, JavaScript, CSS) and `fitapp-backend/` (Python Flask, SQLAlchemy, configured database URL) are independent Git repositories ignored by the parent. The backend uses PostgreSQL configuration in deployment and SQLite in tests; it is not FastAPI.

Use `git -C fitapp-frontend ...` or `git -C fitapp-backend ...` for app changes. Parent `git diff` and `git commit` do not include application changes. When searching, provide explicit paths, e.g. `rg 'pattern' fitapp-frontend/` or `rg 'pattern' fitapp-backend/`.

`docs/api-contract.md` is the workspace API contract; update it when backend routes or schemas change. The implementation and schemas in the backend are authoritative for runtime behavior.

## Commit and push
Once requested work is complete and appropriately tested, commit and push the intended changes in each affected repository (`fitapp/`, `fitapp-frontend/`, and/or `fitapp-backend/`) without asking for confirmation. Routine updates to `.state/current.md` are an exception: leave them local unless they are worth sharing or the user explicitly requests a commit or push. Check each repository's status and avoid including unrelated changes, including local handoff updates. These repos are independent: push each changed repo separately. Report what was tested and any limitations. Do not force-push or overwrite remote work without specific approval; if tests fail or a normal push is rejected, report the issue rather than claiming completion.

## Development and tests
- Frontend, from `fitapp-frontend/`: `npm install`, `npm run dev`, `npm test`, `npm run build`. Vite proxies `/api` to `http://localhost:5000`.
- Backend, from `fitapp-backend/`: create a local environment with `python3 -m venv .venv`, activate it with `. .venv/bin/activate`, and install dependencies with `pip install -r requirements.txt`. Run `python api/index.py` and test with `python -m unittest discover -s tests`. Configure `DATABASE_URL` and other credentials as needed to run the server; see `docs/api-contract.md`.

## Handoff
Read `.state/current.md` at session start. Update it before concluding a session or running `/new`, but do not automatically commit or push routine handoff updates; be selective about sharing them. The file is tracked, so preserve any local changes and never put secrets in it.
