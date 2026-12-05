#!/usr/bin/env python3
"""Independent literal partition peeling for paired-coordinate neutral theorem."""
from itertools import combinations

def word_mask(word, r):
    return sum(1 << (i*r+a) for i,a in enumerate(word))

def neutral_seeds(k,r):
    assert k>=2 and r>=3
    coords=[0]+list(range(2,k))
    def lift(a,j=None):
        w=[a]*k
        if j is not None: w[j]=a+1
        w[1]=w[0]
        return word_mask(w,r)
    seeds={lift(a) for a in range(r-1)}
    seeds|={lift(a,j) for a in range(r-1) for j in coords[1:]}
    for a in range(1,r-1):
        w=[a]*k; w[1]=a+1
        seeds.add(word_mask(w,r))
    trans=set(seeds)
    assert len(trans)==(r-1)*k-1
    for i in range(k-1):
        v=0
        for j in range(k):
            if j==i+1: continue
            a=int(j<2)
            v|=1<<(j*r+a)
            if j==i: v|=1<<(j*r+a+1)
        seeds.add(v)
    assert len(seeds)==r*k-2
    return trans,seeds

def enumerate_partitions(n,k,by_first):
    full=(1<<n)-1
    def rec(remaining):
        if not remaining:
            yield (); return
        x=(remaining & -remaining).bit_length()-1
        for A in by_first[x]:
            if A & remaining == A:
                for part in rec(remaining^A): yield (A,)+part
    return rec(full)

def close(edges,seeds):
    burned=set(seeds); t=0
    while True:
        new=set()
        for P in edges:
            missing=[v for v in P if v not in burned]
            if len(missing)==1:new.add(missing[0])
        if not new:return burned,t
        burned |= new;t+=1

def test(k,r):
    n=k*r; V={sum(1<<j for j in s) for s in combinations(range(n),k)}
    x,y=1,1<<r
    neutral=lambda v: bool(v&x)==bool(v&y)
    W={v for v in V if neutral(v)}
    T={v for v in W if all(((v>>(j*r))&((1<<r)-1)).bit_count()==1 for j in range(k))}
    seedsT,seeds=neutral_seeds(k,r)
    assert seedsT<=T and seeds<=W
    by_first=[sorted(v for v in V if (v&-v).bit_length()-1==j) for j in range(n)]
    E=list(enumerate_partitions(n,k,by_first))
    En=[P for P in E if all(v in W for v in P)]
    U,tt=close(En,seedsT); assert U==T,(k,r,len(U),len(T))
    Z,t=close(En,seeds); assert Z==W,(k,r,len(Z),len(W))
    A=next(v for v in V if v&x and not v&y)
    F,rt=close(E,W|{A}); assert F==V and rt==3,(k,r,rt)
    return (len(V),len(W),len(E),len(En),tt,t,rt)

if __name__=='__main__':
    total=[0]*4
    cases=[(k,3) for k in range(2,6)]+[(k,4) for k in range(2,4)]+[(2,r) for r in range(5,8)]
    for k,r in cases:
        a=test(k,r); print(k,r,*a,flush=True)
        for j in range(4):total[j]+=a[j]
    print('PASS',len(cases),'cases; total V,W,edges,neutral edges:',*total)
