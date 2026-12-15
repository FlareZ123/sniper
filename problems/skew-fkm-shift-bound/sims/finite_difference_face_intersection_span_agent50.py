#!/usr/bin/env python3
"""Exact endpoint-basis support of intersections of saturated Bernstein faces."""
from itertools import product, combinations, combinations_with_replacement
import random


def canonical_clauses_bruteforce(n, faces):
    """Exponential reference DNF compiler, used only on small regressions."""
    clauses = set()
    for choices in product((0, 1), repeat=len(faces)):
        a = max((faces[i][0] for i, side in enumerate(choices) if side == 0), default=0)
        b = max((faces[i][1] for i, side in enumerate(choices) if side == 1), default=0)
        if a + b <= n:
            clauses.add((a, b))
    return {p for p in clauses if not any(q != p and q[0] <= p[0] and q[1] <= p[1] for q in clauses)}


def canonical_clauses(n, faces):
    """O(m log m) exact frontier via suffix maxima, not 2^m side assignments."""
    grouped = {}
    for a, b in faces:
        grouped[a] = max(grouped.get(a, 0), b)
    thresholds = sorted({0, *grouped})
    candidates = []
    suffix_b = 0
    for a in reversed(thresholds):
        if a + suffix_b <= n:
            candidates.append((a, suffix_b))
        suffix_b = max(suffix_b, grouped.get(a, 0))
    frontier = []
    for a, b in reversed(candidates):
        if not frontier or b < frontier[-1][1]:
            frontier.append((a, b))
    return set(frontier)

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
    if len(faces) <= 8:
        assert frontier == canonical_clauses_bruteforce(n, faces), (n, faces, frontier)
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
    # Include zero thresholds, trivial clauses, duplicate faces and all small sums.
    general_types = [(a, b) for a in range(6) for b in range(6)]
    general_exhaustive = 0
    for m in range(4):
        for fs in combinations_with_replacement(general_types, m):
            check(4, fs)
            general_exhaustive += 1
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
    # A large family demonstrates that the suffix-max compiler is not exponential.
    large = [(i, (7919 * i) % 100003 + 1) for i in range(1, 10001)]
    large_frontier = canonical_clauses(100000, large)
    assert all(a + b <= 100000 for a, b in large_frontier)
    assert all(not (x <= a and y <= b) for a, b in large_frontier
               for x, y in large_frontier if (x, y) != (a, b))
    print(f"endpoint-basis intersection theorem: PASS ({exhaustive} exhaustive N=7 collections; {sampled} seeded collections N=1..15)")
    print(f"Example N=5, face (a,b)=(3,4): support {{0,1,2,4,5}}, codimension 1; 10,000-constraint frontier has {len(large_frontier)} pairs.")


if __name__ == "__main__":
    main()
