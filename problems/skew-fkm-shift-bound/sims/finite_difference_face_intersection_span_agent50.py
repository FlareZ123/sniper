#!/usr/bin/env python3
"""Exact endpoint-basis support of intersections of saturated Bernstein faces."""
from itertools import product, combinations
import random


def canonical_clauses(n, faces):
    clauses = set()
    for choices in product((0, 1), repeat=len(faces)):
        a = max((faces[i][0] for i, side in enumerate(choices) if side == 0), default=0)
        b = max((faces[i][1] for i, side in enumerate(choices) if side == 1), default=0)
        if a + b <= n:
            clauses.add((a, b))
    return {p for p in clauses if not any(q != p and q[0] <= p[0] and q[1] <= p[1] for q in clauses)}


def direct_feasible(n, faces, c, z):
    return c + z <= n and all(c >= a or z >= b for a, b in faces)


def endpoint_support_from_counts(n, faces):
    return {j for c in range(n + 1) for z in range(n - c + 1)
            if direct_feasible(n, faces, c, z)
            for j in range(z, n - c + 1)}


def endpoint_support_from_frontier(n, faces):
    return {j for a, b in canonical_clauses(n, faces)
            for j in range(b, n - a + 1)}


def check(n, faces):
    frontier = canonical_clauses(n, faces)
    assert all(a + b <= n for a, b in frontier)
    direct = endpoint_support_from_counts(n, faces)
    via = endpoint_support_from_frontier(n, faces)
    assert direct == via, (n, faces, frontier, direct, via)
    for c in range(n + 1):
        for z in range(n - c + 1):
            if direct_feasible(n, faces, c, z):
                assert all(any(b <= j <= n - a for a, b in frontier)
                           for j in range(z, n - c + 1))
    return frontier, sorted(via), n + 1 - len(via)


def main():
    example = check(5, [(3, 4)])
    assert example == ({(0, 4), (3, 0)}, [0, 1, 2, 4, 5], 1), example
    face_types = [(a, b) for a in range(1, 8) for b in range(1, 8) if a + b > 7]
    exhaustive = 0
    for m in range(1, 5):
        for fs in combinations(face_types, m):
            check(7, fs)
            exhaustive += 1
    rng = random.Random(5015948)
    sampled = 0
    for n in range(1, 16):
        for _ in range(1500):
            fs = []
            for _ in range(rng.randrange(1, 9)):
                a = rng.randrange(1, n + 2)
                b = rng.randrange(1, n + 2)
                while a + b <= n:
                    b = rng.randrange(1, n + 2)
                fs.append((a, b))
            check(n, fs)
            sampled += 1
    print(f"endpoint-basis intersection theorem: PASS ({exhaustive} exhaustive N=7 collections; {sampled} seeded collections N=1..15)")
    print("Example N=5, face (a,b)=(3,4): endpoint support {0,1,2,4,5}, exact codimension 1.")


if __name__ == "__main__":
    main()
