#!/usr/bin/env python3
"""Replay the two order-153 trees under the separately certified envelopes."""

import hashlib
import json
import math
from pathlib import Path

from check_envelope_tree129 import Checker


def check_orbits(path):
    data = json.loads(Path(path).read_text())
    assert data["order"] == 153
    references = [[0, 1, 3, 9, 37, 107], [0, 1, 3, 72, 98, 136]]
    assert [row["reference"] for row in data["orbits"]] == references
    assert [len(row["rows"]) for row in data["orbits"]] == [20, 14]
    seen = set()
    for orbit in data["orbits"]:
        for row in orbit["rows"]:
            labels, unit, translation = row["labels"], row["unit"], row["translation"]
            assert len(labels) == len(set(labels)) == 6
            assert all(0 <= s < 153 for s in labels)
            assert tuple(labels) not in seen
            seen.add(tuple(labels))
            assert (2*labels[0]+2*labels[1]+labels[2]
                    -2*labels[3]-2*labels[4]-labels[5]) % 153 == 0
            assert math.gcd(unit, 153) == 1
            assert sorted((unit*s+translation) % 153 for s in labels) == orbit["reference"]
    return {"status": "PASS", "order": 153, "normalized_assignments": 34,
            "target_orbits": 2, "orbit_sizes": [20, 14],
            "manifest_sha256": hashlib.sha256(Path(path).read_bytes()).hexdigest()}


def main():
    root = Path(__file__).parent
    cases = [([0, 1, 3, 9, 37, 107], (2, 2), "c153_a_tree129.txt"),
             ([0, 1, 3, 72, 98, 136], (0, 0), "c153_b_perfect_tree129.txt")]
    for labels, path_caps, tree in cases:
        checker = Checker(153, labels, 1, (77, 77), 77, path_caps)
        print(json.dumps(checker.verify(root/tree), sort_keys=True), flush=True)
    print(json.dumps(check_orbits(root/"c153_affine_orbits129.json"), sort_keys=True), flush=True)


if __name__ == "__main__":
    main()
