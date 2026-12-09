#!/usr/bin/env python3
"""Exact finite diagnostics for support-obstruction-agent9.md (not the proof)."""
from fractions import Fraction
from itertools import combinations, combinations_with_replacement
from functools import lru_cache


def check_family(k, a, c):
    X = frozenset(range(k + 1))
    Y = X - {0}
    b, g = (k + 1, (2*k-1)*a, (2*k-1)*c+1), (k, (k-1)*a, k*c+1)
    f = tuple(bi-gi for bi, gi in zip(b, g))
    first = [(Y, (k-1)*a)] + [(frozenset({0, i}), a) for i in Y]
    last = [(Y, (k-1)*c+1)] + [(X-{i}, c) for i in Y]
    assert sum(w for _, w in first) == b[1]
    assert sum(w for _, w in last) == b[2]
    assert all(len(L) <= k and w > 0 for L, w in first+last)
    assert all(sum(w for L, w in first if x in L) >= f[1] for x in X)
    assert all(sum(w for L, w in last if A <= L) >= f[2] for A, _ in first)
    assert all(Fraction(f[i], b[i])+Fraction(f[j], b[j]) < 1
               for i, j in combinations(range(3), 2))
    assert b[0]//g[0] == 1 and b[2]//f[2] - b[0]//g[0] == 1
    assert g[0]*b[1] - b[0]*f[1] == k*(k-2)*a
    high_gap = Fraction(b[2], f[2])-2
    low_gap = 2-Fraction(b[2], g[2])
    assert high_gap == Fraction(c+1, (k-1)*c)
    assert low_gap == Fraction(c+1, k*c+1)
    assert 0 < low_gap < high_gap
    # The orientation-zero fractional-cover double count lower bound.
    assert 2 < Fraction(b[1], b[1]-f[1]) <= Fraction(b[2], f[2])
    # Rotation one: first-cover incidence; rotation two: last-cover incidence.
    assert 2 < Fraction(b[1], g[1]) <= Fraction(b[2], f[2])
    assert Fraction(b[2], g[2]) <= Fraction(b[1], f[1]) < 2


@lru_cache(None)
def full_table(b, k, h):
    """For each number of distinct full labels, best minimum colour degree."""
    labels = list(combinations(range(b), k))
    best = [0]*(h+1)
    for inds in combinations_with_replacement(range(len(labels)), h):
        deg = [0]*b
        for i in inds:
            for x in labels[i]:
                deg[x] += 1
        s = len(set(inds))
        best[s] = max(best[s], min(deg))
    return best


def full_yes(b, k, h, f, S):
    if k*h < b*f or S*k < b:
        return False
    return max(full_table(b, k, h)[:S+1]) >= f


def check_kernel():
    checked = reduced = 0
    for k in (2, 3):
        for b in range(k+1, 8):
            q, r = divmod(b, k)
            if not r:
                continue
            for f in (1, 2, 3):
                for h in range((b*f+k-1)//k, min(5, (q+1)*f-1)+1):
                    for d in (1, 2, 3, 4):
                        old = full_yes(b, k, h, f, q+d)
                        if d == 1:
                            assert not old
                        else:
                            t = max(0, q-d+1)
                            new = full_yes(b-t*k, k, h-t*f, f, q+d-t)
                            assert old == new, (b, k, h, f, d)
                            reduced += bool(t)
                        checked += 1
    return checked, reduced


if __name__ == '__main__':
    count = 0
    for k in range(4, 101):
        for a in range(1, 4):
            for c in range(1, 4):
                check_family(k, a, c)
                count += 1
    checked, reduced = check_kernel()
    print(f'{count} constructed strict-slack families; {checked} exact full-support profiles, {reduced} nontrivial numeric reductions: PASS')
