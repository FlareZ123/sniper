#!/usr/bin/env python3
"""Compose exact spectral certificates with the antipodal Sidon obstruction."""

import json
from pathlib import Path
import subprocess
import sys


def main():
    here = Path(__file__).resolve().parent
    process = subprocess.run(
        [sys.executable, str(here / "check_parity_spectrum146.py")],
        check=True, capture_output=True, text=True,
    )
    cert = json.loads(process.stdout)
    assert cert["status"] == "PASS"
    labels = [0, 2, 18, 41, 87, 111]
    projected = [s % 73 for s in labels]
    assert len(set(projected)) == 6
    differences = [(s-t) % 73 for s in projected for t in projected if s != t]
    assert len(differences) == len(set(differences)) == 30
    rows = []
    for row in cert["surviving_triples"]:
        x, y = row["x"], row["y"]
        assert x+y > 146
        for qa, qd in row["allowed_double_pair_counts"]:
            assert 0 <= qa <= 13 and 0 <= qd <= 13
            ea, ed = 73-x+qa, 73-y+qd
            assert ea >= 0 and ed >= 0
            assert qa+qd-ea-ed == row["delta"] > 0
            # Direct pair-packing inequality, independently checking the
            # stronger general q<=16 linear-block argument in the note.
            assert ea*(ea-1) < 12*qd or ed*(ed-1) < 12*qa
        rows.append({"delta": row["delta"], "x": x, "y": y, "m": row["m"],
                     "antipodal_count_pairs_excluded":
                     len(row["allowed_double_pair_counts"])})
    # General combinatorial lemma: if q<=16 and e<q, a four-uniform
    # family with intersections at most one cannot have q blocks.
    for q in range(1, 17):
        for e in range(q):
            if e < 4:
                continue  # no four-element block exists at all
            assert e*((e-1)//3) < 4*q
    print(json.dumps({"status": "PASS", "N": 146, "labels": labels,
        "quotient_nonzero_differences": 30,
        "required_full_antipodal_pairs_on_one_side": 17,
        "certified_full_antipodal_pairs_per_side_upper": 13,
        "excluded_parameter_rows": rows,
        "conclusion": "No positive-surplus matching for this cyclic target"},
        indent=2))


if __name__ == "__main__":
    main()
