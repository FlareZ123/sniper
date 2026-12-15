#!/usr/bin/env python3
"""Exhaust every possible support size for the four-site K=6 q=(4,4,8,8) profile.

For B mutual site pairs, the two unit sites and n supported saturated vertices
consume at least 2(n+2) actual tags. Since the exact total is 48-4B, n<=22-2B.
Each q=8 residual row, together with its own site, lies in W of size n+4, so
n>=5. There are exactly six possible site pairs, hence 0<=B<=6. The 84 cases
below therefore cover the complete support-size/mutual-pair range.

The underlying level-2 projection is necessary, not sufficient: a SAT result
would only be a relaxation, never an actual counterexample.
"""
from collections import Counter
import json
import os
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
GENERATOR = HERE / "four6_projection90.py"
OUTPUT = Path(os.environ.get("Q88_OUT", "/tmp/agent90-q88"))
CASES = [(b, n) for b in range(7) for n in range(5, 23 - 2 * b)]


def main() -> int:
    checker = os.environ.get("CHECKER")
    cmd = [
        sys.executable, str(GENERATOR),
        "--profile", "q88",
        "--root", str(OUTPUT),
        "--cadical", os.environ.get("CADICAL", "cadical"),
        "--cases", ",".join(f"{b}:{n}" for b, n in CASES),
        "--level", "2",
        "--limit", os.environ.get("Q88_CASE_LIMIT", "150"),
        "--workers", os.environ.get("Q88_WORKERS", "6"),
    ]
    if checker:
        cmd.extend(["--checker", checker])
    subprocess.run(cmd, check=True)

    manifest_path = OUTPUT / "manifest.json"
    manifest = json.loads(manifest_path.read_text())
    expected = set(CASES)
    actual = {(row["B"], row["n"]) for row in manifest}
    if actual != expected or len(manifest) != len(expected):
        raise RuntimeError(
            f"coverage mismatch: expected {len(expected)} cases, got {len(manifest)}"
        )

    counts = Counter(row.get("status", "MISSING") for row in manifest)
    incomplete = [
        (row["B"], row["n"], row.get("status", "MISSING"))
        for row in manifest if row.get("status") != "LEAN_UNSAT"
    ]
    report = [
        "# Agent 90: four-site K=6 q=(4,4,8,8) projection",
        "",
        f"- Cases covered: {len(manifest)} / {len(expected)}",
        f"- Statuses: `{dict(sorted(counts.items()))}`",
        f"- Complete Lean-checked exclusions: {counts.get('LEAN_UNSAT', 0)}",
        "",
    ]
    if incomplete:
        report.extend(["## Unresolved cases", ""])
        report.extend(f"- B={b}, n={n}: `{status}`" for b, n, status in incomplete)
    else:
        report.append(
            "All 84 necessary level-2 projections are UNSAT and accepted by "
            "Lean Std.LRAT. This is a conditional finite-profile exclusion, "
            "not a solution of unrestricted Problem 41."
        )
    report_text = "\n".join(report) + "\n"
    print(report_text)
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary:
        with open(summary, "a", encoding="utf-8") as f:
            f.write(report_text)
    return 0 if not incomplete else 2


if __name__ == "__main__":
    raise SystemExit(main())
