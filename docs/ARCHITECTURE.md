# Architecture

## Data flow

1. `sync-universal-logs.py` scans both local sources.
2. Raw provider-specific entries are normalized into common event records.
3. Events are grouped by date and appended to `logs/YYYY-MM-DD.jsonl`.
4. Token totals are aggregated into `logs/.stats.json`.
5. `summary.py` reads normalized logs and renders compact/full/range journal views.

## Sources

### Claude Code

- Root: `~/.claude/projects`
- Parses message events, tool usage, and token usage
- Produces actions like:
  - `user_prompt`
  - `created_file`
  - `modified_file`
  - `command`
  - `task_planned`
  - `task_completed`
  - `research`
  - `web_research`

### Codex

- Root: `~/.codex/sessions`
- Parses session, response item, function calls, tool-call patches, and token counters
- Maps function calls into journal actions (command/research/task/file events)
- Tracks cumulative token counters incrementally per session file

## State files

- `.sync-state.json`
  - last-read positions per source file
  - cached Codex token totals for delta computation
- `logs/.stats.json`
  - aggregated token and cost stats
- `logs/YYYY-MM-DD.jsonl`
  - normalized per-day event stream

## Compatibility strategy

- `sync-native-logs.py` is retained as a shim to preserve old command integrations.
- All active logic lives in `sync-universal-logs.py`.
