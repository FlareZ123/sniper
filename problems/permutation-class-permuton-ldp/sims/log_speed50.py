#!/usr/bin/env python3
"""Finite regression for logarithmic LDP construction; no asymptotic inference."""
from itertools import permutations, product
from math import comb


def desc(p):
    return sum(a > b for a, b in zip(p, p[1:]))


def components(p):
    """Unique direct-sum components of a zero-based permutation."""
    out, start, top = [], 0, -1
    for i, a in enumerate(p):
        top = max(top, a)
        if top == i:
            out.append(tuple(x - start for x in p[start:i+1]))
            start = i+1
    assert start == len(p)
    return out


def factor_dp(p, m):
    """Independent exact membership: split into <= m interval permutations,
    each having at most one descent; no use of indecomposable count."""
    n = len(p)
    reachable = {0}
    for _ in range(m):
        new = set(reachable)
        for a in reachable:
            for b in range(a+1, n+1):
                q = p[a:b]
                if min(q) == a and max(q) == b-1 and desc(q) <= 1:
                    new.add(b)
        reachable = new
    return n in reachable


def formula(n, m):
    # Coefficient of sum_{r=0}^m (1-x)^(-r-1)(x^2/(1-2x))^r.
    return 1 + sum(comb(j+r, r)*comb(n-2*r-j+r-1, r-1)*2**(n-2*r-j)
                   for r in range(1, m+1) for j in range(n-2*r+1))


def main():
    census = 0
    for n in range(9):
        count = [0]*4
        # All binary labels, with independently recovered extremal fibers.
        enc = set()
        indec = set()
        for w in product((0,1), repeat=n):
            p = tuple(i for i, a in enumerate(w) if a == 1) + tuple(i for i, a in enumerate(w) if a == 0)
            enc.add(p)
            if n >= 2 and w[0] == 0 and w[-1] == 1:
                assert len(components(p)) == 1
                assert p not in indec
                indec.add(p)
        assert len(enc) == 2**n-n
        assert len(indec) == (2**(n-2) if n >= 2 else 0)
        for p in permutations(range(n)):
            comps = components(p)
            k = sum(len(c)>1 for c in comps)
            good = all(desc(c)<=1 for c in comps)
            q = tuple(n-1-a for a in p)
            for m in range(1,5):
                v = good and k <= m
                assert v == factor_dp(p,m), (n,p,m)
                count[m-1] += v
                if v and n >= 5:
                    assert not factor_dp(q,m)
                if v:
                    assert not any(p[i]>p[j]>p[l] for i in range(n) for j in range(i+1,n) for l in range(j+1,n))
            census += 1
        assert count == [formula(n,m) for m in range(1,5)], (n,count)
        print(n, count)
    print('PASS:', census, 'permutations; four exact class memberships per permutation; extrema encodings and reflection separation')


if __name__ == '__main__':
    main()
