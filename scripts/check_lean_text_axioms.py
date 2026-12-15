#!/usr/bin/env python3
"""Check a pure plain-text Lean #print axioms log, not the proof itself."""
import argparse
import json
from pathlib import Path
import re
import sys

NAME = re.compile(r"[A-Za-z_][A-Za-z0-9_']*(?:\.(?:[A-Za-z_][A-Za-z0-9_']*|[0-9]+))*")
REPORT = re.compile(r"'(.+)' (does not depend on any axioms|depends on axioms: \[(.*)\])")
MAX_BYTES = 1024 * 1024


def check_reports(raw, declarations, allowed):
    """Require one exact report per selected simple name; reject all extra output."""
    names = list(declarations)
    allow = list(allowed)
    if not names or len(set(names)) != len(names) or not all(NAME.fullmatch(n) for n in names):
        raise ValueError("select distinct simple qualified declaration names")
    if len(set(allow)) != len(allow) or not all(NAME.fullmatch(n) for n in allow):
        raise ValueError("allowlist requires distinct simple qualified axiom names")
    if len(raw) > MAX_BYTES:
        raise ValueError("report exceeds 1 MiB")
    seen = {}
    for number, line in enumerate(raw.decode("utf-8").splitlines(), 1):
        if not line.strip():
            continue
        match = REPORT.fullmatch(line)
        if not match:
            raise ValueError(f"line {number}: unexpected non-report output")
        name, _, body = match.groups()
        if name not in names or name in seen:
            raise ValueError(f"line {number}: unexpected or duplicate declaration {name!r}")
        deps = [] if body is None else [x.strip() for x in body.split(",")]
        if not all(NAME.fullmatch(x) for x in deps) or len(set(deps)) != len(deps):
            raise ValueError(f"line {number}: malformed axiom list")
        seen[name] = deps
    missing = [n for n in names if n not in seen]
    if missing:
        raise ValueError(f"missing reports: {', '.join(missing)}")
    return [{"declaration": name, "axioms": seen[name],
             "outside_allowlist": sorted(set(seen[name]) - set(allow))} for name in names]


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("log", type=Path)
    parser.add_argument("--declaration", action="append", required=True)
    parser.add_argument("--allow-axiom", action="append", default=[])
    args = parser.parse_args(argv)
    try:
        with args.log.open("rb") as stream:
            rows = check_reports(stream.read(MAX_BYTES + 1), args.declaration, args.allow_axiom)
    except (OSError, ValueError) as exc:
        print(f"invalid axiom report: {exc}", file=sys.stderr)
        return 1
    outside = any(row["outside_allowlist"] for row in rows)
    print(json.dumps({"status": "outside-allowlist" if outside else "within-allowlist",
                      "reports": rows}, indent=2))
    return 2 if outside else 0


if __name__ == "__main__":
    raise SystemExit(main())
