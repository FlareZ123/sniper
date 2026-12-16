#!/usr/bin/env python3
"""Exact constructor/checker for the punctured-rectangle shift theorem.

Uses integer polynomial coefficients only; no optimization or search premise.
The large grid checks the reduced degree a-1 polynomial after verifying the
common root multiset. Small rectangles independently count weak fillings.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement
from math import factorial, gcd, prod


def poly(shifts):
    p = [1]
    for k in shifts:
        q = [0] * (len(p) + 1)
        for i, c in enumerate(p):
            q[i] += k * c
            q[i + 1] += c
        p = q
    return p


def word_sum(words, length):
    out = [0] * (length + 1)
    for mult, w in words:
        assert mult >= 0 and len(w) == length
        for i, c in enumerate(poly(w)):
            out[i] += mult * c
    return out


def construct(a, b):
    assert 2 <= a <= b
    n = a * b
    hooks = Counter(i + j + 1 for i in range(a) for j in range(b))
    denom = prod(k**v for k, v in hooks.items())
    e, r = divmod(factorial(n), denom)
    assert r == 0
    g = gcd(a, b)
    assert e % g == 0
    aa, bb, ee = a // g, b // g, e // g
    v = (ee * pow(bb, -1, aa)) % aa if aa > 1 else 0
    u, r = divmod(ee - bb*v, aa)
    assert r == 0 and u >= 0 and v >= 0 and a*u + b*v == e
    hi = tuple(range(b-1, a+b-1))
    lo = tuple(range(-1, a-1))
    wa = [(u, hi[:j] + lo[j+1:]) for j in range(a)]
    wb = [(v, tuple(range(j, j+a-1))) for j in range(b)]
    q = Counter({k: min(hooks[k+1], hooks[k+2])
                 for k in range(a+b-2)})
    common = tuple(k for k, m in sorted(q.items()) for _ in range(m))
    w = wa + wb
    assert Counter(common) + Counter(hi) == Counter(i+j for i in range(a) for j in range(b))
    assert Counter(common) + Counter(lo) == Counter(i+j-1 for i in range(a) for j in range(b))
    assert all(0 <= k <= a+b-3 for k in common)
    assert all(0 <= k <= a+b-3 for _, z in w for k in z)
    assert len(common) == n-a
    assert sum(m for m, z in w) == e
    delta = [x-y for x, y in zip(poly(hi), poly(lo))]
    assert delta[-1] == 0
    c = word_sum(w, a-1)
    assert [n*x for x in c] == [e*x for x in delta[:-1]]
    return e, common, w


def weak_fillings(a, b, t):
    """Independent row-by-row weak maps of the punctured grid to [t]."""
    if t == 0:
        return 0
    rows = list(combinations_with_replacement(range(1, t+1), b))
    counts = {r: 1 for r in combinations_with_replacement(range(1,t+1), b-1)}
    # The first row begins in column 1; all subsequent rows are full.
    nxt = {r: sum(v for s, v in counts.items()
                  if all(x <= y for x,y in zip(s, r[1:]))) for r in rows}
    for _ in range(2, a):
        nxt = {r: sum(v for s, v in nxt.items()
                      if all(x <= y for x,y in zip(s, r))) for r in rows}
    return sum(nxt.values())


def evaluation(common, words, t):
    return prod(t+k for k in common) * sum(m*prod(t+k for k in z) for m,z in words)


def main():
    cases = fills = both_needed = 0
    for a in range(2, 33):
        for b in range(a, 81):
            e, q, w = construct(a,b)
            both_needed += int(e%a != 0 and e%b != 0)
            cases += 1
            if b <= 6 and a <= 5:
                for t in range(1,5):
                    assert evaluation(q,w,t) == factorial(a*b-1)*weak_fillings(a,b,t)
                    fills += 1
    print(f'PASS {cases} exact reduced polynomial certificates, {fills} independent weak-filling evaluations, {both_needed} cases with neither dimension dividing e')
    for a,b in [(2,3),(3,8),(4,7),(4,31),(11,19),(25,49)]:
        e,q,w=construct(a,b)
        print(f'{a}x{b}: cap={a+b-3}, e mod a={e%a}, e mod b={e%b}, positive word types={sum(m>0 for m,z in w)}')


if __name__ == '__main__':
    main()
