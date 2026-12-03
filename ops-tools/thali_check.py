import argparse
import json
import sys


def check_service(name: str, healthy: bool) -> str:
    return "ok" if healthy else "FAIL timeout"

def main(argv=None) -> int:
    p = argparse.ArgumentParser()
    p.add_argument("--env", default="staging")
    p.add_argument("--json", action="store_true")
    args = p.parse_args(argv)

    results = {
        "frontend": check_service("frontend", True),
        "api": check_service("api", True),
        "redis": check_service("redis", args.env != "broken"),
    }
    if args.json:
        print(json.dumps(results))
    else:
        for svc, st in results.items():
            print(f"{svc:<10} {st}")
    return 0 if all(v == "ok" for v in results.values()) else 1

if __name__ == "__main__":
    sys.exit(main())