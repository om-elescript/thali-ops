## Goal
Send an SMS alert when backup.sh fails.

## Constraints
- Python in `ops-tools/alerts/` only
- Read API key from env var `SMS_KEY`; never hard-code or print it

## Done when
- `uv run python -m pytest` passes, including `tests/test_alerts.py`
- A failed dry run sends exactly one test alert

## Don't
- Touch `scripts/backup.sh` or any file outside `ops-tools/alerts/`

## Report
- Files changed, how you tested, anything unsure