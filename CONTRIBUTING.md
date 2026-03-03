# Contributing

## Development rules

- Keep scripts portable across macOS/Linux where possible.
- Preserve backward compatibility for `sync-native-logs.py`.
- Avoid hardcoded Desktop paths; prefer script-relative or env-derived paths.

## Local checks

Run before PR:

```bash
python3 -m py_compile sync-universal-logs.py sync-native-logs.py summary.py
python3 sync-universal-logs.py --stats > /dev/null
python3 summary.py --help > /dev/null
bash -n install.sh
```

## Pull request expectations

- Describe user-visible behavior changes.
- Add/update docs in `docs/` when behavior changes.
- Keep changes scoped and reversible.
