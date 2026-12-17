#!/usr/bin/env python3
"""Exact standard-library replay of the weighted covariance-signature bounds."""
from collections import Counter, defaultdict
from itertools import combinations, permutations
from math import factorial

WEIGHTS = {
    7: [12, 8, 4, 5, 8, 7, 3, 7, 3, 5, 5, 4, 7, 6, 2, 9, 0, 5, 9, 5, 3, 3, 3],
    8: [59, 37, 25, 25, 39, 25, 43, 18, 25, 11, 17, 31, 22, 38, 32, 15, 45, 6, 20, 20, 22, 23, 20, 30, 15, 26, 0, 12, 11, 15, 12, 17, 21, 16, 10, 18, 14, 26, 36, 24, 15, 29, 23, 20, 17, 19, 29, 33, 7, 19, 11, 21, 22, 8, 19, 11, 11, 18, 25, 18, 25, 24, 19, 32, 9, 16, 15, 17, 44, 20, 21, 28, 29, 36, 8, 23, 23, 38, 29, 16, 48, 12, 18, 28, 21, 16, 27, 26, 27, 17, 22, 12, 19, 21, 17, 16, 11, 5, 5, 17, 9, 9, 16, 19, 19, 17, 19, 21, 27, 20, 17, 12, 30, 18, 0],
}
EXPECTED = {7: (624, 42, 102, 12), 8: (14748, 544, 506, 57)}

def canonical(p):
    t = len(p)
    inv = tuple(p.index(i) for i in range(t))
    return min(r for q in (p, inv) for r in (q, q[::-1], tuple(t-1-i for i in q), tuple(t-1-i for i in q[::-1])))

def score(p):
    t = len(p)
    return (t+1)**2 * sum(a < b for a,b in combinations(p, 2)) + 4*sum((i+1)*(v+1) for i,v in enumerate(p))

def standardize(p):
    return tuple(sum(v < u for v in p) for u in p)

def check(k):
    t = k-2
    pats = list(permutations(range(t)))
    reps = sorted({canonical(p) for p in pats})
    ws = WEIGHTS[k]
    assert len(reps) == len(ws) and min(ws) >= 0
    rw = dict(zip(reps, ws))
    w = {p: rw[canonical(p)] for p in pats}
    sc = {p: score(p) for p in pats}
    levels = Counter()
    for p in pats:
        levels[sc[p]] += w[p]
    W, M = sum(w.values()), max(levels.values())
    Q = 0
    n = 0
    pos = list(combinations(range(k), t))
    for p in permutations(range(k)):
        n += 1
        mult = Counter(standardize(tuple(p[i] for i in J)) for J in pos)
        assert sum(mult.values()) == k*(k-1)//2
        D = sum(w[q] for q in mult)
        groups = defaultdict(Counter)
        for q,j in mult.items():
            groups[j][sc[q]] += w[q]
        F = sum(max(v.values()) for v in groups.values())
        Q = max(Q, D+F)
    assert n == factorial(k)
    result = (W,M,Q,(2*(W-M)+Q-1)//Q)
    assert result == EXPECTED[k], (k,result)
    print(f'k={k}: {n} permutations; W={W}, M={M}, Q={Q}, lower bound {result[-1]}',flush=True)

if __name__ == '__main__':
    for k in WEIGHTS:
        check(k)
