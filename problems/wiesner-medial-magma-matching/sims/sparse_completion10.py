#!/usr/bin/env python3
"""Sparse symmetric edge-color completion (Agent10, issue #4313).

An implementation of the probabilistic existence proof in the companion note.
The accepted layer is checked directly: distinct polynomials, residual degree,
per-vertex per-color degree. No floating statistical conclusion is assumed.
Input edges are unordered distinct integer endpoints in range(n).
"""
from collections import Counter
from math import isqrt, log
import random


def prime_at_least(x):
    p=max(2,x)
    while True:
        if all(p%d for d in range(2,isqrt(p)+1)):
            return p
        p+=1


def ceil_cuberoot(x):
    lo,hi=0,1
    while hi**3<x:hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if m**3>=x:hi=m
        else:lo=m
    return hi


def poly_values(coef,q):
    out=[]
    for x in range(q):
        y=0
        for a in reversed(coef):y=(y*x+a)%q
        out.append(y)
    return out


def max_degree(n,edges):
    deg=[0]*n
    for a,b in edges:deg[a]+=1;deg[b]+=1
    return max(deg,default=0)


def complete(n,edges,seed=10,degree=18,max_tries=10000,stop=None):
    """Return (edge->color, audited layer summaries).

    A small-graph test may pass stop=1 instead of the asymptotic sqrt(n) cutoff.
    The theorem only promises resampling success for sufficiently large n with
    default cutoff and degree=18. A failed search raises rather than fabricating.
    """
    rng=random.Random(seed)
    edges={tuple(sorted(e)) for e in edges}
    assert all(0<=a<b<n for a,b in edges)
    cutoff=isqrt(n) if stop is None else stop
    residual=edges.copy();ans={};layers=[];layer=0
    while residual:
        Delta=max_degree(n,residual)
        if Delta<=cutoff:
            for e in residual:ans[e]=(layer,-1,-1)
            layers.append(dict(layer=layer,q=0,degree=Delta,remaining=0,colors=1,overlap_bound=Delta,tries=1))
            break
        q=prime_at_least(ceil_cuberoot(Delta));cap=(2*Delta+q-1)//q+int(6*log(max(2,n)))+1
        for trial in range(1,max_tries+1):
            coefs=[tuple(rng.randrange(q) for _ in range(degree+1)) for _ in range(n)]
            if len(set(coefs))<n:continue
            values=[poly_values(c,q) for c in coefs]
            counts=[Counter() for _ in range(n)];new=set();covered={};ok=True
            for a,b in residual:
                roots=[x for x in range(q) if values[a][x]==values[b][x]]
                assert len(roots)<=degree
                if not roots:new.add((a,b));continue
                for x in roots:
                    counts[a][x]+=1;counts[b][x]+=1
                    if counts[a][x]>cap or counts[b][x]>cap:ok=False;break
                if not ok:break
                x=roots[0];covered[(a,b)]=(layer,x,values[a][x])
            if not ok or 4*max_degree(n,new)>3*Delta:continue
            assert len(covered)+len(new)==len(residual)
            ans.update(covered);residual=new
            layers.append(dict(layer=layer,q=q,degree=Delta,remaining=max_degree(n,new),colors=q*q,overlap_bound=degree*cap,tries=trial))
            layer+=1;break
        else:raise RuntimeError('No verified layer after max_tries')
    assert set(ans)==edges
    return ans,layers


def audit(n,colored,layers):
    rows=[Counter() for _ in range(n)]
    for (a,b),z in colored.items():rows[a][z]+=1;rows[b][z]+=1
    R=0
    for a in range(n):
        for b in range(a):R=max(R,sum((rows[a]&rows[b]).values()))
    bound=sum(L['overlap_bound'] for L in layers)
    assert R<=bound
    return dict(n=n,edges=len(colored),used_colors=len(set(colored.values())),palette_bound=sum(L['colors'] for L in layers),max_overlap=R,proved_overlap_bound=bound,layers=layers)

if __name__=='__main__':
    import argparse,json
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=320);p.add_argument('--p',type=float,default=.2);p.add_argument('--seed',type=int,default=10);a=p.parse_args()
    r=random.Random(a.seed);G=[(i,j) for i in range(a.n) for j in range(i+1,a.n) if r.random()<a.p]
    colored,layers=complete(a.n,G,a.seed);print(json.dumps(audit(a.n,colored,layers),indent=2))
