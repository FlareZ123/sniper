#!/usr/bin/env python3
"""Exact certificate for the regular S3 parity-code sextic moment lift."""
from fractions import Fraction as F
from itertools import product, permutations, combinations
from math import gcd, prod
from pathlib import Path

G = [(0,1,2,3,4,5), (1,0,4,5,2,3), (2,3,0,1,5,4),
     (3,2,5,4,0,1), (4,5,1,0,3,2), (5,4,3,2,1,0)]
P = [((0,1),(2,3),(4,5)), ((0,2),(1,4),(3,5)),
     ((0,5),(1,3),(2,4)), ((0,3),(0,4),(1,2),(1,5),(2,5),(3,4))]
C = {0,15,51,60}
AUT = (0,1,5,4,3,2)
CUTS = [
    (-3, 2, 5, 2, 0, 6), (-3, 5, 2, 2, 0, 6),
    (-2, 1, 1, 2, 0, 2), (-1, -1, 0, 0, 2, 0),
    (-1, -1, 2, 2, 0, 2), (-1, 0, -1, 0, 2, 0),
    (-1, 0, 0, 0, -2, 0), (-1, 0, 0, 0, 1, 0),
    (-1, 2, -1, 2, 0, 2), (0, -16, -1, 0, -8, 0),
    (0, -16, -1, 0, 8, 0), (0, -9, -1, 0, -6, 0),
    (0, -9, -1, 0, 6, 0), (0, -6, 6, 7, 0, 7),
    (0, -4, -1, 0, -4, 0), (0, -4, -1, 0, 4, 0),
    (0, -1, -16, 0, -8, 0), (0, -1, -16, 0, 8, 0),
    (0, -1, -9, 0, -6, 0), (0, -1, -9, 0, 6, 0),
    (0, -1, -4, 0, -4, 0), (0, -1, -4, 0, 4, 0),
    (0, -1, -1, 0, -2, 0), (0, -1, -1, 0, 2, 0),
    (0, -1, 0, 0, 0, 0), (0, 0, -1, 0, 0, 0),
    (0, 0, 0, -1, -1, 0), (0, 0, 0, -1, 1, 0),
    (0, 6, -6, 7, 0, 7), (1, -2, 1, 2, 0, 2),
    (1, 1, -2, 2, 0, 2), (1, 1, 1, -2, 0, 1),
    (2, -3, 5, 2, 0, 6), (2, -1, -1, 2, 0, 2),
    (2, 5, -3, 2, 0, 6), (5, -3, 2, 2, 0, 6),
    (5, 2, -3, 2, 0, 6),
]

def act(x,g):
    return tuple(x[i] for i in g)

def norm(r):
    d=gcd(*r)
    return tuple(x//d for x in r) if d else tuple(r)

def gram_cut(x):
    return norm([-2*sum(x[i]*x[j] for i,j in p) for p in P]
                + [0,sum(v*v for v in x)])

def verify_cuts():
    known={gram_cut(v) for v in product(range(-2,3),repeat=6) if any(v)}
    elementary={
      (-1,0,0,0,-2,0),(-1,0,0,0,1,0),
      (0,-1,0,0,0,0),(0,0,-1,0,0,0),
      (0,0,0,-1,-1,0),(0,0,0,-1,1,0),
      (-1,-1,0,0,2,0),(-1,0,-1,0,2,0)}
    for k in (1,2,3,4):
        for s in (-1,1):
            elementary.add((0,-k*k,-1,0,2*s*k,0))
            elementary.add((0,-1,-k*k,0,2*s*k,0))
    assert set(CUTS) <= known | elementary
    assert { (r[0],r[2],r[1],*r[3:]) for r in CUTS } == set(CUTS)

def rank(rows,n):
    a=[[F(x) for x in r] for r in rows]
    k=0
    for j in range(n):
        p=next((i for i in range(k,len(a)) if a[i][j]),None)
        if p is None: continue
        a[k],a[p]=a[p],a[k]
        v=a[k][j]
        a[k]=[x/v for x in a[k]]
        for i in range(k+1,len(a)):
            v=a[i][j]
            if v: a[i]=[x-v*y for x,y in zip(a[i],a[k])]
        k+=1
        if k==len(a): break
    return k

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def vertices():
    # Exact halfspace clipping; full dimension follows from the strict point.
    n=5
    vv=set(product((F(-1),F(1)),repeat=n))
    rows=[]
    for i in range(n):
        for s in (-1,1):
            rows.append(tuple(s*int(i==j) for j in range(n))+(1,))
    for r in CUTS:
        values={v:dot(r,v)-r[-1] for v in vv}
        good=[v for v in vv if values[v]<=0]
        bad=[v for v in vv if values[v]>0]
        active={v:{i for i,q in enumerate(rows) if dot(q,v)==q[-1]} for v in vv}
        out=set(good)
        for u in good:
            if values[u]==0: continue
            for v in bad:
                common=active[u]&active[v]
                if len(common)<n-1: continue
                if rank([rows[i][:-1] for i in common],n)<n-1: continue
                t=-values[u]/(values[v]-values[u])
                out.add(tuple(x+t*(y-x) for x,y in zip(u,v)))
        vv=out
        rows.append(r)
        assert vv
    return sorted(vv)

def compositions(n,d):
    if n==1:
        yield (d,)
    else:
        for i in range(d+1):
            for r in compositions(n-1,d-i):
                yield (i,*r)

def basis(d):
    return sorted({tuple(sorted({act(e,g) for g in G}))
                   for e in compositions(6,d)
                   if sum((x%2)<<i for i,x in enumerate(e)) in C})

def quartic_index(e):
    if max(e)==4: return 0
    if sum(x==1 for x in e)==4: return 5
    ij=tuple(i for i,x in enumerate(e) if x)
    return 1+next(j for j,p in enumerate(P) if ij in p)

def target_matrix(B6):
    T=[]
    for orb in B6:
        row=[0]*6
        for e in orb:
            for i,n in enumerate(e):
                if n>=2:
                    f=list(e); f[i]-=2
                    row[quartic_index(f)]+=n*(n-1)
        T.append(row)
    return T

def eval_orbit(orb,p):
    return sum(prod(x**k for x,k in zip(p,e)) for e in orb)

def decode(p):
    assert len(p)==6
    return tuple(int(c) if c.isdigit() else -int(c,36)+9 for c in p)

def solve_columns(A,b):
    m=len(A); n=len(A[0])
    rows=[[F(x) for x in r]+[F(y)] for r,y in zip(A,b)]
    for j in range(n):
        i=next((i for i in range(j,m) if rows[i][j]),None)
        assert i is not None, "dependent support"
        rows[j],rows[i]=rows[i],rows[j]
        p=rows[j][j]; rows[j]=[x/p for x in rows[j]]
        for i in range(m):
            if i==j: continue
            p=rows[i][j]
            if p: rows[i]=[x-p*y for x,y in zip(rows[i],rows[j])]
    assert all(not any(r) for r in rows[n:])
    return [rows[i][-1] for i in range(n)]

def verify():
    verify_cuts()
    assert len(G)==6 and len(set(G))==6
    assert all(act(g,h) in G for g in G for h in G)
    assert len({g[0] for g in G})==6
    assert all(sum(1<<g[i] for i in range(6) if (c>>i)&1) in C
               for g in G for c in C)
    assert all(act(act(AUT,g),AUT) in G for g in G)
    for j,k in enumerate((0,2,1,3)):
        assert {tuple(sorted((AUT[i],AUT[l]))) for i,l in P[j]}==set(P[k])
    assert all(sum(1<<AUT[i] for i in range(6) if (c>>i)&1) in C for c in C)
    B6=basis(6); B4=basis(4); T=target_matrix(B6)
    assert len(B6)==13 and len(B4)==6
    interior=(F(1,4),F(1,4),F(1,4),F(1,4),F(0))
    assert all(abs(x)<1 for x in interior)
    assert all(dot(r,interior)<r[-1] for r in CUTS)
    vv=vertices(); reps=[v for v in vv if v[1]<=v[2]]
    assert len(vv)==131 and len(reps)==68
    data=Path(__file__).with_name("s3_agent35_supports.txt").read_text().splitlines()
    assert len(data)==len(reps)
    count=0
    for v,line in zip(reps,data):
        left,right=line.split(":")
        assert tuple(F(x) for x in left.split())==v
        points=[decode(p) for p in right.split()]
        A=[[eval_orbit(orb,p) for p in points] for orb in B6]
        b=[dot(r,(1,*v)) for r in T]
        w=solve_columns(A,b)
        assert all(x>0 for x in w)
        assert all(dot(r,w)==y for r,y in zip(A,b))
        count+=len(w)
    assert count==837
    print(f"PASS {len(vv)} exact vertices; {len(reps)} representatives; "
          f"{count} positive atoms; {len(reps)*len(B6)} identities")

if __name__=="__main__":
    verify()
