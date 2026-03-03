#!/usr/bin/env python3
"""
Backward-compatible shim.

Use sync-universal-logs.py for Claude + Codex sync.
This file remains so existing command references keep working.
"""

import runpy
from pathlib import Path


def main():
    target = Path(__file__).resolve().parent / "sync-universal-logs.py"
    runpy.run_path(str(target), run_name="__main__")


if __name__ == "__main__":
    main()
