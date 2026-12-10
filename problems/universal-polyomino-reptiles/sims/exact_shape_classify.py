#!/usr/bin/env python3
"""Exact rational rep-4 exclusion for compressed orthogonal polygon types.
Dimension-independent polytope clipping by exact active-constraint rank.
Convex exterior corner anchoring, followed by first-gap anchoring.
"""
from dataclasses import dataclass
from functools import lru_cache
from itertools import combinations, permutations, product
from math import gcd
from collections import Counter
from shape_types import compressed_types, rect_decompose, corners
import time

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def mul(k,a):return tuple(k*x for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def prim(a):
    g=gcd(*a);return tuple(x//g for x in a) if g else a
def normal(a):
    a=prim(a);return neg(a) if next((x for x in a if x),0)<0 else a

def intersect(v,w,fv,fw):return prim(add(mul(-fw,v),mul(fv,w)))

@lru_cache(maxsize=300000)
def rank(rows):
    """Integer fraction-free row elimination, exact rank over Q or R."""
    basis=[]
    for r in rows:
        for p,b in basis:
            if r[p]:r=prim(sub(mul(b[p],r),mul(r[p],b)))
        p=next((i for i,x in enumerate(r) if x),None)
        if p is not None:basis.append((p,normal(r)))
    return len(basis)

@dataclass(frozen=True)
class Domain:
    vs: tuple
    normals: tuple # zero hyperplanes of defining inequalities/equalities
    strict: tuple  # actual strict forms, positive on domain

@lru_cache(maxsize=300000)
def active(dom):
    return tuple(frozenset(f for f in dom.normals if dot(f,v)==0) for v in dom.vs)

@lru_cache(maxsize=500000)
def clip(dom,f,mode):
    """Exact normalized polytope intersection, mode G >=0, P >0, E =0."""
    if dom is None:return None
    f=prim(f);vals=[dot(f,v) for v in dom.vs];mn,mx=min(vals),max(vals)
    if mode=='E':
        if mn>0 or mx<0:return None
        if mn==mx==0:return dom
    else:
        if mx<0 or (mx==0 and mode=='P'):return None
        if mn>0 or (mn>=0 and mode=='G'):return dom
    vs=[v for v,t in zip(dom.vs,vals) if t==0 or (mode!='E' and t>0)]
    if mn<0<mx:
        acts=active(dom);goal=len(f)-2
        for i,j in combinations(range(len(vals)),2):
            if not (vals[i]>0>vals[j] or vals[j]>0>vals[i]):continue
            common=acts[i]&acts[j]
            # Distinct projective vertices are joined by an edge iff their
            # common active normal forms have rank ambient dimension - 2.
            if len(common)<goal or rank(tuple(sorted(common)))!=goal:continue
            u,v=i,j
            if vals[u]<0:u,v=v,u
            vs.append(intersect(dom.vs[u],dom.vs[v],vals[u],vals[v]))
    if not vs:return None
    vs=tuple(sorted(set(vs)));strict=set(dom.strict)
    if mode=='P':strict.add(f)
    for g in tuple(strict):
        ts=[dot(g,v) for v in vs]
        if max(ts)<=0:return None
        assert min(ts)>=0
        if min(ts)>0:strict.remove(g)
    normals=set(dom.normals);normals.add(normal(f));normals.discard((0,)*len(f))
    normals={g for g in normals if any(dot(g,v)==0 for v in vs)}
    return Domain(vs,tuple(sorted(normals)),tuple(sorted(strict)))

def split(dom,f):
    for s,g,mode in ((-1,neg(f),'P'),(0,f,'E'),(1,f,'P')):
        d=clip(dom,g,mode)
        if d is not None:yield s,d

def disj(dom,fs):
    for f in fs:
        d=clip(dom,f,'G')
        if d is not None:yield d
        dom=clip(dom,neg(f),'P')
        if dom is None:return

def conj(dom,fs,mode='G'):
    for f in fs:
        dom=clip(dom,f,mode)
        if dom is None:break
    return dom

def disjoint(R,S):
    x,X,y,Y=R;u,U,v,V=S
    return (sub(u,X),sub(x,U),sub(v,Y),sub(y,V))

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
def trans_vertex(p,t):return tuple(add(x,y) for x,y in zip(p,t))

def insert_order(dom,groups,f):
    for i,group in enumerate(groups):
        for s,d in split(dom,sub(f,group[0])):
            if s<0:yield d,groups[:i]+((f,),)+groups[i:]
            elif s==0:yield d,groups[:i]+(group+(f,),)+groups[i+1:]
        dom=clip(dom,sub(f,group[0]),'P')
        if dom is None:return
    yield dom,groups+((f,),)

def orders(dom,forms):
    forms=tuple(sorted(set(forms)))
    def walk(i,d,g):
        if i==len(forms):yield d,g;return
        for e,h in insert_order(d,g,forms[i]):yield from walk(i+1,e,h)
    yield from walk(0,dom,())

class Shape:
    def __init__(self,S,known=None):
        self.S=S;w=max(x for x,y in S)+1;h=max(y for x,y in S)+1;d=w+h;self.d=d;z=(0,)*d;self.z=z
        unit=tuple(tuple(int(i==j) for j in range(d)) for i in range(d))
        X=[z];Y=[z]
        for u in unit[:w]:X.append(add(X[-1],u))
        for u in unit[w:]:Y.append(add(Y[-1],u))
        self.WW=mul(2,X[-1]);self.HH=mul(2,Y[-1]);self.full=Domain(unit,unit,unit)
        self.base=tuple((X[a],X[b],Y[c],Y[d]) for a,b,c,d in rect_decompose(S,w,h))
        self.target=tuple(tuple(mul(2,p) for p in r) for r in self.base)
        self.empty=tuple(tuple(mul(2,p) for p in (X[a],X[b],Y[c],Y[d])) for a,b,c,d in rect_decompose(set(product(range(w),range(h)))-set(S),w,h))
        self.V=tuple(((X[x],Y[y]),q) for x,y,q in corners(S,w,h))
        self.TV=tuple((tuple(mul(2,t) for t in p),q) for p,q in self.V)
        self.orient=tuple((tuple(rect_transform(r,o) for r in self.base),tuple((transform(p,o),signs(q,o)) for p,q in self.V)) for o in product([0,1],[-1,1],[-1,1]))
        self.stats=Counter();self.seen=set();self.known=known or (lambda dom:False)
    def placements(self,corner,quadrant):
        for rs,vs in self.orient:
            for p,q in vs:
                if q==quadrant:
                    t=tuple(sub(x,y) for x,y in zip(corner,p))
                    yield tuple(translate(r,t) for r in rs),tuple((trans_vertex(p,t),q) for p,q in vs)
    def fitting(self,dom,rs,old):
        for x,X,y,Y in rs:
            dom=conj(dom,(x,sub(self.WW,X),y,sub(self.HH,Y)))
            if dom is None:return
        conditions=[disjoint(r,s) for r in rs for s in self.empty+old]
        def walk(i,d):
            if i==len(conditions):yield d;return
            for e in disj(d,conditions[i]):yield from walk(i+1,e)
        yield from walk(0,dom)
    def first_gap(self,dom,old):
        allr=self.target+old
        for dx,gx in orders(dom,[p for r in allr for p in r[:2]]):
            X={f:i for i,g in enumerate(gx) for f in g}
            def sweep(i,d):
                if i>=len(gx)-1:yield d,None;return
                tr=[r for r in self.target if X[r[0]]<=i<X[r[1]]]
                if not tr:yield from sweep(i+1,d);return
                oldr=[r for r in old if X[r[0]]<=i<X[r[1]]]
                ar=tr+oldr
                for e,gy in orders(d,[p for r in ar for p in r[2:]]):
                    Y={f:j for j,g in enumerate(gy) for f in g}
                    gap=next((j for j in range(len(gy)-1) if any(Y[r[2]]<=j<Y[r[3]] for r in tr) and not any(Y[r[2]]<=j<Y[r[3]] for r in oldr)),None)
                    if gap is None:yield from sweep(i+1,e)
                    else:yield e,(gx[i][0],gy[gap][0])
            yield from sweep(0,dx)
    def search(self,dom,tiles,remaining):
        st=self.stats;st['calls']+=1;st['depth'+str(len(tiles))]+=1
        if self.known(dom):st['known']+=1;return
        key=(dom,tuple(sorted(tiles)),remaining)
        if key in self.seen:st['memo']+=1;return
        self.seen.add(key)
        old=sum((rs for rs,vs in tiles),())
        # If four disjoint congruent tiles fit, area equality forces coverage.
        if len(tiles)==4:
            print('COUNTEREXAMPLE',self.S,dom,'tiles',tiles,flush=True)
            raise RuntimeError('unclassified tiling')
        if remaining:
            i=remaining[0];p,q=self.TV[i];rem=remaining[1:]
            # Either an old tile already covers this corner (exact equalities)
            # or a new tile does. The latter is necessarily disjoint from old.
            for rs,vs in tiles:
                for p2,q2 in vs:
                    if q!=q2:continue
                    d=conj(dom,tuple(sub(x,y) for x,y in zip(p2,p)),'E')
                    if d is not None:self.search(d,tiles,rem)
            for rs,vs in self.placements(p,q):
                st['corner_placements']+=1
                for d in self.fitting(dom,rs,old):self.search(d,tiles+((rs,vs),),rem)
        else:
            for d,p in self.first_gap(dom,old):
                st['gaps']+=1
                if p is None:raise AssertionError('too few tiles cover target')
                for rs,vs in self.placements(p,(1,1)):
                    st['gap_placements']+=1
                    for e in self.fitting(d,rs,old):self.search(e,tiles+((rs,vs),),())
    def pair_raw(self):
        for i,j in combinations(range(len(self.V)),2):
            (pi,qi),(pj,qj)=self.TV[i],self.TV[j]
            for rs,vs in self.orient:
                for (p,q),(p2,q2) in permutations(vs,2):
                    if q!=qi or q2!=qj:continue
                    t=tuple(sub(x,y) for x,y in zip(pi,p))
                    fs=tuple(sub(add(x,z),y) for x,z,y in zip(p2,t,pj))
                    assert any(f!=self.z for f in fs)
                    d=conj(self.full,fs,'E')
                    if d is None:continue
                    rs2=tuple(translate(r,t) for r in rs);vs2=tuple((trans_vertex(p,t),q) for p,q in vs)
                    yield i,j,fs,d,(rs2,vs2)
    def run(self,start=0,end=None):
        t=time.monotonic();raw=list(self.pair_raw());self.stats['pair_cases']=len(raw)
        if end is None:end=len(raw)
        end=min(end,len(raw))
        assert 0<=start<=end
        print('RANGE',start,end,flush=True)
        print('raw pairs',len(raw),flush=True)
        for k in range(start,end):
            i,j,fs,d,tile=raw[k]
            rs,vs=tile
            for e in self.fitting(d,rs,()):
                self.stats['initial_fit']+=1
                if len(self.V)<6:
                    self.search(e,(tile,),tuple(u for u in range(len(self.V)) if u not in (i,j)))
                    continue
                # Six or more exterior convex vertices and four tiles:
                # either a tile covers at least three, or two distinct
                # tiles cover disjoint pairs. In a triple choose its first
                # two indices; in the two-pair case choose pair order.
                for u in range(j+1,len(self.V)):
                    p,q=self.TV[u]
                    for p2,q2 in vs:
                        if q!=q2:continue
                        g=conj(e,tuple(sub(x,y) for x,y in zip(p2,p)),'E')
                        if g is not None:
                            self.stats['triple_fit']+=1
                            self.search(g,(tile,),tuple(v for v in range(len(self.V)) if v not in (i,j,u)))
                for i2,j2,fs2,d2,tile2 in raw:
                    if (i2,j2)<=(i,j) or i2 in (i,j) or j2 in (i,j):continue
                    g=conj(e,fs2,'E')
                    if g is None:continue
                    for h in self.fitting(g,tile2[0],rs):
                        self.stats['double_pair_fit']+=1
                        self.search(h,(tile,tile2),tuple(v for v in range(len(self.V)) if v not in (i,j,i2,j2)))
            if k%10==0 or k==end-1:print('case',k,'stats',dict(self.stats),'sec',round(time.monotonic()-t,3),flush=True)
        print('EXCLUDED RANGE',start,end,self.S,dict(self.stats),'sec',round(time.monotonic()-t,3),flush=True)

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser();ap.add_argument('reflex',type=int);ap.add_argument('shape',type=int,nargs='+');ap.add_argument('--start',type=int,default=0);ap.add_argument('--end',type=int);args=ap.parse_args()
    ss=compressed_types(args.reflex)
    for i in args.shape:
        print('SHAPE',i,ss[i],flush=True);Shape(ss[i]).run(args.start,args.end)
