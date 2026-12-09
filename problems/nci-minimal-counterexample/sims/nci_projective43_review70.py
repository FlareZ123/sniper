#!/usr/bin/env python3
"""Independent exact review of Agent43's two-child projective witnesses.
Use raw vector iteration, direct projective covector incidence, and exact
threshold inequalities (no import from the original checker).
"""
from itertools import combinations
from collections import Counter
from math import isqrt

# Canonical projective coordinate: LAST nonzero coordinate is 1.
# Directly compare with the full standard projective coordinate catalog.
def norm(a,p):
    z=next(t for t in reversed(a) if t)
    q=pow(z,-1,p)
    return tuple(t*q%p for t in a)
def verify_geometry(p,c,a,expected):
    assert p>1 and all(p%d for d in range(2,isqrt(p)+1))
    V={(x,y,1) for x in range(p) for y in range(p)}|{(x,1,0) for x in range(p)}|{(1,0,0)}
    n=len(V);x=(1,0,0); cov=(0,0,1)
    orbit=[];lines=[]
    # g(u,w,z)=(cz,u,w+az), hence g^{-1}(U,W,Z)=(W,Z-aU/c,U/c).
    # Covectors transport by g^{-1}; do not assume a difference set.
    for _ in range(n):
        orbit.append(norm(x,p));lines.append(norm(cov,p))
        u,w,z=x;x=(c*z%p,u,(w+a*z)%p)
        A,B,C=cov;cov=((C-a*B)*pow(c,-1,p)%p,A,B)
    assert set(orbit)==V and len(set(lines))==n and set(lines)==V
    assert norm(x,p)==orbit[0] and norm(cov,p)==lines[0]
    D=[i for i,(_,_,z) in enumerate(orbit) if z==0]
    assert len(D)==p+1 and D[:12]==expected
    deg=Counter()
    for i,normal in enumerate(lines):
        for j in D[:12]:
            v=orbit[(i+j)%n]
            assert sum(x*y for x,y in zip(normal,v))%p==0
            deg[v]+=1
    assert deg=={v:12 for v in V}
    # All lines have p+1 points and each point pair determines its unique
    # projective line by elementary vector-space dimension, not difference set.
    triples=[(0,1,2),(3,4,5),(6,7,8),(9,10,11),(0,3,6),(1,4,9),(2,7,10)][:66-p]
    H=set(map(frozenset,combinations(range(12),2)))
    for triple in triples:
        for e in combinations(triple,2):H.remove(frozenset(e))
        H.add(frozenset(triple))
    assert all(len(e&f)<=1 for e,f in combinations(H,2))
    assert sum(len(e)-1 for e in H)==p
    order=n*(len(H)+2)+2
    print('geometry',p,'points',n,'distinct line covectors',len(lines),'marked degrees',set(deg.values()),'order',order)
    return order
assert verify_geometry(59,1,1,[0,1,231,258,383,387,451,475,498,680,771,814])==191216
assert verify_geometry(61,2,3,[0,1,53,85,147,151,190,230,244,271,289,318])==219416

# Express lower-polynomial certificates in monomials 1,x,y,x^2,y^2,xy.
# Cost coefficients already include z: (cost_x,cost_y,cost_11,...).
rows=[(36,42,18,-22,19,26,-3,-4,2),
      (96,96,48,-43,51,51,-8,-8,5),
      (12,6,6,-8,9,11,-1,-3,-2),
      (24,18,12,-16,18,19,-2,-3,-4),
      (30,18,12,-16,19,13,-3,-3,2)]
rows=set(rows)|{(cy,cx,z,A,C,B,F,E,D) for cx,cy,z,A,B,C,E,F,D in rows}
assert len(rows)==9
for cx,cy,z,A,B,C,E,F,D in rows:
    for x in range(63):
        for y in range(63-x):
            value=A+B*x+C*y+E*x*x+F*y*y+D*x*y
            cost=(cx if x>=2 else 0)+(cy if y>=2 else 0)+(z if x==y==1 else 0)
            assert value<=cost
# For d<=5, R<=12*t+5; rule out that bound by a positive integer slack.
def single_slack(p,t,d=5):
    n=p*p+p+1;r=p+1
    return max(2*h*(r*t-n)-t*(t-1)-h*(h-1)*(12*t+d) for h in range(2,r+1))
def pair_slack(p,s,t,d=5):
    n=p*p+p+1;r=p+1
    return max(A*n+B*r*s+C*r*t+E*s*(s+r-1)+F*t*(t+r-1)+D*s*t
               -12*(cx*s+cy*t)-(cx+cy)*d for cx,cy,z,A,B,C,E,F,D in rows)
assert single_slack(59,167)>0
assert single_slack(59,167,6)<=0
hist=Counter();witness=[]
for s in range(1,180):
    for t in range(s,180):
        if s+t<180:continue
        slacks=(single_slack(61,s),single_slack(61,t),single_slack(61,s+t),pair_slack(61,s,t))
        k=max(range(4),key=slacks.__getitem__)
        assert slacks[k]>0,(s,t,slacks)
        hist[k]+=1
        if max(single_slack(61,s,6),single_slack(61,t,6),single_slack(61,s+t,6),pair_slack(61,s,t,6))<=0:witness.append((s,t))
assert sum(hist.values())==8100 and witness
print('PASS: 9 integer cost inequalities on all 2016 local pairs; p59 d<=5 impossible; p61',sum(hist.values()),'splits certified, first threshold-tight split',witness[0],'; maximizing slack categories',dict(hist))
