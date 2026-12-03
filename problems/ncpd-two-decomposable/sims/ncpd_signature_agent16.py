#!/usr/bin/env python3
"""Exact signed zero-signature quotient for unrestricted dot-algebra reachability."""
from collections import defaultdict, Counter
from math import prod
from ncpd_2decomp_construct_agent16 import all_downsets,mobius,subfaces,parity

def quotient(I):
    mu=mobius(I);Z=[x for x,v in mu.items() if not v]
    classes=defaultdict(set)
    for x in I:
        u=0
        for z in Z:
            if z&x==z:u|=z
        classes[u].add(x)
    keys=sorted(classes)
    R=[frozenset(classes[u]) for u in keys]
    target=tuple(parity(r) for r in R)
    lo=tuple(-sum(x.bit_count()%2 for x in r) for r in R)
    hi=tuple(len(r)+a for r,a in zip(R,lo))
    G=[]
    for y,v in mu.items():
        if not v:continue
        g=tuple(parity(r&subfaces(y)) for r in R)
        for i,u in enumerate(keys):
            assert sum(g[j] for j,w in enumerate(keys) if w&u==u)==((-1)**y.bit_count() if u==y else 0)
        if any(g):G.append(g)
    assert len(set(G))==len(G)
    for i,u in enumerate(keys):
        assert u in R[i] and all(x&u==u for x in R[i])
        assert sum(target[j] for j,w in enumerate(keys) if w&u==u)==(-1)**u.bit_count()*mu[u]
    return keys,R,lo,hi,G,target

def closure(lo,hi,G,goal=None,limit=None):
    zero=(0,)*len(lo);S=list(dict.fromkeys([zero,*G]));seen=set(S)
    def add(v):
        if v not in seen and all(a<=x<=b for a,x,b in zip(lo,v,hi)):
            seen.add(v);S.append(v)
    for i,a in enumerate(S):
        if goal is not None and goal in seen:return True,len(S)
        if limit is not None and len(S)>limit:return None,len(S)
        for b in S[:i+1]:
            add(tuple(x+y for x,y in zip(a,b)))
            add(tuple(x-y for x,y in zip(a,b)))
            if a!=b:add(tuple(y-x for x,y in zip(a,b)))
    return (seen if goal is None else goal in seen),len(S)

def direct_closure(I):
    X=sorted(I);ids={x:i for i,x in enumerate(X)};mu=mobius(I)
    G=[sum(1<<ids[x] for x in subfaces(y)) for y,v in mu.items() if v]
    S=list(dict.fromkeys([0,*G]));seen=set(S)
    def add(a):
        if a not in seen:seen.add(a);S.append(a)
    for i,a in enumerate(S):
        for b in S[:i]:
            ab=a&b
            if not ab:add(a|b)
            if ab==a:add(b^a)
            if ab==b:add(a^b)
    return seen,ids

def verify(I):
    keys,R,lo,hi,G,target=quotient(I)
    S,n=closure(lo,hi,G)
    T,ids=direct_closure(I)
    positive=[sum(1<<ids[x] for x in r if x.bit_count()%2==0) for r in R]
    negative=[sum(1<<ids[x] for x in r if x.bit_count()%2) for r in R]
    for a in range(1<<len(I)):
        x=tuple((a&p).bit_count()-(a&q).bit_count() for p,q in zip(positive,negative))
        assert (a in T)==(x in S)
    return len(S),len(T)

if __name__=='__main__':
    ncases=ns=nt=0
    for n in range(5):
        for I in all_downsets(n):
            if len(I)>11:continue
            a,b=verify(I);ncases+=1;ns+=a;nt+=b
    print('complete exact closure comparisons',ncases,'quotient states',ns,'original states',nt,flush=True)
    from ncpd_pseudoforest_agent16 import check
    H=Counter();examples=[]
    for I in all_downsets(5):
        if check(I,mobius(I)):continue
        keys,R,lo,hi,G,target=quotient(I)
        box=prod(b-a+1 for a,b in zip(lo,hi));H[len(keys)]+=1
        examples.append((box,I,len(keys)))
    print('nonpseudoforest dimension histogram',sorted(H.items()),'box sizes',min(x[0] for x in examples),max(x[0] for x in examples),flush=True)
    counts=Counter();maxstates=0
    for box,I,d in sorted(examples,key=lambda x:x[0]):
        keys,R,lo,hi,G,target=quotient(I)
        v,states=closure(lo,hi,G,goal=target,limit=4000)
        counts[v]+=1;maxstates=max(maxstates,states)
    assert counts=={True:663}
    print('hard-size5 target reachability',counts,'maxstates',maxstates)
