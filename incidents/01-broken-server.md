# Incident 01: Broken Server Triage
- **Symptom:** `/opt/thali/current/start.sh` failed with `Permission denied`.
- **Checks:** Verified logs, disk (`df -h`), memory (`free -h`), ports (`ss -tlnp`), and permissions (`ls -l`).
- **Fix:** `chmod 755 /opt/thali/current/start.sh`
- **Verified:** Script executed cleanly (`Thali API healthy`).