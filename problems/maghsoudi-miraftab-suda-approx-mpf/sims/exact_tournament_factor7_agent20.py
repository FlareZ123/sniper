#!/usr/bin/env python3
"""Complete GF(2) obstruction for n=2..6; literal exact witness at n=7.

For an exact tournament product P=B*C with B,C undirected simple,
P_ii=0 forces edge disjointness. For fixed B, the necessary equations
P_ij+P_ji=1 are linear in the remaining C edge bits. Exhaust all B
and test consistency by exact binary Gaussian elimination. A mod-2
inconsistent system cannot have an integer solution.

Uses only Python integers and itertools, with no external packages.
"""
from itertools import combinations, permutations


def edge_list(n):
    return list(combinations(range(n), 2))


def consistent_mod2(n, bmask, edges, index):
    N = len(edges)
    free = [e for e in range(N) if not (bmask >> e) & 1]
    variable = {e: k for k, e in enumerate(free)}
    pivots = {}
    for i, j in edges:
        row = 1 << len(free)  # augmented RHS = 1
        for k in range(n):
            if k == i or k == j:
                continue
            ik = index[min(i, k), max(i, k)]
            jk = index[min(j, k), max(j, k)]
            if (bmask >> ik) & 1 and jk in variable:
                row ^= 1 << variable[jk]
            if (bmask >> jk) & 1 and ik in variable:
                row ^= 1 << variable[ik]
        while True:
            lower = row & ((1 << len(free)) - 1)
            if lower == 0:
                if row != 0:
                    return False
                break
            pivot = lower.bit_length() - 1
            if pivot not in pivots:
                pivots[pivot] = row
                break
            row ^= pivots[pivot]
    return True


def test_small(n):
    edges = edge_list(n)
    index = {e: k for k, e in enumerate(edges)}
    compatible = 0
    for b in range(1 << len(edges)):
        compatible += consistent_mod2(n, b, edges, index)
    assert compatible == 0, (n, compatible)
    print(f"PASS n={n}: all {1 << len(edges)} B graphs excluded modulo 2")


def adjacency(n, mask):
    A = [[0] * n for _ in range(n)]
    for k, (i, j) in enumerate(edge_list(n)):
        if (mask >> k) & 1:
            A[i][j] = A[j][i] = 1
    return A


def test_witness():
    n = 7
    bmask, cmask = 6820, 238600
    B, C = adjacency(n, bmask), adjacency(n, cmask)
    assert all(B[i][i] == C[i][i] == 0 for i in range(n))
    assert all(B[i][j] == B[j][i] and C[i][j] == C[j][i]
               for i in range(n) for j in range(n))
    assert (bmask & cmask) == 0
    P = [[sum(B[i][k] * C[k][j] for k in range(n))
          for j in range(n)] for i in range(n)]
    assert all(P[i][i] == 0 for i in range(n))
    assert all(P[i][j] + P[j][i] == 1
               for i in range(n) for j in range(i+1, n))
    print("PASS n=7: exact tournament B*C witness")
    for row in P:
        print("".join(map(str, row)))



def test_witness_orbit():
    n = 7
    edges = edge_list(n)
    B = frozenset(e for k,e in enumerate(edges) if (6820 >> k) & 1)
    C = frozenset(e for k,e in enumerate(edges) if (238600 >> k) & 1)
    orbit = set()
    automorphisms = 0
    for p in permutations(range(n)):
        b = frozenset(tuple(sorted((p[i],p[j]))) for i,j in B)
        c = frozenset(tuple(sorted((p[i],p[j]))) for i,j in C)
        orbit.add((b,c))
        if b == B and c == C:
            automorphisms += 1
    assert len(orbit) == 1680 and automorphisms == 3
    print("PASS n=7 witness orbit=1680; pair automorphisms=3")

if __name__ == "__main__":
    for n in range(2, 7):
        test_small(n)
    test_witness()
    test_witness_orbit()
