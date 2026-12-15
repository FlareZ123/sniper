#!/usr/bin/env python3
"""Exact arithmetic for the abstract one-corner obstruction."""
from fractions import Fraction
A=(57,49,38,27,16,3)
B=(57,49,33,27,16,5)
rows=(6,4,3,2,1,1)
L={(i,j):min(A[i],B[j],14 if i and j else 60)
   for i,n in enumerate(rows) for j in range(n)}
assert len(L)==17
assert max(11*(i+j)+l for (i,j),l in L.items())==60
V=sum(L.values())
M2=sum(l*(22*(i+j)+l) for (i,j),l in L.items())
assert (V,M2)==(404,32464)
assert Fraction(M2,120*V)==Fraction(2029,3030)>Fraction(2,3)
assert sum(l*(240-66*(i+j)-3*l) for (i,j),l in L.items())==-432
for q,r,s,expected in [(2,1,0,(269,135)),(2,0,1,(267,137)),(2,1,1,(216,188)),(4,1,0,(203,94,66,41)),(4,0,1,(206,96,61,41)),(4,1,1,(131,106,85,82)),(4,1,2,(136,80,133,55)),(4,2,1,(141,82,126,55)),(4,1,3,(117,93,99,95))]:
    mass=tuple(sum(l for (i,j),l in L.items() if (r*i+s*j)%q==k) for k in range(q))
    assert mass==expected
    assert len(set(mass))>1
distinct=origin=passes=0
for u in range(404):
    v=(390-u)%404
    starts=sorted(((i*u+j*v)%404,i,j) for i,j in L)
    if len({t for t,i,j in starts})!=17:
        continue
    distinct+=1
    gaps=[(starts[(k+1)%17][0]-t)%404 for k,(t,i,j) in enumerate(starts)]
    if gaps[0]!=57:
        continue
    origin+=1
    if all(L[i,j]==g for (_,i,j),g in zip(starts,gaps)):
        passes+=1
assert (distinct,origin,passes)==(368,2,0)
print("abstract obstruction exact; no circle realization")

# Independent finite-state construction of actual minimum-representative
# downsets on integer grids. Exact continuous rounding adds 1/2 to mean
# and 1 to supremum; lexicographic ties are additive.
from heapq import heappush,heappop
from math import gcd
from random import Random

def actual(P,q,r,s,u,v,x,y):
    # distances store (cost, i, j, t); lex ordering is translation invariant
    best={(0,0):(0,0,0,0)}
    heap=[((0,0,0,0),0,0)]
    moves=((0,1,(1,0,0,1)),(r,u,(x,1,0,0)),(s,v,(y,0,1,0)))
    while heap:
        val,Q,p=heappop(heap)
        if best[Q,p]!=val:
            continue
        for dQ,dp,dval in moves:
            key=((Q+dQ)%q,(p+dp)%P)
            nv=tuple(a+b for a,b in zip(val,dval))
            if key not in best or nv<best[key]:
                best[key]=nv
                heappush(heap,(nv,*key))
    assert len(best)==q*P
    ts={}
    for cost,i,j,t in best.values():
        ts.setdefault((i,j),[]).append(t)
    L={p:len(t) for p,t in ts.items()}
    for p,t in ts.items():
        assert sorted(t)==list(range(L[p]))
        i,j=p
        if i:assert L[i-1,j]>=L[p]
        if j:assert L[i,j-1]>=L[p]
    groups=[[] for _ in range(q)]
    for i,j in L:
        groups[(r*i+s*j)%q].append(((u*i+v*j)%P,(i,j)))
    sigma={}
    for group in groups:
        group.sort()
        assert len({p for p,_ in group})==len(group)
        assert sum(L[p] for _,p in group)==P
        for k,(phase,p) in enumerate(group):
            phase2,p2=group[(k+1)%len(group)]
            assert L[p]==((phase2-phase)%P or P)
            sigma[p]=p2
    pred=next(p for p in L if sigma[p]==(0,0))
    corner=pred if min(pred)>0 else None
    T={}
    for (i,j),l in L.items():
        h=min(L[i,0],L[0,j])
        if corner and i>=corner[0] and j>=corner[1]:
            h=min(h,L[corner])
        assert l==h
        p2=sigma[i,j]
        d=(p2[0]-i,p2[1]-j)
        z=(i-max(-d[0],0),j-max(-d[1],0))
        T.setdefault(d,set()).add(z)
    for d,region in T.items():
        for i,j in region:
            if i:assert (i-1,j) in region
            if j:assert (i,j-1) in region
    D=max(c for c,*_ in best.values())+1
    M2=2*sum(c for c,*_ in best.values())+q*P
    assert M2==sum(l*(2*(x*i+y*j)+l) for (i,j),l in L.items())
    # Test the sufficient single-axis plateau hypothesis in both orientations.
    for trans in (False,True):
        LL={(j,i) if trans else (i,j):l for (i,j),l in L.items()}
        yy=x if trans else y
        if all(l==LL[i,0] and (j==0 or l>=yy) for (i,j),l in LL.items()):
            assert 3*M2<4*D*q*P
    return len(L),corner is not None

rng=Random(8206026)
n=corners=0
for P in range(2,7):
    for q in range(1,5):
        for r in range(q):
            for s in range(q):
                if gcd(q,gcd(r,s))!=1:continue
                for u in range(P):
                    for v in range(P):
                        for x,y in ((1,1),(1,3),(3,1)):
                            size,c=actual(P,q,r,s,u,v,x,y)
                            n+=1;corners+=c
for _ in range(1200):
    P=rng.randint(2,36);q=rng.randint(1,12)
    r,s=rng.randrange(q),rng.randrange(q)
    if gcd(q,gcd(r,s))!=1:continue
    size,c=actual(P,q,r,s,rng.randrange(P),rng.randrange(P),
                  rng.randint(1,12),rng.randint(1,12))
    n+=1;corners+=c
print(f"{n} exact actual circle models; {corners} mixed identity predecessors; successor geometry and plateau checks passed")
