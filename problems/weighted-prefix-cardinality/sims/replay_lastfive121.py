#!/usr/bin/env python3
"""Fail-closed replay of the exact last-five graph and rational sign audit."""
from pathlib import Path
import subprocess
import sys
import tempfile

exe = sys.argv[1]
here = Path(__file__).resolve().parent
runs = [
    (7, ["--minimal"], 58926, 8248385, 134081, 8110357, 214),
    (8, [], 1011469, 286609937, 2582142, 283937839, 1667),
]
with tempfile.TemporaryDirectory() as d:
    audits = []
    for rank, extra, closed, tested, kept, pruned, n in runs:
        audit = Path(d) / f"rank{rank}.txt"
        result = subprocess.run([exe, str(rank), *extra, "--audit", str(audit)],
                                check=True, text=True, stdout=subprocess.PIPE)
        print(result.stdout, end="")
        fields = dict(x.split("=", 1) for x in result.stdout.split() if "=" in x)
        assert result.stdout.startswith("PASS ")
        for key, value in [("D", rank), ("closed", closed), ("tested", tested),
                           ("kept", kept), ("preprune", pruned), ("exactnn", n),
                           ("cache", n)]:
            assert int(fields[key]) == value, (key, fields[key], value)
        assert len(audit.read_text().splitlines()) == n
        audits.append(str(audit))
    subprocess.run([sys.executable, str(here / "audit_lastfive121.py"), *audits], check=True)
print("PASS rank-eight all-length closure and rank-seven regression")
