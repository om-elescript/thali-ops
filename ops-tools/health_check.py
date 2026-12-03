import json

import requests
import yaml

with open("thali.yaml") as f:
    cfg = yaml.safe_load(f)

url = f"http://{cfg['host']}:{cfg['port']}/"

try:
    r = requests.get(url, timeout=5)
    r.raise_for_status()
    print(json.dumps({"service": cfg["service"], "status": r.status_code}, indent=2))
except requests.RequestException as err:
    print(f"Thali health check failed: {err}")
    raise SystemExit(1)