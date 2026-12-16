#!/usr/bin/env python3
"""Exact subset replay for the short-ear identities and weighted injection."""
from itertools import combinations
from random import Random

def edge(a,u,v):
    a[u]|=1<<v;a[v]|=1<<u
def mf(a):
    out=[]
    for f in range(1,1<<len(a)):
        if any(f&g==g for g in out):continue
        if all((f>>i&1) or (a[i]&f).bit_count()!=1 for i in range(len(a))):out.append(f)
    return out
def ear(a,u,v,L):
    b=a+[0]*(L-1)
    w=[u]+list(range(len(a),len(b)))+[v]
    for x,y in zip(w,w[1:]):edge(b,x,y)
    return b
def core_counts(a,u,v):
    n=len(a);p=[F for F in mf(a)if not F&((1<<u)|(1<<v))]
    active=[]
    for W in range(1<<n):
        if any(W&F==F for F in p):continue
        if all(W>>i&1 or ((a[i]&W).bit_count()>=1 if i in (u,v) else (a[i]&W).bit_count()!=1)for i in range(n)):
            active.append(W)
    counts={}
    for W in active:
        pat=(int(bool(W>>u&1)),int(bool(W>>v&1)))
        for k in range(4):
            lock=((k&1)<<u)|(((k>>1)&1)<<v)
            if lock&W!=lock:continue
            if not any(U!=W and U&W==U and U&lock==lock for U in active):
                counts.setdefault((pat,k),set()).add(W)
    return len(p),counts
def check(h):
    p,C=core_counts(h,0,1)
    get=lambda pat,k:C.get((pat,k),set())
    A=len(get((0,0),0));B0=len(get((1,0),0));B1=len(get((1,0),1))
    C0=len(get((0,1),0));C1=len(get((0,1),2))
    D0=len(get((1,1),0));Du=get((1,1),1);Dv=get((1,1),2);Duv=len(get((1,1),3))
    fs=[len(mf(ear(h,0,1,L)))for L in range(1,6)]
    assert fs[0]==p+B1+C1+len(Du&Dv)
    assert fs[1]==p+A+B0+C0+Duv
    assert fs[2]==p+A+B1+C1+len(Du)+len(Dv)
    assert fs[3]==fs[1]+B1+C1+D0
    assert fs[4]==fs[2]+fs[1]-p
    assert fs[3]-fs[0]>=1
    return fs
def lift_check(h,edges):
    g=h.copy()
    for u,v in edges:
        assert g[u]>>v&1
        g[u]^=1<<v;g[v]^=1<<u
        g=ear(g,u,v,3)
    bound=sum(1<<sum(bool(F>>u&1 and F>>v&1)for u,v in edges)for F in mf(h))
    assert len(mf(g))>=bound
def main():
    rng=Random(38491)
    counts=[]
    for n in (5,6,7):
        E=list(combinations(range(n),2))
        masks=range(1<<len(E))if n==5 else (rng.getrandbits(len(E))for _ in range(2000))
        c=0
        for mask in masks:
            if mask&1:continue
            h=[0]*n
            for i,(u,v)in enumerate(E):
                if mask>>i&1:edge(h,u,v)
            check(h);c+=1
        counts.append(c)
    assert check([12,0,1,1])[:3]==[3,3,3]
    assert check([44,124,11,39,2,11,2])==[3,3,3,4,4]
    for _ in range(200):
        n=rng.randrange(2,7);h=[0]*n;E=[]
        for u,v in combinations(range(n),2):
            if rng.randrange(2):edge(h,u,v);E.append((u,v))
        rng.shuffle(E);lift_check(h,E[:rng.randrange(0,min(3,len(E))+1)])
    print("PASS",counts,"200 simultaneous lifts; two sharp cores")
if __name__=="__main__":main()
