#!/usr/bin/env python3
"""Check tangent-order colength gaps by exact F_p matrix arithmetic.
The monic routine computes x^p in (F_p[y]/y^p)[x]/f, then
computes the rank of the ideal it generates in the jp-dimensional algebra.
"""
import numpy as np
import random
from itertools import product


def rank_mod(a, p):
    a = np.array(a, dtype=np.int64, copy=True) % p
    h = 0
    for j in range(a.shape[1]):
        rows = np.flatnonzero(a[h:, j])
        if not len(rows):
            continue
        i = h + int(rows[0]); a[[h,i]] = a[[i,h]]
        a[h] = (a[h] * pow(int(a[h,j]), -1, p)) % p
        a[h+1:] = (a[h+1:] - a[h+1:,j:j+1] * a[h:h+1]) % p
        h += 1
        if h == a.shape[0]: break
    return h


def colength_monic(f, p):
    j = f.shape[0]-1
    assert f.shape == (j+1,p) and f[j,0]==1 and not f[j,1:].any()
    def mul_x(v):
        out = np.zeros_like(v); out[1:] = v[:-1]
        for i in range(j):
            out[i] = (out[i] - np.convolve(v[-1],f[i])[:p]) % p
        return out
    v = np.zeros((j,p), dtype=np.int64); v[0,0]=1
    for _ in range(p): v=mul_x(v)
    rows=[]
    for _ in range(j):
        for k in range(p):
            if not v[:,:p-k].any(): break
            w=np.zeros_like(v); w[:,k:]=v[:,:p-k]
            rows.append(w.ravel())
        v=mul_x(v)
    return j*p-(rank_mod(rows,p) if rows else 0)


def multiply(f,g,p):
    h=np.zeros((len(f)+len(g)-1,p),dtype=np.int64)
    for a,b in product(range(len(f)),range(len(g))):
        h[a+b] = (h[a+b]+np.convolve(f[a],g[b])[:p]) % p
    return h


def cluster(m,lam,p,rng):
    # Start with monic f(X,y) of initial form X^m; then X=x-lam*y.
    from math import comb
    f=np.zeros((m+1,p),dtype=np.int64); f[m,0]=1
    for a in range(m):
        for b in range(m-a+1,min(p,m-a+5)):
            f[a,b]=rng.randrange(p)
    g=np.zeros_like(f)
    for a in range(m+1):
        for b in range(p):
            if not f[a,b]: continue
            for u in range(a+1):
                v=b+a-u
                if v<p: g[u,v]=(g[u,v]+int(f[a,b])*comb(a,u)*pow(-lam,a-u,p))%p
    return g


def partition(n,lo=1):
    if n==0: yield ()
    for k in range(lo,n+1):
        for t in partition(n-k,k): yield (k,)+t


def run():
    rng=random.Random(89)
    checks=0
    for j,p in [(3,7),(4,13),(4,17),(5,23),(5,29),(6,31),(7,43)]:
        for part in partition(j):
            deficits=set()
            for _ in range(10):
                f=np.zeros((1,p),dtype=np.int64); f[0,0]=1
                for m,lam in zip(part,rng.sample(range(p),len(part))):
                    f=multiply(f,cluster(m,lam,p,rng),p)
                r=colength_monic(f,p); delta=j*p-r
                assert 0<=delta<=j*j//4,(j,p,part,r)
                if len(part)==1: assert delta==0,(j,p,part,r)
                else: assert delta>=j-1,(j,p,part,r)
                if len(part)==2: assert delta==part[0]*part[1],(j,p,part,r)
                deficits.add(delta); checks+=1
            print(f'p={p} j={j} tangent multiplicities {part}: deficits {sorted(deficits)}',flush=True)
    # Explicit bent-branch witnesses; the parameter q fills a whole deficit interval.
    for j,p in [(4,5),(5,5),(5,23),(6,7),(6,31),(7,7),(7,43),(8,11),(9,11),(10,11)]:
        for q in range(2,j-1):
            f=np.zeros((1,p),dtype=np.int64); f[0,0]=1
            for i in range(j):
                g=np.zeros((2,p),dtype=np.int64); g[1,0]=1; g[0,1]=-i
                if i==0: g[0,q]=-1
                f=multiply(f,g,p)
            delta=j*p-colength_monic(f,p)
            assert delta==2*j-q-3,(j,p,q,delta)
            checks+=1
    print('checks',checks)

if __name__=='__main__': run()
