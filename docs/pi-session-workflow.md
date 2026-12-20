# Pi session workflow

Use `/compact` to stay focused within a task; use `/new` and `.state/current.md` to hand off between tasks. The timings and percentages below are working heuristics, not fixed Pi thresholds or guarantees about recall, quality, or cost.

## Within a task: `/compact`

- Consider compacting at around **40–60% of the context window**, rather than waiting until it is nearly full.
- Compact after a noisy exploration phase—for example, once you've inspected both repos, searched logs, and identified the root cause, before asking Pi to implement the fix.
- Give the summary a focus, for example:

  ```text
  /compact keep the root cause, exact file paths, API schema changes, and current test command; drop raw search output and earlier failed attempts.
  ```

Pi's automatic compaction is configured using token thresholds; it is not fixed to a particular percentage. Compaction reduces the context sent to the model but does not delete the original session entries.

## Trying another approach: `/tree`

When an approach fails, use `/tree` to return to an earlier prompt and branch from there. Optionally summarize what failed so the new branch can avoid repeating it. The old branch remains in the session; it is not erased.

**Important:** `/tree` changes conversation context, not the filesystem or Git state. Review and deliberately handle any code changes from the abandoned approach before continuing.

## Between tasks: update the handoff and `/new`

- After a coherent unit of work—a feature slice, an endpoint and component, or a bug fix—update `.state/current.md` and consider starting a new session. A useful starting cadence is **30–60 minutes** of active work or **one or two compactions**.
- If the session has already been compacted twice and you're starting a new logical task, prefer a handoff and `/new` over a third compaction.
- Check and commit changes in the appropriate child repo(s) when ready; keep the parent handoff current. Don't put secrets in tracked notes.

## Example cycle

1. **Start:** Run `/new`, then ask: “Read `.state/current.md` and check `git -C fitapp-backend status` and `git -C fitapp-frontend status`. Let's build X.”
2. **Explore and plan:** Inspect the relevant repos and agree on an approach. Optionally compact after a noisy investigation.
3. **Implement and verify:** Make the changes, update `docs/api-contract.md` if backend routes or schemas change, and run tests.
4. **Checkpoint:** When ready, commit in the child repo(s), update `.state/current.md`, and use `/new` for the next task.
