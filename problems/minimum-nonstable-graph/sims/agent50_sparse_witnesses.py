#!/usr/bin/env python3
"""Exact independent-set counts and Hurwitz minors for the sparse witnesses."""
from math import comb

cases = [
    ([16426,1045,4618,1301,2122,1,272,1280,20680,4,8330,16,260,1024,257],
     [1,15,84,236,373,360,241,124,45,10,1],21,7,-6308342086),
    ([3328,5120,6912,1024,7680,2048,512,6144,24581,8276,27,181,8342,4864,256],
     [1,15,83,227,349,336,232,123,45,10,1],22,7,-12791931402),
    ([11776,1280,16128,1024,8192,4096,2048,6400,16518,49157,15,197,164,21,768,512],
     [1,16,98,308,548,570,354,145,47,10,1],22,6,-1087307968),
    ([4608,256,11776,6144,256,13568,512,13824,50,197,16548,32780,169,65700,1024,2048,8192],
     [1,17,114,400,816,1019,813,447,186,57,11,1],22,7,-1426097068724),
]

def determinant(a):
    a = [row[:] for row in a]
    n = len(a)
    sign, prev = 1, 1
    for k in range(n-1):
        if not a[k][k]:
            j = next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None: return 0
            a[k],a[j] = a[j],a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z = a[i][j]*pivot-a[i][k]*a[k][j]
                assert z%prev == 0
                a[i][j] = z//prev
            a[i][k] = 0
        prev = pivot
    return sign*a[-1][-1]

for adj, expected, m, k, minor in cases:
    n = len(adj)
    assert all(0<=a<1<<n and not(a>>i&1) for i,a in enumerate(adj))
    assert all((adj[i]>>j&1)==(adj[j]>>i&1) for i in range(n) for j in range(n))
    assert sum(a.bit_count() for a in adj)==2*m
    seen = 1
    while True:
        new = seen
        for i,a in enumerate(adj):
            if seen>>i&1: new |= a
        if new == seen: break
        seen = new
    assert seen == (1<<n)-1
    p = [0]*(n+1)
    for s in range(1<<n):
        if all(not(s>>i&1) or not(s&a) for i,a in enumerate(adj)):
            p[s.bit_count()]+=1
    while p[-1]==0: p.pop()
    assert p==expected
    d=len(p)-1
    h=p[::-1]
    minors=[determinant([[h[2*j-i+1] if 0<=2*j-i+1<=d else 0
                          for j in range(r)] for i in range(r)])
            for r in range(1,d+1)]
    assert minors[k-1]==minor<0
    print(n,m,p,minors)
