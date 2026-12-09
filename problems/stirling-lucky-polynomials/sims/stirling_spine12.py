"""Independent exact diagnostic for the closed-excursion spine theorem.
No external packages. The theorem is analytic; this is a bounded regression.
Usage: python stirling_spine12.py [max_length=10]
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import factorial
import sys

@lru_cache(None)
def carry(s):
    q = [0]
    for c in s:
        q.append(max(0, q[-1] + c - 1))
    return tuple(q)


def normalize(s):
    q = carry(s)
    return tuple(c for i, c in enumerate(s) if q[i] or q[i+1])


@lru_cache(None)
def edges(s):
    """List, not set: distinct label edges can share a target."""
    n = len(s)
    q = carry(s)
    h = max((i for i, c in enumerate(s) if c == 1), default=-1)
    out = []
    for j, c in enumerate(s):
        if not c or j < h:
            continue
        b = next((i for i in range(j, n) if q[i+1] == 0), n+q[-1]-1)
        if b == j:
            continue
        t = list(s)
        t[j] -= 1
        t = normalize(tuple(t))
        assert carry(t)[-1] in (q[-1], q[-1]-1)
        out.append((b-j, t))
    return tuple(out)


@lru_cache(None)
def adaptive(s, p):
    if not s:
        return int(p == 0)
    if p <= 0 or sum(c != 0 for c in s) > p or sum(s) < p:
        return 0
    dcounts = defaultdict(int)
    for d, t in edges(s):
        dcounts[d] += adaptive(t, p-1)
    return max(dcounts.values(), default=0)


@lru_cache(None)
def side_count(s, p):
    """Maximum number of viable side edges on any external-only adaptive spine."""
    e = carry(s)[-1]
    if not e or not adaptive(s, p):
        return 0
    ds = defaultdict(list)
    for d, t in edges(s):
        if adaptive(t, p-1):
            ds[d].append(t)
    res = 0
    for ts in ds.values():
        inside = sum(carry(t)[-1] == e for t in ts)
        outside = [t for t in ts if carry(t)[-1] < e]
        assert len(outside) <= 1
        res = max(res, inside + (side_count(outside[0], p-1) if outside else 0))
    return res


@lru_cache(None)
def opportunities(s, L):
    """All external-only choices, with an imaginary closed block left of s.
    Count opens at distance <= L that would not be blocked by a one to its
    right. Also allow one terminal internal opportunity if e>0 and unblocked.
    No viability/defect assumption; stronger diagnostic of the geometric lemma.
    """
    e = carry(s)[-1]
    if not e:
        return 0
    unblocked = 1 not in s
    res = int(unblocked)  # optional terminal edge
    for d, t in edges(s):
        if carry(t)[-1] == e-1:
            res = max(res, int(unblocked and d <= L) + opportunities(t, L))
    return res


def main(N=10):
    states = pairs = spines = geometry = 0
    for n in range(1, N+1):
        row = [0, 0, 0, 0]
        for s in product(range(3), repeat=n):
            if normalize(s) != s:
                continue
            row[0] += 1
            e = carry(s)[-1]
            for p in range(sum(c != 0 for c in s), sum(s)+1):
                if p < e:
                    continue
                m = p-e
                a = adaptive(s, p)
                assert a <= factorial(m + int(e > 0)), (s, p, a)
                row[1] += 1
                if e and a:
                    sc = side_count(s, p)
                    assert sc <= m, (s, p, sc, m)
                    row[2] += 1
            if e and all(carry(s)[i] > 0 for i in range(1, n+1)):
                for L in range(1, 2*n+1):
                    o = opportunities(s, L)
                    assert 2*o <= L+1, (s, L, o)
                    row[3] += 1
        states += row[0]; pairs += row[1]; spines += row[2]; geometry += row[3]
        print(n, *row, flush=True)
    print('PASS', states, 'states;', pairs, 'adaptive parameters;', spines,
          'viable spine parameters;', geometry, 'geometric parameters', flush=True)

if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 10)
