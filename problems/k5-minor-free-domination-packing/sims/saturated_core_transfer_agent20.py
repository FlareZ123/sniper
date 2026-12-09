#!/usr/bin/env python3
"""Exact small-instance regression checks for saturated-core transfer and type-1 formulas."""
from itertools import combinations
from functools import lru_cache
from random import Random
from thread_transfer_agent20 import exact, expand, add, new


def submasks(mask):
    s=mask
    while True:
        yield s
        if not s:break
        s=(s-1)&mask


def sat(S,edges,a):
    for U in submasks(S):
        cap=0
        for u,v,ell in edges:
            if not (S>>u&1 and S>>v&1):continue
            cap+=min({0:2,1:1,2:0}[ell%3],(U>>u&1)+(U>>v&1))
        if cap<sum(a[r] for r in range(len(a)) if U>>r&1):return False
    return True


def transfer(rng):
    tested=0; proper=0; nonempty=0; decorated=0; external=0
    for trial in range(2200):
        n=rng.randrange(1,6)
        edges=[(u,v,rng.randrange(3,8)) for u,v in combinations(range(n),2) if rng.random()<.30]
        if n>1 and trial%4==0:
            edges += [(0,1,3),(0,1,3)]
        if n+sum(ell-1 for _,_,ell in edges)>17:continue
        adj,threads=expand(n,edges)
        branches=[[] for _ in range(n)]; d=[0]*n
        for r in range(n):
            if rng.random()>.5:continue
            for j in range(rng.randrange(1,3)):
                k=rng.randrange(1,5)
                if len(adj)+k>19:continue
                branch=[set() for _ in range(k)]
                for z in range(1,k):add(branch,z,rng.randrange(z))
                W,L,_=exact(branch); full=(1<<k)-1
                B,D=W(full),W(full^1)
                assert D==L(full^1) and B==L(full)
                start=len(adj); vs=[new(adj) for _ in range(k)]
                for u in range(k):
                    for v in branch[u]:
                        if u<v:add(adj,vs[u],vs[v])
                add(adj,r,vs[0]); branches[r].append((vs,D));d[r]+=B-D
        a=[max(2-x,0) for x in d]
        possible=[S for S in range(1,1<<n) if sat(S,edges,a)]
        if not possible:continue
        # All rows of the original graph remain available in exact(mask).
        W,L,_=exact(adj);full=(1<<len(adj))-1
        wf,lf=W(full),L(full)
        for S in possible:
            removed=S; C=0; zeros=S
            for r in range(n):
                if not S>>r&1:continue
                C+=2
                for vs,D in branches[r]:
                    C+=D;removed|=sum(1<<v for v in vs)
            for (u,v,ell),p in zip(edges,threads):
                a1,b1=S>>u&1,S>>v&1
                if a1 and b1:
                    removed|=sum(1<<w for w in p[1:-1]); q,s=divmod(ell-3,3);C+=2*q+s
                elif a1:removed|=1<<p[1];zeros|=1<<p[1]
                elif b1:removed|=1<<p[-2];zeros|=1<<p[-2]
            residual=full^removed
            assert (wf-W(residual),lf-L(residual))==(C,C),(n,edges,S,d,C,wf,lf,W(residual),L(residual))
            tested+=1;proper+=S!=(1<<n)-1;nonempty+=bool(residual);decorated+=any(branches)
            if external<100:
                allowed=[v for v in range(len(adj)) if (zeros|residual)>>v&1]
                if len(allowed)>=3:
                    ext=[set(z) for z in adj]
                    for j in range(2):
                        u=new(ext)
                        for v in rng.sample(allowed,rng.randrange(3,min(len(allowed),5)+1)):add(ext,u,v)
                    WE,LE,_=exact(ext)
                    assert (WE(full)-WE(residual),LE(full)-LE(residual))==(C,C)
                    external+=1
        if tested>=600:break
    print('saturated transfers',tested,'proper root cuts',proper,'nonempty residuals',nonempty,'decorated',decorated,'high-row transfers',external)


def type1_formula(n,es):
    full=(1<<n)-1;m=len(es);M=sum(k for u,v,k in es)
    E=[(u,v) for u,v,k in es];ns=[0]*n
    for u,v in E:ns[u]|=1<<v;ns[v]|=1<<u
    @lru_cache(None)
    def ecount(s):return sum(bool(s>>u&1 and s>>v&1) for u,v in E)
    @lru_cache(None)
    def matching(s):
        if not s:return 0
        a=s&-s;v=a.bit_length()-1
        return max([matching(s^a)]+[1+matching(s^a^(1<<j)) for j in range(n) if ns[v]>>j&1 and s>>j&1])
    W=10**9;G=10**9;F=0;orientable=True
    for A in range(1<<n):
        N=A
        for v in range(n):
            if A>>v&1:N|=ns[v]
        W=min(W,2*M+2*A.bit_count()-ecount(A)+(full^N).bit_count())
        if N==full:G=min(G,M+A.bit_count())
        B=full^A
        if all(m-ecount(full^U)>=2*U.bit_count() for U in submasks(B)):
            F=max(F,n+B.bit_count()+matching(A))
        if ecount(A)>2*A.bit_count():orientable=False
    L=2*M-m+F
    deg=[sum(v in e for e in E) for v in range(n)]
    if n and min(deg)>=2 and orientable:
        assert 2*L>=3*G,(n,es,W,L,G)
    return W,L,G


def type1(rng):
    tested=0
    for trial in range(1000):
        n=rng.randrange(1,7)
        es=[(u,v,rng.randrange(1,3)) for u,v in combinations(range(n),2) if rng.random()<.35]
        if n>1 and trial%5==0:es.append((0,1,1))
        if n+sum(3*k for _,_,k in es)>19:continue
        adj,_=expand(n,[(u,v,3*k+1) for u,v,k in es])
        W,L,G=exact(adj);full=(1<<len(adj))-1
        predicted=type1_formula(n,es);actual=(W(full),L(full),G(full))
        assert predicted==actual,(n,es,predicted,actual)
        tested+=1
        if tested==150:break
    print('type-1 exact core comparisons',tested)

if __name__=='__main__':
    rng=Random(20261203);transfer(rng);type1(rng)
