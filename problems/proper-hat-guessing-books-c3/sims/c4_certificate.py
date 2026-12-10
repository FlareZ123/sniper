#!/usr/bin/env python3
"""Exact arithmetic certificate for C4=305 (Agent 67).
No optimization solver, floating point, or external dependencies.
The manuscript proves that its finite profiles cover arbitrary proper sets.
"""
from functools import lru_cache
from itertools import product
from math import isqrt

N = 296
INF = 10000

def f2(n):
    z = isqrt(4*n)
    return z + (z*z != 4*n)

# D[m][n]: minimum sum f2(parts) over partitions of n with parts in [4,m].
D = [[0] + [INF]*N for _ in range(N+1)]
for m in range(1, N+1):
    D[m] = D[m-1][:]
    if m >= 4:
        for n in range(m, N+1):
            D[m][n] = min(D[m][n], f2(m) + D[m][n-m])
G = [0] + [min((m+f2(m)+D[m][n-m] for m in range(4,n+1)), default=INF)
           for n in range(1,N+1)]
assert all(G[n] >= n for n in range(1,33))
assert G[33] == 32

@lru_cache(None)
def best(a,e,cap):
    """Largest possible sum(x-G[x]) over a parts [33,cap] of total e."""
    if a == 0:
        return 0 if e == 0 else -INF
    if e < 33*a or e > cap*a:
        return -INF
    return max((x-G[x]+best(a-1,e-x,x)
                for x in range(max(33,(e+a-1)//a),min(cap,e-33*(a-1))+1)),
               default=-INF)

def profiles(e,a):
    """All nonincreasing partitions satisfying max + sum G[x] < e."""
    out=[]
    def go(xs,rem,slack):
        k=a-len(xs)
        if k == 0:
            if rem == 0 and slack > xs[0]:
                out.append(tuple(xs))
            return
        cap=xs[-1] if xs else rem
        for x in range(max(33,(rem+k-1)//k),min(cap,rem-33*(k-1))+1):
            new=slack+x-G[x]
            if new+best(k-1,rem-x,x) <= (xs[0] if xs else x):
                continue
            go(xs+[x],rem-x,new)
    go([],e,0)
    return out

# A minimal Hall witness has some axis >=5 and every slice has >=33 tuples.
# For all e<=296, no >=6 axis, and e>=289.
for e in range(165,297):
    for a in range(5,e//33+1):
        if e < 289 or a > 5:
            assert profiles(e,a) == [], (e,a)

expected = {
289: [(64,64,64,64,33)],
290: [(64,64,63,63,36),(64,64,64,62,36),(64,64,64,63,35),(64,64,64,64,34)],
291: [(64,64,64,63,36),(64,64,64,64,35)],
292: [(64,64,64,63,37),(64,64,64,64,36)],
293: [(64,64,64,63,38),(64,64,64,64,37),(65,64,64,64,36)],
}
for e,exp in expected.items():
    assert profiles(e,5) == exp, (e,profiles(e,5))
    for xs in exp:
        ex=e-1-xs[0]-sum(G[x] for x in xs)
        assert xs[0]+ex<=66
        big=[x for x in xs if 62<=x<=64]
        assert len(big)>= (4 if e<=292 else 3)
        for x in big:
            assert (x==62 and G[x]+ex<=48) or (x>=63 and G[x]+ex<=50)
for e,num in [(294,14),(295,42),(296,52)]:
    ps=profiles(e,5)
    assert len(ps)==num
    for xs in ps:
        ex=e-1-xs[0]-sum(G[x] for x in xs)
        assert xs[0]<=64 and sum(x>=59 for x in xs)>=3 and ex<=2
        assert all(G[x]<=48 for x in xs if x>=59)

# Triple slice profiles (all coordinate support sizes <=5, every 2D slice >=4).
# Each pair slice has <=25 pairs. a=1,2 cannot hold >=59 tuples.
def pair_profiles(e,a,P):
    out=[]
    def go(xs,rem):
        k=a-len(xs)
        if k==0:
            if rem==0 and xs[0]+sum(map(f2,xs))<=P:
                out.append(tuple(xs))
            return
        cap=min(xs[-1] if xs else 25,rem-4*(k-1))
        for x in range(max(4,(rem+k-1)//k),cap+1):
            go(xs+[x],rem-x)
    go([],e)
    return out
for a in (3,5):
    assert not pair_profiles(62,a,48)
    for e in (63,64):
        assert not pair_profiles(e,a,50)
small5={
59:[(12,12,12,12,11),(13,12,12,11,11),(13,12,12,12,10),(13,13,12,12,9),(14,12,12,12,9)],
60:[(12,12,12,12,12),(13,12,12,12,11)],
61:[(13,12,12,12,12)],
62:[],63:[],64:[]}
for e,exp in small5.items():
    assert pair_profiles(e,5,49)==exp

# Literal optimal witness: disjoint 4^4 core, plus 3^3 + 2*3 slice,
# borrowing color 0 of first support as the new fourth-axis color.
A,B,C,Dd=[list(range(4*i,4*i+4)) for i in range(4)]
core=set(product(A,B,C,Dd))
extra=set(product(A[1:],B[:3],C[:3],[A[0]])) | set(product(A[1:3],B[3:],C[:3],[A[0]]))
W=core|extra
assert len(W)==289 and all(len(set(t))==4 for t in W)
assert len(set().union(*map(set,W)))==16
proj=[len({t[:i]+t[i+1:] for t in W}) for i in range(4)]
assert sum(proj)==288
print('PASS: C4 lower arithmetic; 289 proper tuples, projections',proj, '16 colors, cost 305')
