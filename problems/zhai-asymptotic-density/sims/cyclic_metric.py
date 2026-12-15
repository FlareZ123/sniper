#!/usr/bin/env python3
"""Exact weighted cyclic metrics and 3-generator cost optimization.

No numerical tolerances or external dependencies. See cyclic-metric-agent99.md.
"""
from fractions import Fraction as F
from heapq import heappush, heappop
from math import gcd
from functools import reduce
from itertools import combinations
import argparse
import random


def dot(a, b):
    return sum(x*y for x,y in zip(a,b))


def dijkstra(m, residues, weights):
    """Returns costs and lexicographically least count vectors at positive weights."""
    d=len(residues)
    z=(0,)*d
    labels=[None]*m
    labels[0]=(0,z)
    q=[(0,z,0)]
    while q:
        w,k,g=heappop(q)
        if labels[g] != (w,k): continue
        for i,r in enumerate(residues):
            v=(g+r)%m
            l=list(k);l[i]+=1;l=tuple(l)
            nxt=(w+weights[i],l)
            if labels[v] is None or nxt<labels[v]:
                labels[v]=nxt
                heappush(q,(*nxt,v))
    assert all(v is not None for v in labels)
    return [v[0] for v in labels], [v[1] for v in labels]


def deficit(w):
    return 1-F(sum(w),len(w)*max(w))


def primitive(v):
    g=reduce(gcd,v,0)
    return tuple(x//g for x in v) if g else tuple(v)


def inequalities(m, r, k, gmax):
    """w_v <= w_{v-r_i}+x_i and w_v <= w_gmax."""
    d=len(r)
    out=set()
    for v in range(m):
        for i,s in enumerate(r):
            a=tuple(k[v][j]-k[(v-s)%m][j]-(i==j) for j in range(d))
            if any(a): out.add(primitive(a))
        a=tuple(k[v][j]-k[gmax][j] for j in range(d))
        if any(a): out.add(primitive(a))
    return sorted(out)


def area2(poly):
    return sum(p[0]*q[1]-p[1]*q[0] for p,q in zip(poly,poly[1:]+poly[:1]))


def clip(poly,a):
    """Closed half-plane dot(a,x)<=0, where x1+x2+x3=1."""
    if not poly: return []
    out=[]
    p=poly[-1];u=dot(a,p)
    for q in poly:
        v=dot(a,q)
        if (u>0 and v<0) or (u<0 and v>0):
            t=u/(u-v)
            out.append(tuple(x+t*(y-x) for x,y in zip(p,q)))
        if v<=0: out.append(q)
        p,u=q,v
    clean=[]
    for p in out:
        if not clean or clean[-1]!=p: clean.append(p)
    if len(clean)>1 and clean[0]==clean[-1]:clean.pop()
    return clean if len(clean)>=3 and area2(clean)>0 else []


def split(poly,a):
    signs=[dot(a,p) for p in poly]
    if max(signs)<=0:return poly,[]
    if min(signs)>=0:return [],poly
    return clip(poly,a),clip(poly,tuple(-v for v in a))


def optimize3(m,residues):
    """Exact infimum over positive weights for a generating triple in Z/m.

    Also returns a witness on the closed simplex, possibly with zero weights.
    Interior cells are removed by rational polygon clipping. A symbolic
    positive lex perturbation at the centroid ensures nonempty interior.
    """
    r=tuple(residues)
    assert len(set(r))==3 and min(r)>0 and max(r)<m and gcd(m,*r)==1
    todo=[[(F(0),F(0),F(1)),(F(1),F(0),F(0)),(F(0),F(1),F(0))]]
    best=F(1); witness=None; cells=0; vertices=0
    while todo:
        poly=todo.pop()
        center=tuple(sum(v[i] for v in poly)/len(poly) for i in range(3))
        assert min(center)>0
        w,k=dijkstra(m,r,center)
        gmax=max(range(m),key=lambda g:(w[g],k[g]))
        constraints=inequalities(m,r,k,gmax)
        for a in constraints:
            poly,outside=split(poly,a)
            if outside: todo.append(outside)
            if not poly: raise AssertionError(('lex perturbation cell vanished',m,r,center,a))
        cells+=1
        total=tuple(sum(v[i] for v in k) for i in range(3))
        for v in poly:
            D=dot(k[gmax],v)
            if D==0: continue
            val=1-dot(total,v)/(m*D)
            vertices+=1
            if val<best:
                best=val;witness=v
    assert witness is not None
    # Validate selected witness independently by zero-weight-safe relaxation.
    w=bellman(m,r,witness)
    assert deficit(w)==best
    return best,witness,cells,vertices


def bellman(m,r,x):
    """Independent exact relaxation over all paths of length <= m-1."""
    w=[None]*m;w[0]=0
    for _ in range(m-1):
        a=w.copy()
        for g in range(m):
            if w[g] is None:continue
            for s,z in zip(r,x):
                h=(g+s)%m;val=w[g]+z
                if a[h] is None or val<a[h]:a[h]=val
        if a==w:break
        w=a
    assert all(v is not None for v in w)
    return w


def project(m,r,x):
    w,_=dijkstra(m,r,x)
    return tuple(w[s] for s in r)


def test():
    rng=random.Random(2026121599)
    metric_cases=0
    for m in range(3,26):
        for d in range(1,min(4,m-1)+1):
            for _ in range(20):
                r=tuple(rng.sample(range(1,m),d))
                if gcd(m,*r)!=1:continue
                x=tuple(F(rng.randint(1,20),rng.randint(1,10)) for _ in r)
                w,k=dijkstra(m,r,x)
                assert w==bellman(m,r,x)
                assert F(1,d+1)<=deficit(w)<=F(1,2)
                y=project(m,r,x)
                assert dijkstra(m,r,y)[0]==w
                # Adding a redundant generator at its true distance preserves all distances.
                if d<m-1:
                    s=next(i for i in range(1,m) if i not in r)
                    assert dijkstra(m,r+(s,),x+(w[s],))[0]==w
                # Strict minimal-generator cone obtained by mixing with equal weights.
                z=tuple(v+F(1,7) for v in y)
                for i,s in enumerate(r):
                    rr=r[:i]+r[i+1:]
                    xx=z[:i]+z[i+1:]
                    if rr and gcd(m,*rr)==1:
                        assert bellman(m,rr,xx)[s]>z[i]
                    elif rr:
                        h=gcd(m,*rr)
                        if s%h==0:assert bellman(m//h,tuple(v//h for v in rr),xx)[s//h]>z[i]
                metric_cases+=1
    print('metric identity cases',metric_cases)
    opt_cases=0;cells=0;verts=0
    for m in range(4,10):
        for r in combinations(range(1,m),3):
            if gcd(m,*r)!=1:continue
            b,v,c,k=optimize3(m,r)
            assert F(1,4)<=b<=F(1,2)
            for x in ((1,1,1),(1,2,3),(3,2,1),(2,7,5)):
                assert deficit(dijkstra(m,r,x)[0])>=b
            opt_cases+=1;cells+=c;verts+=k
    print('exact optimization cases',opt_cases,'regions',cells,'vertices',verts)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--test',action='store_true')
    ap.add_argument('m',nargs='?',type=int)
    ap.add_argument('r',nargs='*',type=int)
    a=ap.parse_args()
    if a.test:test()
    elif a.m:
        b,v,c,k=optimize3(a.m,a.r)
        print('m',a.m,'r',a.r,'deficit',b,float(b),'witness',v,'regions',c,'vertices',k)
    else:ap.print_help()

if __name__=='__main__':main()
