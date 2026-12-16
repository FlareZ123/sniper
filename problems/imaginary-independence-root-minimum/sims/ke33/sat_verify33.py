#!/usr/bin/env python3
"""Solver-free integer certificates for saturated KE golden-root exclusion.
Directions were discovered by LP, but this checker uses no numerical solver.
Each group bounds the contributions of heavy-vertex cliques; all unit graphs
are bounded by complete multipartite graphs via signed Zykov symmetrization.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
from pathlib import Path
import json
import sys

I=(1,0,0,0);Y=(1,1,0,0);ZERO=(0,0,0,0)


def mul(A,B):
    c=[0]*7
    for i,a in enumerate(A):
        for j,b in enumerate(B):c[i+j]+=a*b
    for j in range(6,3,-1):
        c[j-4]-=c[j];c[j-2]-=3*c[j]
    return tuple(c[:4])


@lru_cache(None)
def yp(k):
    assert k>=0
    return I if not k else mul(yp(k-1),Y)


@lru_cache(None)
def partitions(n,start=1):
    if n==0:return ((),)
    return tuple((a,)+p for a in range(start,n+1) for p in partitions(n-a,a))


def C(n,k):return comb(n,k) if 0<=k<=n else 0


@lru_cache(None)
def unit_values(u,v,q,edges=False):
    out=set()
    for pp in partitions(v):
        if len(pp)>q:continue
        z=yp(u-len(pp))
        for s in pp:z=mul(z,(1,1+s,0,0))
        if edges:z=z+(sum(s*t for i,s in enumerate(pp) for t in pp[i+1:]),)
        out.add(z)
    return tuple(out)


@lru_cache(None)
def all_unit_values(u,q):
    return tuple(set(z for v in range(u+1) for z in unit_values(u,v,q)))


def groups(m,ws,q=None):
    u=ws.count(1);heavy=ws[u:]
    counts=sorted(Counter(heavy).items());out=[]
    for ts in product(*(range(c+1) for w,c in counts)):
        W=sum(w*t for (w,c),t in zip(counts,ts));K=sum(ts)
        fac=yp(m-W-u);mult=1
        for (w,c),t in zip(counts,ts):
            mult*=comb(c,t);a=list(yp(w));a[0]-=1
            for _ in range(t):fac=mul(fac,a)
        if q is None:
            vals=unit_values(u,u,u) if K==0 else all_unit_values(u,u)
            V=tuple(set(mul(fac,p) for p in vals))
            if K>=2:V+=(ZERO,)
        elif K==0:
            V=tuple(set(mul(fac,p[:4])+(p[4]-C(q,2),)
                        for p in unit_values(u,u,q,True)))
        else:
            V=tuple(set(mul(fac,p)+(0,) for p in all_unit_values(u,q)))
            if K>=2:V+=(ZERO+(0,),)
        assert V
        out.append((mult,V))
    return out


def exact(G,w):
    return sum(c*min(sum(a*b for a,b in zip(w,p)) for p in V) for c,V in G)


def verify(path):
    D=json.loads(Path(path).read_text());m=D['m']
    assert isinstance(m,int) and m>=1
    zs=[tuple(z) for z in D['z4']]
    assert all(len(z)==4 and all(isinstance(a,int) for a in z) for z in zs)
    extra={}
    for ws,ints in D['z5']:
        ws=tuple(ws);assert ws not in extra and sum(ws)==m and tuple(sorted(ws))==ws
        assert all(w>=1 for w in ws)
        extra[ws]=ints
    pmin=None;simple=conditioned=intervals=0
    def record(a):
        nonlocal pmin
        assert a>0
        pmin=a if pmin is None else min(pmin,a)
    for ws in partitions(m):
        G=groups(m,ws)
        for z in zs:
            a=exact(G,z)
            if a>0:record(a);simple+=1;break
        else:
            assert ws in extra,ws
            conditioned+=1;u=ws.count(1);covered=set()
            for lo,hi,z in extra[ws]:
                assert len(z)==5 and all(isinstance(a,int) for a in z) and z[4]<=0
                assert (1 if u else 0)<=lo<=hi<=u
                a=exact(groups(m,ws,hi),z)+z[4]*(C(hi,2)-C(lo,2))
                record(a);intervals+=1;covered.update(range(lo,hi+1))
            assert covered==set(range(1 if u else 0,u+1)),ws
    assert simple+conditioned==len(partitions(m))
    print('PASS matching',m,'partitions',simple+conditioned,'unconditioned',simple,
          'conditioned',conditioned,'intervals',intervals,'minimum exact margin',pmin)


if __name__=='__main__':
    verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('sat_compact_26.json'))
