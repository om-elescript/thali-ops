from alerts.notify import send_alert


def test_failed_dry_run_sends_one_alert():
    res = send_alert("backup.sh failed", dry_run=True)
    assert res["sent"] is True
    assert res["dry_run"] is True