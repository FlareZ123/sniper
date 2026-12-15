from itertools import combinations
from math import comb
from random import Random


def subsets(n, k):
    return [frozenset(x) for x in combinations(range(n), k)]


def separated(blocks, ground, k):
    for j in ground:
        others = sorted(ground - {j})
        for h in range(min(k, len(others)) + 1):
            for T in combinations(others, h):
                assert any(j in B and B.isdisjoint(T) for B in blocks)


def check_cover(n, k, rects):
    rows = subsets(n, k)
    ground = frozenset(range(n))
    covered = set()
    rplus = [(A, B) for A, B in rects if A]
    rminus = [B for A, B in rects if not A]
    multi = [(A, B) for A, B in rplus if len(A) >= 2]
    for A, B in rects:
        assert A.isdisjoint(B)
        for T in rows:
            if A <= T and B.isdisjoint(T):
                covered.update((T, j, 1) for j in A)
                covered.update((T, j, -1) for j in B)
    assert len(covered) == n * len(rows)
    m = len(rplus) - n
    t = len(multi)
    assert m >= 0
    assert t * (n - 2*k + 1) <= m * (n - 1)
    good = frozenset(j for j in ground
                     if sum(j in A for A, B in rplus) == 1
                     and (frozenset({j}), frozenset()) in rplus)
    if n >= 4*k - 3:
        assert n - len(good) <= (4*k - 1) * m
    if len(good) >= k + 1:
        restricted = [B & good for B in rminus]
        separated(restricted, good, k)
        codes = {j: frozenset(i for i, B in enumerate(restricted) if j in B)
                 for j in good}
        unions = set()
        for h in range(k + 1):
            for T in combinations(sorted(good), h):
                word = frozenset().union(*(codes[j] for j in T))
                assert word not in unions
                unions.add(word)
        assert len(unions) == sum(comb(len(good), h) for h in range(k + 1))
    return len(good)


rng = Random(20261215)
capacities = 0
for n in range(4, 101):
    for k in range(2, n//2 + 1):
        P = comb(n-1, k-1)
        for a in range(1, k+1):
            W = a * comb(n-a, k-a)
            assert W <= P
            if a >= 2:
                assert W * (n-1) <= 2*(k-1)*P
            capacities += 1

covers = induced = 0
for n in range(5, 14):
    G = frozenset(range(n))
    for k in range(2, min(4, n//2)+1):
        rows = subsets(n, k)
        for trial in range(36):
            rects = set()
            omitted = frozenset(rng.sample(range(n), trial % 3))
            if trial % 4 == 0:
                omitted = frozenset()
            for j in G - omitted:
                A = frozenset({j})
                if rng.randrange(3) == 0 and trial % 4:
                    l = rng.choice(sorted(G - A))
                    rects.add((A | {l}, frozenset()))
                    rects.add((A, frozenset({l})))
                else:
                    rects.add((A, frozenset()))
            for T in rows:
                if T & omitted:
                    rects.add((T, G - T))
            # Start with a valid negative cover; add random blocks, then
            # greedily remove singleton blocks when coverage persists.
            blocks = {frozenset({j}) for j in G}
            for _ in range(2*n):
                B = frozenset(j for j in G if rng.randrange(k+1) == 0)
                if B and len(B) <= n-k:
                    blocks.add(B)
            for j in range(n):
                B = frozenset({j})
                trial_blocks = blocks - {B}
                if all(any(l in C and C.isdisjoint(T) for C in trial_blocks)
                       for T in rows for l in G-T):
                    blocks = trial_blocks
            rects.update((frozenset(), B) for B in blocks)
            g = check_cover(n, k, rects)
            covers += 1
            induced += g >= k+1

# Exact algebraic gates for the two explicit constants, using base-two
# ceiling; the general log bound is analytic in the manuscript.
constants = 0
for k in range(2, 101):
    A = 3*(k+1)**2
    B = 4*k-1
    C = k+1 + A*(A*B-1).bit_length()
    M = 2*(k+1 + A*(2*A*B-1).bit_length())
    assert C >= 4*k-4 and M >= 2*C
    assert B*M >= M
    constants += 1
print(f'PASS capacities={capacities} covers={covers} induced_codes={induced} constants={constants}')
