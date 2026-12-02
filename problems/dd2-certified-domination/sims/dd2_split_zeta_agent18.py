#!/usr/bin/env python3
"""Truncated-query split zeta transform, using exact signed union polynomials."""
from dd2_mark_zeta_agent18 import add,mul,direct_table,powerset,residual,strip,brute,residual_opt,graph
from collections import Counter
from itertools import combinations
from random import Random
from math import comb


def masks(n,K):
    for k in range(min(n,K)+1):
        for s in combinations(range(n),k):yield sum(1<<i for i in s)


def split_transform(nbr,single,marks,u,q,K,p=None):
    """Return exact polynomials on demands of size at most K, split at p bits."""
    one={(0,0):1}; ym={(0,1):1,(0,0):-1}; m=len(nbr)
    unions={0:one}
    for f in marks:
        nxt={U:dict(c) for U,c in unions.items()}
        for U,c in unions.items():
            V=U|f
            if V.bit_count()<=q:add(nxt.setdefault(V,{}),mul(c,ym,q))
        unions=nxt
    L=len(unions)
    assert L<=sum(comb(len(marks),k) for k in range(min(q,len(marks))+1))
    if p is None:p=min(u,(L-1).bit_length())
    assert 0<=p<=u
    v=u-p; low=(1<<p)-1; full=(1<<u)-1
    rows={T:[{} for _ in range(1<<p)] for T in masks(v,K)}
    ratio=[{(j,j*t):(-1)**(j-1) for j in range(1,q+1)} for t in single]
    for U,c in unions.items():
        todo=U; cover=0; z=c
        while todo:
            bit=todo&-todo; b=bit.bit_length()-1; todo^=bit
            cover|=nbr[b]; z=mul(z,ratio[b],q)
        C=full^cover; CX=C&low; CY=C>>p
        # Enumerate only the low-weight subsets of CY, not all its subsets.
        bits=[i for i in range(v) if CY>>i&1]
        for k in range(min(K,len(bits))+1):
            for s in combinations(bits,k):
                T=sum(1<<i for i in s);add(rows[T][CX],z)
    A={}
    for TY,row in rows.items():
        # Superset zeta only on the p-bit split block.
        for i in range(p):
            bit=1<<i
            for TX in range(1<<p):
                if not TX&bit:add(row[TX],row[TX|bit])
        for TX,z in enumerate(row):
            if TX.bit_count()+TY.bit_count()>K:continue
            T=TX|(TY<<p)
            for b in range(m):
                if not nbr[b]&T:z=mul(z,{(0,0):1,(1,single[b]):1},q)
            A[T]={k:-v for k,v in z.items()} if T.bit_count()%2 else z
    assert len(A)==sum(comb(u,k) for k in range(min(K,u)+1))
    # The retained queries form a down-set, so trimmed subset zeta is exact.
    for i in range(u):
        bit=1<<i
        for D,z in A.items():
            if D&bit:add(z,A[D^bit])
    assert all(v>0 for z in A.values() for v in z.values())
    return A


def threshold(g,A,q):
    if q<=0:return True
    RA,RB,UA,UB,ma,mb,C0,_=residual(g,A)
    if q>C0:return False
    bs=sorted(RB);us=sorted(UA);bpos={b:i for i,b in enumerate(bs)};upos={x:i for i,x in enumerate(us)}
    bm=lambda s:sum(1<<bpos[b] for b in s)
    um=lambda s:sum(1<<upos[x] for x in s)
    single=[sum(f=={b} for f in ma) for b in bs]
    marks=[bm(f) for f in ma if len(f)>=2];K=2*q+sum(single)
    P=split_transform([um(g[b]&UA) for b in bs],single,marks,len(us),q,K)
    inf=len(g)+len(ma)+1;best={d:min((j+c for j,c in z),default=inf) for d,z in P.items()}
    for I in powerset(RA,K):
        F={b for b in UB if g[b]<=I}
        covered=set().union(*(g[b] for b in F)) if F else set()
        D=um((I&UA)-covered);h=sum(bool(f&I) for f in mb)
        if best[D]<inf and len(I)-len(F)+h-best[D]>=q:return True
    return False


def endpoint(g,A):
    gg,AA,cost=strip(g,A);q=residual(gg,AA)[-2]+cost-len(A)
    return threshold(gg,AA,q) and not threshold(gg,AA,q+1)


def verify():
    rng=Random(181831);counts=Counter()
    for _ in range(1000):
        m=rng.randrange(9);u=rng.randrange(8);q=rng.randrange(m+1);K=rng.randrange(u+1)
        nbr=[rng.randrange(1<<u) for _ in range(m)];single=[rng.randrange(4) for _ in range(m)]
        marks=[rng.randrange(1<<m) for _ in range(rng.randrange(12))];marks=[f for f in marks if f.bit_count()>=2]
        want={D:z for D,z in enumerate(direct_table(nbr,single,marks,u,q)) if D.bit_count()<=K}
        # Test every split, not merely the automatically selected one.
        for p in [None]+list(range(u+1)):
            got=split_transform(nbr,single,marks,u,q,K,p);assert got==want,(nbr,single,marks,u,q,K,p,got,want)
            counts['trimmed_polynomials']+=len(got)
    print(dict(counts),flush=True)
    for a in range(1,4):
        for b in range(a,5):
            for mask in range(1<<(a*b)):
                g,A=graph(a,b,((i,j) for i in range(a) for j in range(b) if mask>>(i*b+j)&1))
                assert endpoint(g,A)==(brute(g)==a),(a,b,mask)
                counts['endpoints']+=1
    for _ in range(250):
        a=rng.randrange(2,7);b=rng.randrange(2,7)
        g,A=graph(a,b,((i,j) for i in range(a) for j in range(b) if i<2 or j<2 or rng.random()<.35));B=set(range(a,a+b))
        for side,opp,core in [(A,B,list(B)),(B,A,list(A))]:
            for _ in range(rng.randrange(6)):
                w=len(g);l=w+1;g.extend([{l},{w}]);side.add(w);opp.add(l)
                for x in rng.sample(core,rng.randint(1,len(core))):g[x].add(w);g[w].add(x)
        if len(A)>len(B):A=B
        opt=residual_opt(g,A);C0=residual(g,A)[-2]
        assert endpoint(g,A)==(opt==len(A));counts['endpoints']+=1
        for q in set([1,2,3,4,C0-len(A),C0-len(A)+1]):
            assert threshold(g,A,q)==(opt<=C0-q),(g,A,q,C0,opt)
            counts['thresholds']+=1
    print(dict(counts),'PASS',flush=True)

if __name__=='__main__':verify()
