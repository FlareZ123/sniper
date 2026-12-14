#!/usr/bin/env python3
"""Exact corroborating checks for the sparse Cheeger--Pareto equality theorem.

All-arbitrary-cut and all-order soundness is proved analytically in the manuscript.
Only Python's standard library is needed.
"""
from itertools import combinations

PAIRS = tuple(combinations(range(4), 2))


def quotient_check():
    equality = 0
    hub_checks = 0
    for mask in range(1 << 11):
        p = [(mask >> i) & 1 for i in range(4)]
        q = [(mask >> (4 + j)) & 1 for j in range(6)]
        z = (mask >> 10) & 1
        a, b = sum(p), sum(q)
        e = sum(q[t] * (p[i] + p[j]) for t, (i, j) in enumerate(PAIRS))
        w = 2 * a + b + z
        cut = sum((p[i] ^ q[t]) + (p[j] ^ q[t]) + (z ^ q[t])
                  for t, (i, j) in enumerate(PAIRS))
        assert cut == 3 * a + 3 * b - 2 * e + 6 * z - 2 * b * z
        assert e <= min(2 * b, 3 * a, b + a * (a - 1) // 2)
        assert cut >= min(w, 15 - w), (mask, w, cut)
        equality += cut == min(w, 15 - w)
        if z and w <= 7:
            assert cut >= 6, (mask, w, cut)
            hub_checks += 1
    return {"quotient_profiles": 2048,
            "expansion_equalities": equality, "small_hub_profiles": hub_checks}


def graph(path_count=0):
    """One 30-vertex representative for each of five template classes."""
    edges = set()
    for i in range(4):
        base = 4 * i
        local = ((0, 1), (0, 2), (2, 3)) if i < path_count else ((0, 1), (0, 2), (0, 3))
        edges.update((base + u, base + v) for u, v in local)
    for j in range(7):
        edges.add((16 + 2 * j, 17 + 2 * j))
    for t, (i, j) in enumerate(PAIRS):
        edges.add((4 * i, 16 + 2 * t))
        edges.add((4 * j, 16 + 2 * t))
        edges.add((16 + 2 * t, 28))
    return {tuple(sorted(e)) for e in edges}


def graph_check():
    classes = []
    for path_count in range(5):
        edges = graph(path_count)
        assert len(edges) == 37
        assert set().union(*(set(e) for e in edges)) == set(range(30))
        reached = {0}
        while True:
            extended = reached | {v for u, v in edges if u in reached} | {u for u, v in edges if v in reached}
            if extended == reached:
                break
            reached = extended
        assert len(reached) == 30
        covered = set()
        for i in range(4):
            star = set(range(4 * i, 4 * i + 4)) | {28, 29}
            for t, pair in enumerate(PAIRS):
                if i in pair:
                    star |= {16 + 2 * t, 17 + 2 * t}
            assert len(star) == 12
            assert sum((u in star) != (v in star) for u, v in edges) == 6
            assert 28 in star
            covered |= star
        assert covered == set(range(30))
        classes.append(path_count)
    return {"vertices": 30, "edges": 37, "cycle_rank": 8,
            "template_classes_by_path_count": classes,
            "tight_stars_per_class": 4}


if __name__ == "__main__":
    import json
    print(json.dumps({"status": "PASS", **quotient_check(), **graph_check()}, sort_keys=True))
