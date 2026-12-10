#!/usr/bin/env python3
"""Exact rational cone search for L-shaped rep-4 tilings.
No external solver. Domains are normalized convex polygons of dimension <= 2.
The five exterior convex corners force a tile anchored at two of them.
Every later tile is anchored at the lexicographically first uncovered corner.
"""
from dataclasses import dataclass
from functools import lru_cache
from itertools import combinations, permutations, product
from fractions import Fraction
from math import gcd
from collections import Counter
import time
Z=(0,0,0,0)
A,B,C,D=tuple(tuple(int(i==j) for j in range(4)) for i in range(4))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def mul(k,a):return tuple(k*x for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def prim(a):
    g=gcd(*a)
    return tuple(x//g for x in a) if g else a
W=add(A,B);H=add(C,D)

def intersect(v,w,fv,fw):
    # fv>0>fw. Normalization by sum is implicit in projective coordinates.
    return prim(add(mul(-fw,v),mul(fv,w)))

@lru_cache(maxsize=200000)
def hull(vs):
    """Vertices of convex hull of normalized points, dimension <=2."""
    vs=tuple(sorted(set(vs)))
    if len(vs)<=2:return vs
    ps=[tuple(Fraction(x,sum(v)) for x in v) for v in vs]
    # Find an injective 2-coordinate projection, or a varying 1-coordinate.
    for i,j in combinations(range(4),2):
        pts=[(p[i],p[j],v) for p,v in zip(ps,vs)]
        p=pts[0];q=next((x for x in pts if x[:2]!=p[:2]),None)
        if q is None:continue
        def cross(p,q,r):return (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])
        if not any(cross(p,q,r)!=0 for r in pts):continue
        pts.sort(); low=[];high=[]
        for p in pts:
            while len(low)>=2 and cross(low[-2],low[-1],p)<=0:low.pop()
            low.append(p)
        for p in reversed(pts):
            while len(high)>=2 and cross(high[-2],high[-1],p)<=0:high.pop()
            high.append(p)
        return tuple(sorted(p[2] for p in low[:-1]+high[:-1]))
    for i in range(4):
        if len({p[i] for p in ps})>1:
            return tuple(sorted((vs[min(range(len(vs)),key=lambda j:ps[j][i])],vs[max(range(len(vs)),key=lambda j:ps[j][i])])))
    return vs[:1]

@dataclass(frozen=True)
class Domain:
    vs: tuple
    strict: tuple

@lru_cache(maxsize=500000)
def clip(dom,f,mode):
    """Intersect with f>=0 (G), f>0 (P), f=0 (E)."""
    if dom is None:return None
    f=prim(f); vals=[dot(f,v) for v in dom.vs]
    mn,mx=min(vals),max(vals)
    if mode=='E':
        if mn>0 or mx<0:return None
        if mn==mx==0:return dom
    else:
        if mx<0 or (mx==0 and mode=='P'):return None
        if mn>0 or (mn>=0 and mode=='G'):return dom
    vs=[v for v,t in zip(dom.vs,vals) if t==0 or (mode!='E' and t>0)]
    for i,j in combinations(range(len(vals)),2):
        if vals[i]>0>vals[j]:vs.append(intersect(dom.vs[i],dom.vs[j],vals[i],vals[j]))
        elif vals[j]>0>vals[i]:vs.append(intersect(dom.vs[j],dom.vs[i],vals[j],vals[i]))
    if not vs:return None
    vs=hull(tuple(sorted(set(vs))))
    strict=set(dom.strict)
    if mode=='P':strict.add(f)
    for g in tuple(strict):
        ts=[dot(g,v) for v in vs]
        if max(ts)<=0:return None
        assert min(ts)>=0
        if min(ts)>0:strict.remove(g)
    return Domain(vs,tuple(sorted(strict)))

def split(dom,f):
    for s,g,mode in ((-1,neg(f),'P'),(0,f,'E'),(1,f,'P')):
        d=clip(dom,g,mode)
        if d is not None:yield s,d

def disj(dom,fs):
    # Partition by the first nonnegative f, all previous f strictly negative.
    for f in fs:
        d=clip(dom,f,'G')
        if d is not None:yield d
        dom=clip(dom,neg(f),'P')
        if dom is None:return

def conj(dom,fs):
    for f in fs:
        dom=clip(dom,f,'G')
        if dom is None:break
    return dom

def disjoint(R,S):
    x,X,y,Y=R;u,U,v,V=S
    return (sub(u,X),sub(x,U),sub(v,Y),sub(y,V))

# Vertex coordinates and local interior-quadrant signs, all convex vertices.
V=(((Z,Z),(1,1)),((W,Z),(-1,1)),((W,C),(-1,-1)),((A,H),(-1,-1)),((Z,H),(1,-1)))
BASE=((Z,A,Z,H),(A,W,Z,C))
TARGET=tuple(tuple(mul(2,p) for p in r) for r in BASE)
NOTCH=(mul(2,A),mul(2,W),mul(2,C),mul(2,H))
WW=mul(2,W);HH=mul(2,H)

def transform(p,o):
    sw,fx,fy=o
    if sw:p=p[::-1]
    return mul(fx,p[0]),mul(fy,p[1])

def signs(q,o):
    sw,fx,fy=o
    if sw:q=q[::-1]
    return fx*q[0],fy*q[1]

def rect_transform(r,o):
    x,X,y,Y=r;sw,fx,fy=o
    if sw:x,X,y,Y=y,Y,x,X
    if fx<0:x,X=neg(X),neg(x)
    if fy<0:y,Y=neg(Y),neg(y)
    return x,X,y,Y

def translate(r,t):return tuple(add(p,t[i//2]) for i,p in enumerate(r))
ORIENT=[]
for o in product([0,1],[-1,1],[-1,1]):
    ORIENT.append((tuple(rect_transform(r,o) for r in BASE),tuple((transform(p,o),signs(q,o)) for p,q in V)))

def placements(corner,quadrant):
    for rs,vs in ORIENT:
        for p,q in vs:
            if q==quadrant:
                t=tuple(sub(x,y) for x,y in zip(corner,p))
                yield tuple(translate(r,t) for r in rs)

def fitting(dom,rs,old):
    # All rectangles within bounding box, outside notch, and mutually
    # interior-disjoint from every already placed rectangle.
    for x,X,y,Y in rs:
        dom=conj(dom,(x,sub(WW,X),y,sub(HH,Y)))
        if dom is None:return
    conditions=[disjoint(r,s) for r in rs for s in (NOTCH,)+old]
    def walk(i,d):
        if i==len(conditions):yield d;return
        for e in disj(d,conditions[i]):yield from walk(i+1,e)
    yield from walk(0,dom)

# All allowed families, equations zero. The first is a rectangular stretch of L3.
FAMILIES=((sub(A,B),sub(C,D)),
          (sub(A,B),sub(A,C),sub(D,mul(2,A))),
          (sub(A,C),sub(A,D),sub(B,mul(2,A))),
          (sub(A,B),sub(A,D),sub(C,mul(2,A))),
          (sub(B,C),sub(B,D),sub(A,mul(2,B))))
def known(dom):return any(all(dot(f,v)==0 for f in fs for v in dom.vs) for fs in FAMILIES)

def insert_order(dom,groups,f):
    for i,group in enumerate(groups):
        # Partition comparing f with current group representative.
        for s,d in split(dom,sub(f,group[0])):
            if s<0:yield d,groups[:i]+((f,),)+groups[i:]
            elif s==0:yield d,groups[:i]+(group+(f,),)+groups[i+1:]
        # Continue only where f>group[0].
        dom=clip(dom,sub(f,group[0]),'P')
        if dom is None:return
    yield dom,groups+((f,),)

def orders(dom,forms):
    forms=tuple(sorted(set(forms)))
    def walk(i,d,g):
        if i==len(forms):yield d,g;return
        for e,h in insert_order(d,g,forms[i]):yield from walk(i+1,e,h)
    yield from walk(0,dom,())

def first_gap(dom,old):
    """Partition parameter domain and find the lower-left point of the
    lexicographically first unfilled open grid cell."""
    allr=TARGET+old
    for dx,gx in orders(dom,[p for r in allr for p in r[:2]]):
        X={f:i for i,g in enumerate(gx) for f in g}
        # For every x slab, active rectangles; find first gap in y.
        def sweep(i,d):
            if i>=len(gx)-1:
                yield d,None;return
            tr=[r for r in TARGET if X[r[0]]<=i<X[r[1]]]
            if not tr:yield from sweep(i+1,d);return
            oldr=[r for r in old if X[r[0]]<=i<X[r[1]]]
            ar=tr+oldr
            for e,gy in orders(d,[p for r in ar for p in r[2:]]):
                Y={f:j for j,g in enumerate(gy) for f in g}
                gap=next((j for j in range(len(gy)-1) if any(Y[r[2]]<=j<Y[r[3]] for r in tr) and not any(Y[r[2]]<=j<Y[r[3]] for r in oldr)),None)
                if gap is None:yield from sweep(i+1,e)
                else:yield e,(gx[i][0],gy[gap][0])
        yield from sweep(0,dx)

stats=Counter();seen=set()
def search(dom,old,depth):
    stats['calls']+=1;stats['depth'+str(depth)]+=1
    if known(dom):stats['known']+=1;return
    key=(dom,tuple(sorted(old)))
    if key in seen:stats['memo']+=1;return
    seen.add(key)
    if depth==4:
        # Area equality implies a full tiling, even without explicit gap test.
        print('COUNTEREXAMPLE DOMAIN',dom,'RECTANGLES',old,flush=True)
        raise RuntimeError('unclassified tiling')
    for d,p in first_gap(dom,old):
        stats['gaps']+=1
        if known(d):stats['known']+=1;continue
        if p is None:raise AssertionError('too few tiles cover target')
        for rs in placements(p,(1,1)):
            stats['placements']+=1
            for e in fitting(d,rs,old):search(e,old+rs,depth+1)

def initial_cases():
    # The full simplex is 3D; intersect with a nonzero equation before hull.
    full=Domain((A,B,C,D),(A,B,C,D))
    for i,j in combinations(range(5),2):
        (pi,qi),(pj,qj)=V[i],V[j]
        pi=tuple(mul(2,x) for x in pi);pj=tuple(mul(2,x) for x in pj)
        for rs,vs in ORIENT:
            for (p,q),(p2,q2) in permutations(vs,2):
                if q!=qi or q2!=qj:continue
                t=tuple(sub(x,y) for x,y in zip(pi,p))
                fs=tuple(sub(add(x,z),y) for x,z,y in zip(p2,t,pj))
                assert any(f!=Z for f in fs), 'pair imposes no equation'
                d=full
                for f in fs:
                    if f!=Z:d=clip(d,f,'E')
                    if d is None:break
                if d is None:continue
                stats['pair_cases']+=1
                rs2=tuple(translate(r,t) for r in rs)
                for e in fitting(d,rs2,()):yield i,j,e,rs2

def main():
    t=time.monotonic();cases=list(initial_cases());print('initial feasible',len(cases),dict(stats),flush=True)
    for i,(u,v,d,rs) in enumerate(cases):
        search(d,rs,1)
        print('case',i,u,v,'stats',dict(stats),'sec',round(time.monotonic()-t,3),flush=True)
    print('CLASSIFIED',dict(stats),'sec',round(time.monotonic()-t,3),flush=True)
if __name__=='__main__':main()
