---
name: engineering-journal
description: Generate or update a personal engineering journal from local Claude Code and Codex activity logs. Use when the user asks for daily summaries, historical ranges, usage stats, or what was built across sessions.
---

# Engineering Journal

Run the local journal pipeline and summarize results.

## Quick Commands

Prefer this repo install path:

```bash
python3 ~/.engineering-journal/engineering-journal-universal/sync-universal-logs.py
python3 ~/.engineering-journal/engineering-journal-universal/summary.py --compact
```

Useful variants:

```bash
python3 ~/.engineering-journal/engineering-journal-universal/summary.py
python3 ~/.engineering-journal/engineering-journal-universal/summary.py --date YYYY-MM-DD --compact
python3 ~/.engineering-journal/engineering-journal-universal/summary.py --range-relative 7d
python3 ~/.engineering-journal/engineering-journal-universal/sync-universal-logs.py --stats
```

## Workflow

1. Sync first with `sync-universal-logs.py`.
2. Pick output mode:
- `--compact` for quick daily scan.
- default output for full narrative.
- `--range-relative` or `--range` for multi-day rollups.
3. If no data appears, verify local sources exist:
- `~/.claude/projects/` for Claude Code.
- `~/.codex/sessions/` for Codex.
4. If needed, run installer:

```bash
bash ~/.engineering-journal/engineering-journal-universal/install.sh
```
