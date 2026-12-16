#!/usr/bin/env python3
"""Exact palette quotient catalogue at t=5 and independent induced-cycle words.

No external packages.  k=3 is an independent cross-check against Agent9;
k=5 gives the enlarged catalogue.  --emit prints the nonscalar palettes.
"""
from itertools import combinations, combinations_with_replacement, permutations
from math import gcd, factorial
import argparse

P=((0,0,0,0),(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1))
D=list(combinations(range(4),2)); PERM=list(permutations(range(5)))

def prim(v):
    g=gcd(*v)
    if not g:return None
    if next(x for x in v if x)<0:g=-g
    return tuple(x//g for x in v)

def wedge(a,b):
    return tuple(a[i]*b[j]-a[j]*b[i] for i,j in D)

def residuals(k):
    sums=sorted({tuple(map(sum,zip(*q))) for q in combinations_with_replacement(P,k)})
    return sorted({r for a,b in combinations(sums,2)
                   if (r:=prim(tuple(x-y for x,y in zip(a,b))))})

def proj2(a,b):
    i,j=next((i,j) for i,j in D if a[i]*b[j]-a[j]*b[i])
    d=a[i]*b[j]-a[j]*b[i]
    def proj(x):
        return tuple(d*x[k]-(a[k]*b[j]-a[j]*b[k])*x[i]
                     -(a[i]*b[k]-a[k]*b[i])*x[j]
                     for k in range(4) if k not in (i,j))
    return tuple(map(proj,P))

def proj3(r):
    i=next(i for i,v in enumerate(r) if v)
    return tuple(tuple(r[i]*p[j]-r[j]*p[i] for j in range(4) if j!=i) for p in P)

def catalogue(k):
    R=residuals(k)
    rank3={};planes={}
    for r in R:
        w=(-sum(r),*r); typ=min(tuple(sorted(w)),tuple(sorted(-x for x in w)))
        if sum(x!=0 for x in typ)>2:rank3.setdefault(typ,proj3(r))
    for a,b in combinations(R,2):
        w=prim(wedge(a,b))
        if w:planes.setdefault(w,(a,b))
    # Permuting the original five points acts exactly on their affine
    # relation subspaces. Pluecker coordinates identify each plane.
    todo=set(planes);rank2=[];counts={};ninvalid=0
    while todo:
        w=next(iter(todo))
        a,b=planes[w];A=(-sum(a),*a);B=(-sum(b),*b)
        orbit={prim(wedge(tuple(A[i] for i in p[1:]),
                          tuple(B[i] for i in p[1:]))) for p in PERM}
        assert orbit<=todo;todo-=orbit
        Q=proj2(a,b)
        if len(set(Q))!=5:ninvalid+=len(orbit);continue
        rank2.append(Q);counts[len(orbit)]=counts.get(len(orbit),0)+1
    # Every rank-three relation subspace is obtained by adding a residual
    # to a rank-two relation subspace.  Representatives suffice by S_5.
    scalar=set()
    for Q in rank2:
        assert Q[0]==(0,0)
        for r in R:
            a=sum(t*q[0] for t,q in zip(r,Q[1:]))
            b=sum(t*q[1] for t,q in zip(r,Q[1:]))
            if a==b==0:continue
            vals=sorted(a*y-b*x for x,y in Q)
            if len(set(vals))!=5:continue
            vals=[x-vals[0] for x in vals];g=gcd(*vals)
            vals=tuple(x//g for x in vals)
            scalar.add(min(vals,tuple(vals[-1]-x for x in reversed(vals))))
    result=(len(R),len(planes),len(planes)-ninvalid,len(rank3),len(rank2),
            counts,len(scalar),max(q[-1] for q in scalar))
    expected={3:(215,10550,9975,6,102,{120:65,60:36,15:1},860,27),
              5:(1290,389270,386895,25,3436,{120:3013,60:422,15:1},207012,125)}
    if k in expected:assert result==expected[k],result
    print("k",k,"residuals/planes/valid/rank3/rank2/orbits/scalar/maxspan",result)
    return [P]+[rank3[t] for t in sorted(rank3)]+rank2

def independent_words(L):
    P5=[tuple(int(i==j) for i in range(5)) for j in range(5)]
    zero=(0,)*5;out=[]
    def rec(w,x,m):
        d=len(w)
        if d==L:
            if x[-1]==zero:out.append(w)
            return
        for i in range(min(m+1,4)+1):
            if (w and i==w[-1]) or (d==L-1 and i==w[0]):continue
            y=tuple(z+(-1)**d*q for z,q in zip(x[-1],P5[i]));j=d+1
            if j<L:
                if any(y==x[h] for h in range(j%2,j,2)):continue
                bad=False
                for h in range(1-j%2,j-1,2):
                    if j-h==L-1:continue
                    z=tuple((-1 if j%2==0 else 1)*(a-b) for a,b in zip(y,x[h]))
                    if z in P5:bad=True;break
                if bad:continue
            rec(w+(i,),x+[y],max(m,i))
    rec((),[zero],-1)
    return out

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--k",type=int,choices=[3,5],default=5)
    p.add_argument("--emit",action="store_true")
    args=p.parse_args()
    Q=catalogue(args.k)
    for L,n in [(6,1),(8,2),(10,13),(12,121)]:
        words=independent_words(L);assert len(words)==n
        labeled=sum(factorial(5)//factorial(5-len(set(w))) for w in words)
        assert labeled=={6:60,8:240,10:1560,12:14280}[L]
        print("independent cycle",L,"canonical/labeled",n,labeled)
        if L==10:print("decagon words",["".join(map(str,w)) for w in words])
    if args.emit:
        for i,q in enumerate(Q):print(i,len(q[0]),*(v for p in q for v in p))
