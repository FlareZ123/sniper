#!/usr/bin/env python3
"""Exact replay of S7-invariant positive sixth-power lifts. Python 3, stdlib only."""
from fractions import Fraction as Q
from itertools import combinations, product
from pathlib import Path
from math import prod, comb
import base64, json, zlib

N = 8
DEGS = (1, 1, 2, 3, 4, 5, 6)
EXPS = [e for e in product(*(range(6//d + 1) for d in DEGS))
        if sum(a*b for a,b in zip(e,DEGS)) == 6]
C = list(combinations(range(1,N),2))
S = [(0,i) for i in range(1,N)]
ORBITS = (C,S)

def edge(ij):
    return tuple(int(i in ij) for i in range(N))

def cubic(x):
    return sum(x)**3 - 6*sum(x)*sum(t*t for t in x) + 8*sum(t**3 for t in x)

def value(x):
    b = (x[0],) + tuple(sum(t**j for t in x[1:]) for j in range(1,7))
    return tuple(prod(t**j for t,j in zip(b,e)) for e in EXPS)

def mul2(a,b):
    return tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(3))

def d2(v,w):
    # Compute coefficient of t^2 in each basis polynomial at v+t*w.
    b = [(v[0],w[0],0)]
    for j in range(1,7):
        b.append(tuple(sum(comb(j,k)*v[i]**(j-k)*w[i]**k for i in range(1,N))
                       if k<=j else 0 for k in range(3)))
    out = []
    for e in EXPS:
        a=(1,0,0)
        for f,m in zip(b,e):
            for _ in range(m): a=mul2(a,f)
        out.append(2*a[2])
    return tuple(out)

def orbit_target(A,B):
    rows=[d2(edge(A[0]),edge(w)) for w in B]
    return tuple(len(A)*sum(col) for col in zip(*rows))

T = tuple(tuple(orbit_target(A,B) for B in ORBITS) for A in ORBITS)

def target(p,k):
    return tuple(sum(a*b*T[i][j][l] for i,a in enumerate((1-p,p))
                     for j,b in enumerate((1-k,k))) for l in range(len(EXPS)))

def positive_solution(cols,t):
    # Independently solve the overdetermined exact system using Gauss-Jordan.
    n=len(cols); m=len(t)
    a=[[Q(c[i]) for c in cols]+[Q(t[i])] for i in range(m)]
    for j in range(n):
        piv=next(i for i in range(j,m) if a[i][j])
        a[j],a[piv]=a[piv],a[j]
        v=a[j][j]; a[j]=[x/v for x in a[j]]
        for i in range(m):
            if i!=j and a[i][j]:
                v=a[i][j]; a[i]=[x-v*y for x,y in zip(a[i],a[j])]
    assert all(not x for row in a[n:] for x in row), 'inconsistent system'
    w=[a[i][-1] for i in range(n)]
    assert all(x>0 for x in w), 'nonpositive coefficient'
    assert tuple(sum(x*c[i] for x,c in zip(w,cols)) for i in range(m)) == t
    return w

def main():
    data=Path(__file__).with_name('weighted_star_clique44.b64').read_text()
    d=json.loads(zlib.decompress(base64.b64decode(data)))
    pts=d['points']; cells=d['cells']; assert len(EXPS)==30
    assert len(pts)==227 and len(cells)==18
    assert all(len(x)==N and any(x) and cubic(x)==0 for x in pts)
    vals=[value(x) for x in pts]; prev=Q(1,1000); n=0
    for a,b,k,ia,ib in cells:
        a,b,k=map(Q,(a,b,k))
        assert a==prev and a<b and 0<k<1
        for p,ids in ((a,ia),(b,ib)):
            assert len(ids)==len(set(ids))==23 and all(0<=i<len(pts) for i in ids)
            positive_solution([vals[i] for i in ids],target(p,k)); n+=1
        prev=b
    assert prev==Q(999,1000) and n==36
    print(f'PASS: {len(pts)} cubic points, {len(cells)} intervals, {n} positive endpoint cubatures, {n*len(EXPS)} exact equations.')

if __name__=='__main__': main()
