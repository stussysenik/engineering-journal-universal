# Operations

## Local setup

```bash
./install.sh
```

Installer behavior:

- Installs project in `~/.engineering-journal/engineering-journal-universal` (if run from curl)
- Installs Claude commands to `~/.claude/commands`
- Rewrites command templates with absolute local path
- Installs Codex skill to `~/.codex/skills/engineering-journal`
- Performs full sync reset and prints stats

## Daily usage

```bash
python3 ~/.engineering-journal/engineering-journal-universal/sync-universal-logs.py
python3 ~/.engineering-journal/engineering-journal-universal/summary.py --compact
```

## Range reporting

```bash
python3 ~/.engineering-journal/engineering-journal-universal/summary.py --range-relative 7d
python3 ~/.engineering-journal/engineering-journal-universal/summary.py --range 2026-03-01 2026-03-03
```

## Troubleshooting

### No logs found

- Confirm Claude source exists: `~/.claude/projects`
- Confirm Codex source exists: `~/.codex/sessions`
- Run `python3 sync-universal-logs.py --reset`

### Slash commands not running expected path

- Re-run `./install.sh` so command templates get re-rendered
- Inspect generated files in `~/.claude/commands`

### Codex skill not visible

- Ensure `~/.codex/skills/engineering-journal` exists
- Restart Codex app/session

## Safety notes

- This tool reads local logs and writes local summaries only.
- No outbound sync or telemetry is required by the core scripts.
