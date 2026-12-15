#!/usr/bin/env python3
"""Exact scalar and local-law checks for Agent61's bipartite cycle charge.

No optimizer, floating decision, graph-order assumption, or global graph scan.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product

p, u = Q(11, 50), Q(9, 20)
t = 1 - p


def F(k):
    return 1 - t**k - k*p*t**(k-1)


def B(d):
    return u**(d-1)*(d-(d-1)*u)


def tau(d):
    return min(Q(1), u/F(d-1))


def pivot(k):
    return k*p*t**(k-1)


def e(d):
    return p+t*B(d)-tau(d)*F(d)


def bad(probs):
    """Probability of fewer than two retained positions."""
    z, o = Q(1), Q(0)
    for r in probs:
        z, o = z*r, o*r+z*(1-r)
    return z+o


def local(sets):
    # b has been fixed to be unseeded; the sets are the other neighbors of
    # each neighbor of b. Distinct flags are independent before thinning.
    d = [len(s)+1 for s in sets]
    y = sorted(set().union(*sets))
    actual = Q(0)
    for flags in product((0, 1), repeat=len(y)):
        chosen = {v for v, f in zip(y, flags) if f}
        r = [tau(k) if len(s & chosen) >= 2 else Q(0)
             for k, s in zip(d, sets)]
        actual += p**len(chosen)*t**(len(y)-len(chosen))*bad(r)
    independent = bad([tau(k)*F(k-1) for k in d])
    charge = Q(0)
    for i, j in combinations(range(len(sets)), 2):
        m = len(sets[i] & sets[j])
        if m:
            a, b = pivot(d[i]-2), pivot(d[j]-2)
            charge += m*p*t*tau(d[i])*tau(d[j])*(a*b if m == 1 else min(a,b))
    assert actual <= independent+charge
    assert independent <= B(len(sets))
    return actual-independent


def main():
    # Tail d>=13 uses F(d)>=u and monotonic B, proved by adding trials.
    w = {3:4278, 4:1962, 5:183, 6:-1197}
    for d in range(3, 13):
        assert e(d) < Q(w.get(d,-2295),10000)
    assert F(13) > u and p+t*B(13)-u < Q(-2295,10000)
    assert sum(w.values())-4*2295 == -3954
    # k*p*t^(k-1) rises until k=4 and then falls: ratio (k+1)t/k.
    assert all(pivot(k) <= pivot(4) for k in range(1,5))
    assert Q(5,4)*t < 1
    P = pivot(4)
    assert t*p*t*P**2 < Q(234,10000)
    assert t*p*t*P < Q(559,10000)
    assert 4*Q(21,5)*234 < 3954
    assert 4*Q(7,4)*559 < 3954
    # Splitting one sensitive occurrence from a common sensitive group of k.
    # The proof is all k; this is a finite independent arithmetic replay.
    for k in range(1,13):
        for r in range(-1,k+3):
            common = t*int(0>=r)+p*int(k+1>=r)
            split = sum((p if a else t)*(p if b else t)*int(a+k*b>=r)
                        for a,b in product((0,1),repeat=2))
            assert abs(common-split) <= p*t
            assert common-split == (p*t if r==k+1 else -p*t if r==1 else 0)
    pool = [set(x) for x in combinations(range(5),2)]
    gaps = [local(sets) for c in (3,4)
            for sets in combinations_with_replacement(pool,c)]
    extra = [({0,1,2},{0,3,4},{1,4,5},{2,3,5}),
             ({0,1,2},{0,1,3},{1,2,4}),
             ({0,1,2,3},{0,1,4,5},{2,3,4,5},{0,2,4}),
             ({0,1},{0,2,3},{1,3,4,5},{2,4,5})]
    gaps += [local(tuple(map(set,x))) for x in extra]
    assert any(g>0 for g in gaps)
    print(f'PASS: exact degree/tail and cycle-charge bounds; 12 splitting sizes; {len(gaps)} literal local laws; strict positive dependence examples')


if __name__ == '__main__':
    main()
