#!/usr/bin/env python3
"""Exact support-clause intersections for endpoint Bernstein equality faces."""
from itertools import product, combinations
import random

def canonical_clauses(n, faces):
    clauses = set()
    for choices in product((0, 1), repeat=len(faces)):
        A = max((faces[i][0] for i, side in enumerate(choices) if side == 0), default=0)
        B = max((faces[i][1] for i, side in enumerate(choices) if side == 1), default=0)
        if A + B <= n: clauses.add((A, B))
    return {p for p in clauses if not any(q != p and q[0] <= p[0] and q[1] <= p[1] for q in clauses)}

def direct(n, faces, c, z): return c + z <= n and all(c >= a or z >= b for a, b in faces)
def via_clauses(n, faces, c, z): return any(c >= a and z >= b for a, b in canonical_clauses(n, faces))

def check_all_counts(n, faces):
    clauses = canonical_clauses(n, faces)
    assert all(a + b <= n for a, b in clauses)
    for c in range(n + 1):
        for z in range(n - c + 1):
            assert direct(n, faces, c, z) == via_clauses(n, faces, c, z), (n, faces, clauses, c, z)
    for a, b in clauses:
        assert not any(x <= a and y <= b for x, y in clauses if (x, y) != (a, b))

def main():
    face_types = [(a, b) for a in range(1, 8) for b in range(1, 8) if a + b > 7]
    deterministic = 0
    for m in range(1, 5):
        for faces in combinations(face_types, m):
            check_all_counts(7, faces); deterministic += 1
    rng = random.Random(5948); random_cases = 0
    for n in range(1, 13):
        for _ in range(1000):
            faces = []
            for _ in range(rng.randrange(1, 8)):
                a = rng.randrange(1, n + 2); b = rng.randrange(1, n + 2)
                while a + b <= n: b = rng.randrange(1, n + 2)
                faces.append((a, b))
            check_all_counts(n, faces); random_cases += 1
    print(f"endpoint-face intersection DNF: PASS ({deterministic} exhaustive collections at N=7; {random_cases} seeded collections for N=1..12)")
    print("All infeasible mixed endpoint clauses removed; remaining clauses Pareto-minimal.")

if __name__ == "__main__": main()
