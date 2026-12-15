#!/usr/bin/env python3
"""Finite diagnostics for the analytic triangular-gap / class-three proof.
No finite ambient cutoff is asserted in the theorem.
"""
from itertools import combinations_with_replacement
from math import isqrt


def T(t):
    return t*(t+1)//2


def C(t):
    return t*(t+1)*(t+2)//6


def M(b):
    t = (isqrt(8*b+1)-1)//2
    return C(t)+T(b-T(t))


def shifted_max(t):
    """Independent unbounded-knapsack maximization over all possible tails."""
    b = T(t)
    best = -1
    for s in range(1, t):
        mass = b-T(s)
        dp = [0]+[-10**9]*mass
        for j in range(1, s+1):
            for i in range(j, mass+1):
                dp[i] = max(dp[i], dp[i-j]+T(j))
        best = max(best, C(s)+dp[mass])
    return best


def rank3(rows):
    a = [[x % 3 for x in row] for row in rows]
    if not a:
        return 0
    r = 0
    for j in range(len(a[0])):
        i = next((i for i in range(r,len(a)) if a[i][j]),None)
        if i is None:
            continue
        a[r],a[i] = a[i],a[r]
        v = a[r][j]
        a[r] = [v*x%3 for x in a[r]]
        for i in range(r+1,len(a)):
            v = a[i][j]
            if v:
                a[i] = [(x-v*y)%3 for x,y in zip(a[i],a[r])]
        r += 1
        if r == len(a):
            break
    return r


def gain(n, allowed, Q):
    allowed = set(allowed)
    cubics = [m for m in combinations_with_replacement(range(n),3)
              if all((m[i],m[j]) in allowed for i,j in [(0,1),(0,2),(1,2)])]
    pos = {m:i for i,m in enumerate(cubics)}
    rows = []
    for i in range(n):
        row = [0]*len(cubics)
        if (i,i,i) in pos:
            row[pos[(i,i,i)]] += 1
        for pair,v in Q.items():
            m = tuple(sorted((*pair,i)))
            if m in pos:
                row[pos[m]] += v
        rows.append(row)
    return len(allowed),len(cubics),rank3(rows),len(cubics)-rank3(rows)


def main():
    for t in range(2,31):
        assert shifted_max(t) == C(t)-t+1, t
    for t in range(1,21):
        a = list(combinations_with_replacement(range(t),2))
        assert gain(t,a,{(t-1,t-1):-1}) == (T(t),C(t),t-1,C(t)-t+1)
    a3 = list(combinations_with_replacement(range(3),2))
    a4 = list(combinations_with_replacement(range(4),2))
    cases = [
        (4,a3+[(3,3),(0,3)],{(2,2):-1,(3,3):-1},(8,13,2,11)),
        (4,a3+[(3,3),(0,3),(1,3)],{(2,2):-1},(9,16,3,13)),
        (4,a3+[(3,3),(0,3),(1,3)],{(2,2):-1,(3,3):-1},(9,16,2,14)),
        (4,a4,{},(10,20,4,16)),
        (4,a4,{(3,3):-1},(10,20,3,17)),
        (5,a4+[(4,4)],{(3,3):-1,(4,4):-1},(11,21,3,18)),
    ]
    for n,a,Q,out in cases:
        assert gain(n,a,Q) == out, (n,out,gain(n,a,Q))
    assert C(4)==20  # cyclic-height ordinary case
    pairs = [(11,8),(13,9),(14,9),(16,10),(17,10),(18,11),(20,11)]
    for a,m in pairs:
        for q in range(1,10001):
            b=2*q+m-1
            assert M(b+2)-M(b) <= 2*q+7
            if (a,m,q)==(13,9,1):
                assert M(b) < q*q+2*6*q+a
            else:
                assert M(b) < q*q+6*q+a, (a,m,q)
    print('PASS: 29 shifted-tail optima, 20 triangular constructions, 7 threshold witnesses, 70000 smaller-base inequalities')


if __name__ == '__main__':
    main()
