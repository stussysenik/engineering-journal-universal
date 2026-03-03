# Engineering Journal Universal

Personal engineering journal tooling that merges local activity from both Claude Code and Codex into one daily timeline.

## Why this exists

Both tools produce rich local logs, but day-to-day progress is hard to audit across assistants and projects. This project creates one normalized journal so you can answer:

- What did I actually build today?
- Which projects moved?
- How much model usage did I burn?
- What happened over the last 7/30 days?

## Features

- Universal sync from:
  - `~/.claude/projects/**/*.jsonl`
  - `~/.codex/sessions/**/*.jsonl`
- Daily normalized logs at `logs/YYYY-MM-DD.jsonl`
- Compact and full engineering journal summaries
- Range summaries (`7d`, `30d`, specific dates)
- Usage stats and model breakdowns
- Claude slash command templates
- Codex skill package (`$engineering-journal`)

## Repository layout

- `sync-universal-logs.py`: main Claude + Codex sync engine
- `sync-native-logs.py`: backward-compatible shim
- `summary.py`: journal rendering and range outputs
- `commands/`: Claude command templates (installed with path substitution)
- `skills/engineering-journal/`: Codex skill files
- `docs/`: architecture and operations docs
- `.github/`: CI and collaboration standards

## Quick start

### 1. Install

```bash
./install.sh
```

### 2. Sync and inspect

```bash
python3 ~/.engineering-journal/engineering-journal-universal/sync-universal-logs.py
python3 ~/.engineering-journal/engineering-journal-universal/summary.py --compact
python3 ~/.engineering-journal/engineering-journal-universal/sync-universal-logs.py --stats
```

## CLI reference

```bash
python3 sync-universal-logs.py --reset
python3 sync-universal-logs.py --stats
python3 summary.py --compact
python3 summary.py --date 2026-03-03 --compact
python3 summary.py --range-relative 7d
python3 summary.py --range 2026-02-01 2026-02-29
```

## Documentation

- Architecture: `docs/ARCHITECTURE.md`
- Operations: `docs/OPERATIONS.md`
- Contributing: `CONTRIBUTING.md`
- Security: `SECURITY.md`

## License

MIT
