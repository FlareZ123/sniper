#!/usr/bin/env python3
"""Exact scalar and chain-profile audit; not a parking-history census."""
from fractions import Fraction as Q
from itertools import combinations
from math import factorial as fac, prod


def fall(e, s):
    return prod(range(e - s + 1, e + 1))


def local(k, s):
    """Largest inverse run-factorial debit for s marks among k-1 tails."""
    q, r = divmod(k - s, s + 1)
    return Q(1, fac(q) ** (s + 1 - r) * fac(q + 1) ** r)


def literal(k, marks):
    cuts = [-1, *marks, k]
    return Q(1, prod(fac(b-a-1) for a,b in zip(cuts, cuts[1:])))


def shape_bound(ks, J):
    p = [Q(1)] + [Q(0)] * J
    for k in ks:
        v = [local(k,s) / fac(s) for s in range(min(J,k-1)+1)]
        p = [sum((p[i-s]*v[s] for s in range(min(i,len(v)-1)+1)), Q(0))
             for i in range(J+1)]
    return fac(J)*p[J]


def shapes(n, lo=2):
    yield ()
    for k in range(lo,n+1):
        for ks in shapes(n-k,k):
            yield (k,*ks)


def main():
    local_count = literal_count = peak_count = shape_count = 0
    for e in range(81):
        for s in range(e+1):
            assert 2**(e-s) <= fall(e,s)*2**max(e-2*s,0)
            assert local(e+1,s)/fac(s) <= Q(fall(e,s),fac(s)*2**(e-s))
            local_count += 1
    for k in range(2,15):
        for s in range(k):
            weights = [literal(k,ms) for ms in combinations(range(k-1),s)]
            assert max(weights) == local(k,s)
            literal_count += len(weights)
    for J in range(1,41):
        D = prod(range(1,2*J,2))
        for E in range(J,6*J+1):
            assert fall(E,J) <= D*2**(E-J)
            if E in (2*J-1,2*J):
                assert fall(E,J) == D*2**(E-J)
            peak_count += 1
    expected = {
        12: {(2,)*5: Q(15), (2,)*6: Q(15), (2,)*7: Q(105,8),
             (2,2,2,2,3): Q(25,2), (2,2,2,3): Q(49,4)},
        13: {(2,)*5: Q(15), (2,)*6: Q(15), (2,)*7: Q(105,8)},
        14: {(2,)*5: Q(15), (2,)*6: Q(15)},
    }
    for h in range(12,15):
        bad = {}
        for ks in shapes(h+2):
            val = shape_bound(ks,3)
            E = sum(k-1 for k in ks)
            assert val <= (Q(fall(E,3),2**(E-3)) if E>=3 else 0)
            if val > h:
                bad[ks] = val
            shape_count += 1
        assert bad == expected[h], (h,bad)
        print('J=3 h=%d residual shapes:' % h, sorted(bad.items()))
    print('PASS local=%d literal=%d peak=%d shapes=%d' %
          (local_count,literal_count,peak_count,shape_count))


if __name__ == '__main__':
    main()
