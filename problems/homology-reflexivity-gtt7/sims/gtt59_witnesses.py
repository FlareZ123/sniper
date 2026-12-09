#!/usr/bin/env python3
"""Exact independent GTT and homology-polytope witness verification, Agent 59."""
from itertools import combinations
from collections import Counter
from math import gcd
from functools import reduce

P = 101

def rank_mod(rows, p=P):
    a = [[x % p for x in row] for row in rows]
    r = 0
    for j in range(len(a[0])):
        k = next((k for k in range(r, len(a)) if a[k][j]), None)
        if k is None:
            continue
        a[r], a[k] = a[k], a[r]
        v = pow(a[r][j], -1, p)
        a[r] = [v*x % p for x in a[r]]
        for k in range(r+1, len(a)):
            v = a[k][j]
            a[k] = [(x-v*y) % p for x,y in zip(a[k],a[r])]
        r += 1
        if r == len(a):
            break
    return r

def check_gtt(a, d):
    n = len(a)
    e = list(combinations(range(n), 2))
    ix = {edge:i for i,edge in enumerate(e)}
    assert all(len(row)==n for row in a)
    assert all(a[i][i]==0 for i in range(n))
    assert all(0<=v<=d for row in a for v in row)
    assert all(a[i][j]+a[j][i]==d for i,j in e)
    def row(coeffs):
        z = [0]*len(e)
        for edge,c in coeffs:
            z[ix[edge]]=c
        return z
    active=[]
    for i,j in e:
        if a[i][j] in (0,d):
            active.append(row([((i,j),1)]))
    hist=Counter()
    for i,j,k in combinations(range(n),3):
        s=a[i][j]+a[j][k]+a[k][i]
        hist[s]+=1
        assert d<=s<=2*d
        if s in (d,2*d):
            active.append(row([((i,j),1),((j,k),1),((i,k),-1)]))
    r=rank_mod(active)
    assert r==len(e)
    grid=d//reduce(gcd,(v for row in a for v in row),d)
    print(f'GTT({n}) scaled by {d}: grid={grid}; triangle counts={sorted(hist.items())}; active={len(active)}; rank mod {P}={r}')
    return grid

A4 = [[0,1,1,4,2,4,4,4],[3,0,1,4,4,3,4,3],[3,3,0,4,4,4,3,3],[0,0,0,0,2,2,3,1],[2,0,0,2,0,2,3,3],[0,1,0,2,2,0,1,3],[0,0,1,1,1,3,0,2],[0,1,1,3,1,1,2,0]]
B6 = [[0,2,2,6,6,6,6,6],[4,0,4,6,4,6,6,4],[4,2,0,6,6,4,4,4],[0,0,0,0,2,4,4,4],[0,2,0,4,0,2,4,2],[0,0,2,2,4,0,2,4],[0,0,2,2,2,4,0,4],[0,2,2,2,4,2,2,0]]
C5 = [[0,1,3,3,2,5,5,3,3],[4,0,3,5,5,4,5,2,5],[2,2,0,3,3,5,2,0,3],[2,0,2,0,4,3,4,1,5],[3,0,2,1,0,3,4,2,5],[0,1,0,2,2,0,1,0,3],[0,0,3,1,1,4,0,2,3],[2,3,5,4,3,5,3,0,5],[2,0,2,0,0,2,2,0,0]]
D6 = [[0,1,2,6,2,5,6,5,5],[5,0,2,5,6,4,6,4,6],[4,4,0,6,5,5,4,3,5],[0,1,0,0,2,2,4,0,5],[4,0,1,4,0,3,5,4,6],[1,2,1,4,3,0,2,4,6],[0,0,2,2,1,4,0,2,5],[1,2,3,6,2,2,4,0,6],[1,0,1,1,0,0,1,0,0]]

def check_sum_complex():
    edges=list(combinations(range(1,8),2))
    tris=[t for t in combinations(range(8),3) if sum(t)%8 in (0,1,3)]
    assert len(tris)==21 and set(e for t in tris for e in combinations(t,2))==set(combinations(range(8),2))
    rows=[]
    for a,b,c in tris:
        coeffs={(b,c):1,(a,c):-1,(a,b):1}
        rows.append([coeffs.get(e,0) for e in edges])
    assert rank_mod(rows)==21
    w=[-3,-1,1,-1,-3,3,3,5,5,3,3,5,3,3,7,3,-1,3,3,3,7]
    vals=[sum(a*b for a,b in zip(row,w)) for row in rows]
    assert vals==[-3]+[3]*20
    assert any(v%3 for v in w)
    print(f'Sum complex: {len(tris)} triangles, complete 1-skeleton, rank mod {P}=21, polar evaluations={vals}; w/3 nonintegral')

if __name__=='__main__':
    assert check_gtt(A4,4)==4
    assert check_gtt(B6,6)==3
    assert check_gtt(C5,5)==5
    assert check_gtt(D6,6)==6
    check_sum_complex()
