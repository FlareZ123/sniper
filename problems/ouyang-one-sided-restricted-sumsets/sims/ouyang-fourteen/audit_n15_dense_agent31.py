#!/usr/bin/env python3
"""Pinned-revision audit of the Ouyang n=15 dense-prime receipts."""
import csv
import subprocess
import sys
from pathlib import Path

SOURCE = Path(sys.argv[1]).resolve()
RECEIPT = Path(sys.argv[2]).resolve()
SIMS = SOURCE / "problems/ouyang-one-sided-restricted-sumsets/sims/ouyang-fourteen"


def run(args, cwd=SIMS):
    return subprocess.run(args, cwd=cwd, check=True, text=True,
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE).stdout


def rows_from(text):
    return [list(map(int, line.split(","))) for line in text.splitlines() if line.strip()]


def main():
    run(["python3", "make_threshold24cap.py"])
    run(["g++", "-O3", "-march=native", "-std=c++17", "-DSIZE=15",
         "histthreshold24cap.cpp", "-o", "histthreshold24cap"])
    run(["g++", "-O3", "-march=native", "-std=c++17",
         "runs24-dense.cpp", "-o", "runs24-dense"])
    run(["g++", "-O3", "-march=native", "-std=c++17",
         "witness24-bit.cpp", "-o", "witness24-bit"])

    capped = rows_from(run(["./histthreshold24cap", "53", "73", "14", "23", "15", "26", "7"]))
    assert len(capped) == 550, len(capped)
    assert sum(r[3] for r in capped) == 1094390
    assert sum(r[7] for r in capped) == 1004
    assert sum(r[8] for r in capped) == 0

    extra = rows_from(run(["./histthreshold24cap", "59", "61", "21", "23", "24", "26", "14"]))
    assert len(extra) == 9, len(extra)
    assert sum(r[8] for r in extra) == 0

    expected_path = SIMS / "expected-runs24-dense.csv"
    receipt_path = RECEIPT / "problems/ouyang-one-sided-restricted-sumsets/sims/ouyang-fourteen/local-witness24-dense.csv"
    expected = {int(r["p"]): int(r["cases"]) for r in csv.DictReader(expected_path.open())}
    receipts = list(csv.DictReader(receipt_path.open()))
    assert set(expected) == {53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101}
    assert len(receipts) == len(expected)
    for r in receipts:
        p = int(r["p"])
        assert int(r["expected_keys"]) == expected[p], (p, r, expected[p])
        assert int(r["completed_keys"]) == expected[p], (p, r, expected[p])
        assert int(r["missing_keys"]) == 0 and int(r["unexpected_keys"]) == 0, (p, r)

    dense = run(["python3", "replay24-dense.py", "97"])
    assert "DENSE PASS 97" in dense, dense
    print("PASS: scalar cap (550 rows, 1,094,390 partitions, 1,004 pass4, 0 pass5); "
          "nine m=24..26 rows; all 11 aggregate receipt keys; pinned p=97 shape/gap/witness replay.")


if __name__ == "__main__":
    main()
