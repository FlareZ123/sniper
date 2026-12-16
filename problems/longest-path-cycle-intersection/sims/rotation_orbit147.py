#!/usr/bin/env python3
"""Exact permutation certificate for the final eight-site orbit.

No graph exclusion is assumed by the permutation calculation.  Applying it
to endpoint neighbors separately requires the exclusion proofs for its eleven
target orbits.  All computations here use Python integers and tuples only.
"""

import json
from collections import Counter
from pathlib import Path

N = 8
BLUE = (0, 1, 6, 7, 5, 3, 4, 2)


def canonical(word):
    out = []
    for sign in (-1, 1):
        for offset in range(N):
            for direction in (-1, 1):
                seq = tuple((sign * x + offset) % N for x in word[::direction])
                zero = seq.index(0)
                out.append(seq[zero:] + seq[:zero])
    return min(out)


def certificate():
    target = canonical(BLUE)
    assert target == BLUE
    records = []
    counts = Counter()
    for u in range(N):
        v = (u + 1) % N
        for a, b in ((u, v), (v, u)):
            direction = 1 if (a + 1) % N != b else -1
            sites = tuple((a + direction * i) % N for i in range(N))
            assert sites[0] == a and sites[-1] == b
            images = []
            for r in range(N + 1):
                new_red = sites[:r][::-1] + sites[r:]
                assert sorted(new_red) == list(range(N))
                relabel = {vertex: index for index, vertex in enumerate(new_red)}
                image = canonical(tuple(relabel[vertex] for vertex in BLUE))
                assert (image == target) == (r in (0, 1, 7, 8))
                images.append({"prefix_sites": r, "orbit": list(image)})
                if 2 <= r <= 6:
                    counts["".join(map(str, image))] += 1
            records.append({"F": sorted((u, v)), "start_attachment": a,
                            "site_order": list(sites), "images": images})
    assert len(records) == 16
    assert sum(counts.values()) == 80
    assert len(counts) == 11
    return {"word": list(BLUE), "orientations": records,
            "middle_prefix_target_counts": dict(sorted(counts.items())),
            "preserving_prefix_counts": [0, 1, 7, 8]}


if __name__ == "__main__":
    result = certificate()
    output = Path(__file__).with_name("rotation_orbit147.json")
    output.write_text(json.dumps(result, indent=2) + "\n")
    print("PASS: 16 oriented F placements, 144 prefix reversals; exactly 0,1,7,8 preserve the orbit; 80 middle reversals reach 11 other orbits.")
    print(json.dumps(result["middle_prefix_target_counts"], sort_keys=True))
