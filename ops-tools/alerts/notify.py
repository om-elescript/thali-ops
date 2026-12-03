import os


def send_alert(message: str, dry_run: bool = True) -> dict:
    key = os.getenv("SMS_KEY", "test-key-dry-run")
    if not key:
        raise RuntimeError("Missing SMS_KEY")
    return {"sent": True, "dry_run": dry_run, "message": message}