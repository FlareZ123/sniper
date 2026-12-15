#!/usr/bin/env python3
"""Regenerate quotient DIMACS manifests before spending time on SAT/LRAT.

This audits input identity only. It never invokes a solver, checks an LRAT
proof, replaces a historical manifest, or certifies a mathematical claim.
"""
import argparse
import ast
import csv
import hashlib
import json
from pathlib import Path
import platform
import re
import sys
import tempfile

HERE = Path(__file__).resolve().parent
PROBLEM = HERE.parent
PINS = {
    "sims/quotient_sat141.py": "12f1b357ef063f3fefdf49d225f65f0a5f6673c7",
    "sims/quotient_scalar141.py": "685b6dd7d8d091bd58243b66718ea89aa7941954",
    "im-results/quotient141-manifest.csv": "e4fc82c19c408a99ffc42b3dad40a2123f86c990",
    "sims/replay_scalar141.py": "0cdb8daf0d6c87380ed71192fdbb71e788ad8532",
}
OBSERVED_44 = "e61f6083e4da63f137725d0799ec88fdb34b065f2425eeef96d5c5948f8b6ff9"
OBSERVED_66 = "3d94c52cca3bb8c1ac3b5512c860942afa18e34529d3017eb1ae04a4dad5a535"
HISTORICAL_66 = "8018e71071c1207d25e48cd9479294e658be05c40b653418ad00800fae200d70"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def blob_id(path):
    data = path.read_bytes()
    return hashlib.sha1(("blob %d\0" % len(data)).encode() + data).hexdigest()


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def hex_digest(value):
    return isinstance(value, str) and re.fullmatch(r"[a-f0-9]{64}", value) is not None


def literal_expected(path):
    # Read the expected manifest from the replay without running it.
    assignments = [
        item.value for item in ast.parse(path.read_text(encoding="utf-8")).body
        if isinstance(item, ast.Assign)
        and any(isinstance(t, ast.Name) and t.id == "EXPECTED" for t in item.targets)
    ]
    require(len(assignments) == 1, "Expected exactly one literal EXPECTED assignment")
    value = ast.literal_eval(assignments[0])
    require(hex_digest(value), "Malformed scalar manifest digest")
    return value


def generated(c, path):
    c.output(path)
    data = path.read_bytes()
    header = data.split(b"\n", 1)[0].split()
    require(header == [b"p", b"cnf", str(c.n).encode(), str(len(c.cl)).encode()],
            "DIMACS header differs from the generated object")
    return {"variables": c.n, "clauses": len(c.cl), "sha256": sha256(data)}


def manifest_digest(rows, fields):
    # Exact format used by replay_scalar141, extended with allocation for 44.
    return sha256("".join(
        ",".join(str(row[k]) for k in (*fields, "sha256")) + "\n"
        for row in rows
    ).encode())


def audit():
    # Normal mode uses current inputs, recording their exact Git blob IDs.
    pins = {name: blob_id(PROBLEM / name) for name in PINS}
    sys.dont_write_bytecode = True
    from quotient_sat141 import encode as encode44
    from quotient_scalar141 import cases, encode as encode66
    with (PROBLEM / "im-results/quotient141-manifest.csv").open(newline="", encoding="utf-8") as f:
        historical = {}
        for row in csv.DictReader(f):
            key = tuple(int(row[k]) for k in ("w", "allocation", "roota"))
            require(key not in historical, "Duplicate historical branch " + str(key))
            require(hex_digest(row["cnf_sha256"]), "Malformed historical digest " + str(key))
            historical[key] = row
    expected44 = {
        (w, a, r) for a in (147, 150, 197, 207) for w in range(1, 5)
        for r in range(max(0, w - 3), min(w, 6) + 1)
        if not (w == 1 and r == 0 or w == 2 and r == 1)
    }
    require(set(historical) == expected44 and len(historical) == 44,
            "Incomplete or unexpected 44-branch manifest")
    case_lists = {w: list(cases(w)) for w in range(1, 5)}
    case_counts = [len(case_lists[w]) for w in range(1, 5)]
    require(case_counts == [31, 6, 17, 12], "Unexpected scalar case census: " + str(case_counts))
    rows44, rows66 = [], []
    with tempfile.TemporaryDirectory(prefix="quotient-input-audit-") as tmp:
        path = Path(tmp) / "one.cnf"
        for w, a, r in sorted(expected44):
            row = historical[(w, a, r)]
            actual = generated(encode44(w, a, r), path)
            rows44.append(dict(w=w, allocation=a, roota=r, **actual,
                               expected_clauses=int(row["clauses"]),
                               expected_sha256=row["cnf_sha256"]))
        for w in range(1, 5):
            for i, (h, o, e) in enumerate(case_lists[w]):
                actual = generated(encode66(w, h, o, e), path)
                rows66.append(dict(w=w, index=i, histogram=h, outside=o, energy=e, **actual))
    return {
        "scope": "DIMACS input identity only; no SAT/LRAT check",
        "python": platform.python_version(),
        "source_blobs": pins,
        "allocation": {
            "branches": len(rows44),
            "matching_clause_counts": sum(r["clauses"] == r["expected_clauses"] for r in rows44),
            "matching_hashes": sum(r["sha256"] == r["expected_sha256"] for r in rows44),
            "actual_manifest_sha256": manifest_digest(rows44, ("w", "allocation", "roota")),
            "rows": rows44,
        },
        "scalar": {
            "branches": len(rows66),
            "case_counts": case_counts,
            "actual_manifest_sha256": manifest_digest(rows66, ("w", "index")),
            "expected_manifest_sha256": literal_expected(HERE / "replay_scalar141.py"),
            "rows": rows66,
        },
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--report", type=Path, help="write a separate JSON input audit, never the old manifest")
    parser.add_argument("--regression", action="store_true",
                        help="test-only: reproduce the exact known mismatch on the four pinned inputs")
    args = parser.parse_args()
    if args.report:
        # Never overwrite existing files, including historical certificates.
        require(not args.report.exists(), "Report output already exists")
    if args.regression:
        require({name: blob_id(PROBLEM / name) for name in PINS} == PINS,
                "Regression requires all four exact historical input blobs")
    result = audit()
    a, s = result["allocation"], result["scalar"]
    if args.report:
        with args.report.open("x", encoding="utf-8") as f:
            json.dump(result, f, indent=2)
            f.write("\n")
    print(json.dumps({**result, "allocation": {k:v for k,v in a.items() if k != "rows"},
                      "scalar": {k:v for k,v in s.items() if k != "rows"}}, indent=2), flush=True)
    if args.regression:
        require(result["source_blobs"] == PINS and a["branches"] == 44
                and a["matching_clause_counts"] == 44 and a["matching_hashes"] == 0
                and a["actual_manifest_sha256"] == OBSERVED_44
                and s["branches"] == 66 and s["expected_manifest_sha256"] == HISTORICAL_66
                and s["actual_manifest_sha256"] == OBSERVED_66,
                "Known discrepancy changed; investigate, do not overwrite historical expectations")
        print("PASS: reproduced known input-manifest discrepancy; no mathematical verdict", flush=True)
        return 0
    if (a["matching_clause_counts"] != 44 or a["matching_hashes"] != 44
            or s["actual_manifest_sha256"] != s["expected_manifest_sha256"]):
        print("INPUT MISMATCH: reconcile exact inputs before solver replay", file=sys.stderr)
        return 1
    print("PASS: regenerated inputs match recorded manifests; no mathematical verdict")
    return 0


if __name__ == "__main__":
    sys.exit(main())
