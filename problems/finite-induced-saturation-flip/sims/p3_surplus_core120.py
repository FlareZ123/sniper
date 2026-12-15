#!/usr/bin/env python3
"""Finite diagnostics for the analytic A120 surplus-sensitive core proof.
Does not enumerate graphs, assert full SAT unsatisfiability, or prove the all-orders threshold.
"""
from itertools import combinations, product


def pop(x):
    return x.bit_count()


def check_core():
    M, L = 11, 8
    universe = (1 << M) - 1
    configs = alternate = 0
    for a, b in [(5, 3), (5, 4), (4, 4)]:
        A = (1 << a) - 1
        B = ((1 << L) - 1) ^ ((1 << (L-b)) - 1)
        assert pop(A | B) == L
        for x in range(M):
            X = 1 << x
            if not (A & X) or B & X:
                continue
            D = universe ^ (A | B)
            small = [C for C in range(1 << M) if C not in (A, B)
                     and C & X and pop(C & D) >= 3 and pop(C) <= 4
                     and max(pop(C | A), pop(C | B)) <= L]
            assert all(C == (X | D) for C in small) and len(small) <= 1
            configs += 1
            if a == 5:
                continue
            for E in range(1 << M):
                if pop(E) != 5 or not E & X or pop(E & D) < 3:
                    continue
                if max(pop(E | A), pop(E | B)) > L:
                    continue
                assert pop(E & A) == pop(E & B) == 1
                assert pop(E | A) == L
                D2 = universe ^ (E | A)
                for y in range(M):
                    Y = 1 << y
                    if E & Y and not A & Y:
                        small2 = [C for C in range(1 << M)
                                  if C not in (E, A) and C & Y
                                  and pop(C & D2) >= 3 and pop(C) <= 4]
                        assert small2 == [Y | D2]
                        alternate += 1
    print(f"M=11: {configs} oriented canonical row cases; {alternate} alternate-source cases")


def check_arithmetic():
    vals = []
    for h in range(3, 10001):
        j, rho = divmod(2*h, h-2)
        vals.append((h+7*j+11+(rho>0), h+9*j+11+(rho>0), h))
    assert min(v[0] for v in vals) == 33
    assert min(v[1] for v in vals) == 37
    print("h=3..10000: unconditional min 33; independent singleton exterior min 37")


def plane(p=7, k=3):
    vectors = []
    for v in product(range(p), repeat=3):
        if any(v) and next(x for x in v if x) == 1:
            vectors.append(v)
    q = p*p+p+1
    assert len(vectors) == q
    adj = [set() for _ in range(2*q)]
    edges = []
    for i, point in enumerate(vectors):
        for j, line in enumerate(vectors):
            if sum(a*b for a,b in zip(point,line)) % p == 0:
                j += q
                adj[i].add(j); adj[j].add(i); edges.append((i,j))
    assert len(edges) == q*(p+1)
    assert all(len(n) == p+1 for n in adj)
    assert all(len(adj[i] & adj[j]) <= 1 for i,j in combinations(range(2*q),2))
    M = 2*q*k
    cols = [((1<<k)-1) << (k*i) | ((1<<k)-1) << (k*j) for i,j in edges]
    through = [[] for _ in adj]
    for e,(i,j) in enumerate(edges):
        through[i].append(e); through[j].append(e)
    pairs = 0
    for a,b in combinations(range(len(edges)),2):
        u = cols[a] | cols[b]
        sa,sb = set(edges[a]),set(edges[b])
        assert any(all(pop(cols[c] & ~u) >= k for c in through[x] if c not in (a,b))
                   for x in sa ^ sb)
        pairs += 1
    assert M == 342 and len(cols) == 456 and len(cols)-M == 114
    print(f"projective plane: {M} rows, {len(cols)} columns, surplus {len(cols)-M}, {pairs} pair witnesses")


if __name__ == '__main__':
    check_core()
    check_arithmetic()
    plane()
    print('PASS surplus-core diagnostics')
