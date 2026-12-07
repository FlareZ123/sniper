#!/usr/bin/env python3
"""Construct common threads over F2; independent literal fan checks for surjective matching."""
from augmented_thread47 import *
from functools import reduce
from operator import xor

def intervals(k):
    return [sum(1<<((i+j)%k) for j in range(l)) for l in range(1,k) for i in range(k)]+[(1<<k)-1]

def arc_labels(masks,k,d):
    masks=list(masks); full=(1<<k)-1
    depth=[sum(bool(m>>i&1) for m in masks) for i in range(k)]
    assert min(depth)>=d
    while max(depth)>d:
        found=False
        for a,m in enumerate(masks):
            for i in range(k):
                if depth[i]>d and m>>i&1 and (m==full or not (m>>((i-1)%k)&1 and m>>((i+1)%k)&1)):
                    masks[a]^=1<<i;depth[i]-=1;found=True;break
            if found:break
        assert found
    def solve(ms,d):
        n=len(ms)
        if not d:return [0]*n
        if 0 in ms:
            a=ms.index(0);v=solve(ms[:a]+ms[a+1:],d);v.insert(a,0);return v
        if full in ms:
            a=ms.index(full);v=solve(ms[:a]+ms[a+1:],d-1);v.insert(a,1<<(d-1));return v
        for i in range(k):
            prev=(i-1)%k
            aa=[a for a,m in enumerate(ms) if m>>prev&1 and not m>>i&1]
            bb=[a for a,m in enumerate(ms) if m>>i&1 and not m>>prev&1]
            if aa:
                assert bb
                a,b=aa[0],bb[0];A,B=ms[a],ms[b];rest=[m for j,m in enumerate(ms) if j not in (a,b)]
                if A&B:
                    assert A|B==full and d>=2
                    v=solve(rest+[A&B],d-1);u=v.pop();x,y=1<<(d-1),(1<<(d-1))^u
                else:
                    v=solve(rest+[A|B],d);x=y=v.pop()
                return [x if j==a else y if j==b else v.pop(0) for j in range(n)]
        raise AssertionError('no endpoint')
    out=solve(masks,d)
    assert all(rank(tuple(v for v,m in zip(out,masks) if m>>i&1))==d for i in range(k))
    return out

def interval_basis(K,qs):
    k=len(qs);off=[0]
    for q in qs:off.append(off[-1]+q)
    cm=[((1<<q)-1)<<off[i] for i,q in enumerate(qs)];total=off[-1]
    selected=[]
    for I in intervals(k):
        outmask=reduce(xor,(cm[i] for i in range(k) if not I>>i&1),0)
        eq=fromcols([v&outmask for v in K],total)
        KI=[reduce(xor,(v for j,v in enumerate(K) if c>>j&1),0) for c in nullspace(eq,len(K))]
        cur=basis(v for v,J in selected if J&I==J)
        for v in KI:
            if not contains(cur,v):
                assert sum(1<<i for i,m in enumerate(cm) if v&m)==I
                selected.append((v,I));cur=basis(cur+(v,))
    assert len(selected)==len(K) and rank(tuple(v for v,I in selected))==len(K)
    for m in cm:
        active=tuple(v&m for v,I in selected if v&m)
        assert rank(active)==len(active)
    return selected,cm

def signed_kernel(As,Bs,qs):
    k=len(qs);off=[0]
    for q in qs:off.append(off[-1]+q)
    rows=tuple((a<<off[i])^(b<<off[(i+1)%k]) for i,(A,B) in enumerate(zip(As,Bs)) for a,b in zip(A,B))
    return nullspace(rows,off[-1]),rows

def construct(As,Bs,qs):
    K,rows=signed_kernel(As,Bs,qs);sb,cm=interval_basis(K,qs)
    d=min(rank(tuple(v&m for v in K)) for m in cm)
    labels=arc_labels([I for v,I in sb],len(qs),d)
    thread=tuple(reduce(xor,(v for (v,I),g in zip(sb,labels) if g>>j&1),0) for j in range(d))
    assert all(matvec(rows,v)==0 for v in thread)
    assert all(rank(tuple(v&m for v in thread))==d for m in cm)
    return d

def run():
    rng=Random(471244);na=nr=ns=0
    for _ in range(18000):
        k=rng.randrange(2,13);ints=intervals(k);masks=[rng.choice(ints) for _ in range(rng.randrange(1,35))]
        d=min(sum(bool(m>>i&1) for m in masks) for i in range(k))
        out=arc_labels(masks,k,d)
        assert all(rank(tuple(v for v,m in zip(out,masks) if m>>i&1))==d for i in range(k));na+=1
    for _ in range(12000):
        k=rng.randrange(2,9);ps=[rng.randrange(1,5) for i in range(k)];qs=[rng.randrange(1,5) for i in range(k)]
        As=[tuple(rng.randrange(1<<q) for _ in range(p)) for p,q in zip(ps,qs)];Bs=[tuple(rng.randrange(1<<qs[(i+1)%k]) for _ in range(ps[i])) for i in range(k)]
        construct(As,Bs,qs);nr+=1
    for _ in range(2200):
        k=rng.randrange(2,6);qs=[rng.randrange(1,4) for i in range(k)];ps=[rng.randrange(1,q+1) for q in qs]
        As=[rng.choice([A for A in matrices(p,q) if rank(A)==p]) for p,q in zip(ps,qs)]
        Bs=[tuple(rng.randrange(1<<qs[(i+1)%k]) for _ in range(ps[i])) for i in range(k)]
        d=construct(As,Bs,qs)
        tau=max(max(qs),max(ps[i]+qs[(i+1)%k]-rank(Bs[i]) for i in range(k)))
        R=max(tau,(sum(qs)-d+k-2)//(k-1))
        assert fan(As,Bs,ps,qs,R)
        if R>tau:assert not fan(As,Bs,ps,qs,R-1)
        ns+=1
    print(f'PASS {na} interval covers; {nr} constructive cyclic kernels; {ns} literal surjective-matching minrank comparisons')
if __name__=='__main__':run()
