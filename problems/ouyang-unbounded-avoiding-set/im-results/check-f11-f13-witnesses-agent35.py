#!/usr/bin/env python3
"""Literal matching checks; standard library only, no search or optimizer."""
import hashlib
import json
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check(p, left_size, right_size, target):
    path = HERE / f"f{p}-witness-agent35.json"
    raw = path.read_bytes()
    data = json.loads(raw)
    require(data["moduli"] == [p, p], "wrong group")
    require(data["targets"] == [0, 1, p], "wrong targets")
    left, right = data["A"], data["D"]
    require(len(left) == len(set(left)) == left_size, "wrong left set")
    require(len(right) == len(set(right)) == right_size, "wrong right set")
    require(all(type(x) is int and 0 <= x < p*p for x in left+right),
            "out-of-range group element")
    edges = []
    for a in left:
        for d in right:
            difference = ((a % p - d % p) % p
                          + p*((a // p - d // p) % p))
            if difference in (0, 1, p):
                edges.append((a, d, difference))
    require(sorted(edges) == sorted(map(tuple, data["edges"])),
            "complete edge list disagrees")
    left_degrees = Counter(a for a, d, s in edges)
    right_degrees = Counter(d for a, d, s in edges)
    require(max(left_degrees.values()) <= 1, "repeated left endpoint")
    require(max(right_degrees.values()) <= 1, "repeated right endpoint")
    require(left_size+right_size == target == data["occupancy"],
            "wrong occupancy")
    require(9*p*p - 8*target == 9, "wrong density defect")
    return {
        "side": p, "order": p*p, "occupancy": target,
        "left_size": left_size, "right_size": right_size,
        "pairs_checked": left_size*right_size, "edges": len(edges),
        "counts_by_target": dict(sorted(Counter(s for a, d, s in edges).items())),
        "maximum_left_degree": max(left_degrees.values()),
        "maximum_right_degree": max(right_degrees.values()),
        "witness_sha256": hashlib.sha256(raw).hexdigest(),
    }


if __name__ == "__main__":
    witnesses = [check(11, 67, 68, 135), check(13, 97, 92, 189)]
    print(json.dumps({"status": "PASS", "witnesses": witnesses,
                      "total_pairs_checked": sum(w["pairs_checked"] for w in witnesses)},
                     indent=2, sort_keys=True))
