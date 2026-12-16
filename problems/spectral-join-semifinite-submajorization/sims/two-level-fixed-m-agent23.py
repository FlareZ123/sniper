#!/usr/bin/env python3
"""Exact arithmetic regression of the scalar-sum recursion and interpolation.

This checks rational bookkeeping, unimodular gap brackets, and the independent
finite partition DP for several concave moments. It is not a proof of the
operator-theoretic stationary-point lemma or spectral-tetris construction.
"""
from fractions import Fraction as F
from functools import lru_cache


def flat(m, r, k):
    """Can a rank-k projection in dimension r have an m-block scalar pinching?"""
    if k in (0, r):
        return True
    n, t = k, r
    while True:
        if t < 0 or t > m*n:
            return False
        t = min(t, m*n-t)
        if t % n == 0:
            return True
        if t < n:
            return False
        if t >= 2*n:
            assert m >= 5
            return True  # [2,m-2], spectral-tetris base
        n = t-n  # Naimark complement (total rank t unchanged)


def bracket(m, r, k):
    x = F(k,r)
    if flat(m,r,k):
        return x,x
    if x > F(1,2):
        lo,hi = bracket(m,r,r-k)
        return 1-hi,1-lo
    if m == 1:
        return F(0),F(1)
    if m == 2:
        return F(0),F(1,2)
    if m == 3:
        return (F(0),F(1,3)) if x < F(1,3) else (F(1,3),F(1,2))
    # Ordered discrete lower-half ratios; if x is nonflat, it lies in a
    # finite gap and the loop terminates (proved in the manuscript).
    lo = F(0)
    u,v = F(0),F(1)
    for _ in range(r+2):
        for a in (u,v):
            hi = 1/(m-a)
            if lo < x < hi:
                return lo,hi
            assert x != hi
            lo = hi
        u,v = (m-u)/(m-1-u),(m-v)/(m-1-v)
    raise AssertionError((m,r,k,'unbracketed'))


def interpolated_spectrum(m,r,k):
    lo,hi=bracket(m,r,k)
    if lo==hi:
        return ((r,lo),)
    p,q=lo.numerator,lo.denominator
    pp,qq=hi.numerator,hi.denominator
    assert pp*q-p*qq==1
    n=pp*r-qq*k
    nn=q*k-p*r
    assert n>0 and nn>0
    assert n*q+nn*qq==r and n*p+nn*pp==k
    assert flat(m,q,p) and flat(m,qq,pp)
    return ((n*q,lo),(nn*qq,hi))


def evaluate(m,r,k,g):
    return sum(c*g(x) for c,x in interpolated_spectrum(m,r,k))


def dp_control(m,R,g):
    # Complete independent enumeration of all multisets of feasible scalar
    # blocks, via an integer partition dynamic program on (dimension,rank).
    dp=[[None]*(r+1) for r in range(R+1)]
    dp[0][0]=F(0)
    valid=[(d,j,d*g(F(j,d))) for d in range(1,R+1)
           for j in range(d+1) if flat(m,d,j)]
    for r in range(1,R+1):
        for k in range(r+1):
            vals=[dp[r-d][k-j]+v for d,j,v in valid if d<=r and
                  0<=k-j<=r-d]
            dp[r][k]=max(vals)
            assert dp[r][k]==evaluate(m,r,k,g),(m,r,k,dp[r][k])
    return R*(R+3)//2


def rank_three_control(m,r):
    """Closed cases in the manuscript; compare complete rank-3 spectrum."""
    assert r>=4
    if r>=3*m:
        ans=[(r-3*m,F(0)),(3*m,F(1,m))]
    elif r==3*m-1 or r==3*m-2:
        s=3*m-r
        ans=[((3-s)*m,F(1,m)),(s*(m-1),F(1,m-1))]
    elif r==4 and m==3:
        ans=[(1,F(1)),(3,F(2,3))]
    elif r==5 and m==3:
        ans=[(2,F(1,2)),(3,F(2,3))]
    else:
        ans=[(r,F(3,r))]
    return dict((x,c) for c,x in ans if c)


if __name__=='__main__':
    checks=0
    rank_three=0
    # Directly check scalar feasibility and the gap construction across
    # small and moderate dimensions (exact rationals only).
    for m in range(1,17):
        for r in range(1,101):
            for k in range(r+1):
                spec=interpolated_spectrum(m,r,k)
                assert sum(c for c,x in spec)==r
                assert sum(c*x for c,x in spec)==k
                assert all(flat(m,x.denominator,x.numerator) for c,x in spec)
                assert flat(m,r,k)==(len(spec)==1)
                checks+=1
            if r>=4:
                spec=interpolated_spectrum(m,r,3)
                assert {x:c for c,x in spec}==rank_three_control(m,r),(m,r,spec)
                rank_three+=1
    dp_checks=0
    for m in range(1,9):
        for g in (lambda x:-x*x,lambda x:min(x,F(1,3)),lambda x:min(x,F(3,7))):
            dp_checks+=dp_control(m,20,g)
    # Directly compare the universal near-saturated rank formula, including
    # k>r/2 (where it must still hold).
    deficit_checks=0
    for m in range(2,17):
        for k in range(1,41):
            for s in range(k+1):
                r=m*k-s
                assert r>=k
                spec=interpolated_spectrum(m,r,k)
                want={F(1,m):(k-s)*m,F(1,m-1):s*(m-1)}
                want={x:c for x,c in want.items() if c}
                assert {x:c for c,x in spec}==want,(m,k,s,spec,want)
                deficit_checks+=1
    print('scalar/interpolation',checks,'rank-three',rank_three,
          'partition DP',dp_checks,'near-deficit',deficit_checks)
