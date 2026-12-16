#!/usr/bin/env python3
"""Check affine maps and their exact coverage of a normalized target census."""

import argparse
import hashlib
import json
import math
from pathlib import Path


def check(manifest_path, census_path):
    manifest = json.loads(Path(manifest_path).read_text())
    n = manifest["order"]
    seen = set()
    sizes = []
    references = []
    for orbit in manifest["orbits"]:
        reference = orbit["reference"]
        assert reference == sorted(set(reference)) and len(reference) == 6
        assert all(0 <= s < n for s in reference)
        assert reference not in references
        references.append(reference)
        for row in orbit["rows"]:
            labels, unit, translation = row["labels"], row["unit"], row["translation"]
            assert len(labels) == len(set(labels)) == 6
            assert all(0 <= s < n for s in labels)
            assert tuple(labels) not in seen
            seen.add(tuple(labels))
            assert (2*labels[0]+2*labels[1]+labels[2]
                    -2*labels[3]-2*labels[4]-labels[5]) % n == 0
            assert math.gcd(unit, n) == 1
            assert sorted((unit*s+translation) % n for s in labels) == reference
        sizes.append(len(orbit["rows"]))
    expected = set()
    with Path(census_path).open() as stream:
        for line in stream:
            row = json.loads(line)
            if row["n"] == n:
                labels = tuple(row["labels"])
                assert labels not in expected
                expected.add(labels)
    assert seen == expected
    return {"status": "PASS", "order": n, "target_orbits": len(references),
            "normalized_assignments": len(seen), "orbit_sizes": sizes,
            "references": references, "exact_census_coverage": True,
            "manifest_sha256": hashlib.sha256(Path(manifest_path).read_bytes()).hexdigest()}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("manifest")
    parser.add_argument("census")
    args = parser.parse_args()
    print(json.dumps(check(args.manifest, args.census), sort_keys=True))
