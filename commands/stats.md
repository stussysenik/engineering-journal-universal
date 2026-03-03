Show engineering-journal usage statistics with token counts and available cost estimates.

Usage: `/stats [date-range]`

Examples:
- `/stats` - All time statistics
- `/stats 7d` - Last 7 days
- `/stats 30d` - Last 30 days
- `/stats last-month` - Previous month
- `/stats this-month` - Current month

```bash
python3 "__JOURNAL_DIR__/sync-universal-logs.py" --stats $ARGUMENTS
```
