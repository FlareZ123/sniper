#!/usr/bin/env python3
"""Exact arithmetic and finite target checks for the separator profile theorem.

No third-party packages. These are not a census of saturated host graphs.
"""
from fractions import Fraction
from itertools import product
from math import comb


def ceildiv(a, b):
    return -(-a // b)


def capacity(q, w):
    return max(q-w, w+1)


def layers(t):
    q, r = 6*t, 2*t
    plus = []
    minus = []
    for j in range(1, r+1):
        a = (3**j*comb(r-1, j) if j < r else 0) + 3**(j-1)*comb(r-1, j-1)
        plus.append((q-1-2*j, a))
        if j >= 2:
            minus.append((q-2*j, 2*3**(j-1)*comb(r-1, j-1)))
    return plus, minus


def bounds(t):
    q, N = 6*t, 16**t
    plus, minus = layers(t)
    assert plus[0] == (q-3, q-2)
    assert sum(a for _, a in plus) == N//2-1
    assert sum(a for _, a in minus) == N//2-2
    adj = q-2 + sum(ceildiv(q*a, capacity(q,w)) for w,a in plus[1:])
    # Each nonadjacent selected separator row is the omitted z, so in total
    # there are at most q such appearances across q witnesses.
    rational = sum((Fraction(q*a,capacity(q,w)) for w,a in minus), Fraction())
    cmin = min(capacity(q,w) for w,_ in minus)
    nonadj = ceildiv((rational-Fraction(q,cmin)).numerator,
                     (rational-Fraction(q,cmin)).denominator)
    # Optional exact integer relaxation: each layer's marginal costs to
    # decrease its ceiling are first s, then C,C,... (nondecreasing).
    base, costs = 0, []
    for w,a in minus:
        C = capacity(q,w)
        M = q*a
        k = ceildiv(M,C)
        base += k
        s = M-C*(k-1)
        assert 1 <= s <= C
        if s <= q:
            costs.append(s)
            costs.extend([C]*min(k-1,(q-s)//C))
    budget, reductions = q, 0
    for cost in sorted(costs):
        if cost > budget:
            break
        budget -= cost
        reductions += 1
    nonadj_exact = base-reductions
    assert nonadj_exact >= nonadj
    return adj, nonadj, nonadj_exact, adj+nonadj+1, adj+nonadj_exact+1


def check_target(t):
    # A row is a tuple of 2t two-bit linear-functionals on the direct-sum
    # mask planes. Each plane has masks 1,2,3. Fix the base row to zero and
    # the y mask to 1 in plane zero; coordinate choices are internal only.
    q, r = 6*t, 2*t
    got = [{}, {}]
    for v in product(range(4), repeat=r):
        j = sum(x != 0 for x in v)
        b = 1-int(bool(v[0]&1))
        w = sum((x&m).bit_count()%2 == 0 for x in v for m in (1,2,3))-b
        assert w+b == q-2*j
        if (b and j>=1) or (not b and j>=2):
            got[b][w] = got[b].get(w,0)+1
    plus, minus = layers(t)
    assert got[1] == dict(plus)
    assert got[0] == dict(minus)


def check_capacity(q):
    # Directly enumerate every possible D-neighborhood and y-adjacency.
    # Each used row has only one parity-compatible T-weight across z.
    maxcap = [{}, {}]
    maxcapB = [{}, {}]
    for profile in range(1 << q):
        d = profile.bit_count()
        for b in (0,1):
            compatible = [d-((profile>>z)&1) for z in range(q)
                          if (d-((profile>>z)&1)+b)%2 == 0]
            assert len(set(compatible))<=1
            if compatible:
                w=compatible[0]
                n=len(compatible)
                assert n <= capacity(q,w)
                maxcap[b][w] = max(maxcap[b].get(w,0),n)
                if d<=q-3:
                    maxcapB[b][w] = max(maxcapB[b].get(w,0),n)
    assert maxcap[1][q-3] == q-2
    assert maxcapB[1][q-3] == 3


def check_integer_relaxation(t):
    q=6*t
    _, minus=layers(t)
    # Independent DP over allocations of at most q omitted-row appearances.
    dp=[0]*(q+1)
    for w,a in minus:
        C=capacity(q,w)
        dp=[min(dp[b-m]+max(0,ceildiv(q*a-m,C)) for m in range(b+1))
            for b in range(q+1)]
    assert dp[q]==bounds(t)[2]


def main():
    for t in (2,3,4):
        check_target(t)
    for q in (12,18):
        check_capacity(q)
    for t in range(2,31):
        check_integer_relaxation(t)
    assert bounds(2)==(193,196,196,390,390)
    for t in range(2,101):
        q,N=6*t,16**t
        a,n,ne,B,Be=bounds(t)
        assert B<=Be and a>0 and n>0
        assert B>N+2*q-2
        # A weaker elementary asymptotic expression follows from
        # sqrt(q+1) <= ceil(sqrt(q+1)); compare without floating point.
        from math import isqrt
        root=isqrt(q+1)
        root+=root*root<q+1
        assert B >= Fraction(2*q*N,q+1+root)-2*q-2
        if t in (2,3,4,5,10,20,50,100):
            print('t',t,'q',q,'N',N,'neighbors',a,'nonneighbors',n,
                  'integer-nonneighbors',ne,'B',B,'B-integer',Be)
    print('PASS target distributions t=2..4; all profiles q=12,18; allocation DP t=2..30; exact bounds t=2..100')


if __name__ == '__main__':
    main()
