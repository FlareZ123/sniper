#!/usr/bin/env python3
"""Exact tests of saturation products, one-deficit locations and overlap splices.
Also a fixed-seed search for non-top homology in longer unsplit safe intervals.
The finite tests do not assert Conjecture 9.2.
"""
from functools import lru_cache
from itertools import combinations, chain
from bisect import bisect_left
from collections import Counter
import random
from separable_coatom_agent119 import std, ds, sep, signcut, unsafe, bad_lowers, coatoms, occ, gf2_rank

@lru_cache(None)
def monotone_len(t,q):
    a=[]
    for v in t:
        v*=q
        i=bisect_left(a,v)
        if i==len(a): a.append(v)
        else: a[i]=v
    return len(a)

@lru_cache(None)
def signed_factors(t,q):
    if not t: return ()
    cut=[0]+[k for k in range(1,len(t)) if signcut(t,q,k)]+[len(t)]
    return tuple(std(t[a:b]) for a,b in zip(cut,cut[1:]))

@lru_cache(None)
def root(t):
    if len(t)<2: return 0,()
    for q in (1,-1):
        p=signed_factors(t,q)
        if len(p)>1: return q,p
    raise ValueError(t)

def qjoin(parts,q):
    out=[];n=sum(len(p) for p in parts)
    off=0
    for p in parts:
        shift=off if q==1 else n-off-len(p)
        out.extend(v+shift for v in p);off+=len(p)
    return tuple(out)

@lru_cache(None)
def split_at(x,cap,q,h):
    w=signed_factors(x,q);S=[0]
    for f in w: S.append(S[-1]+monotone_len(f,q))
    ans=[];cum=0;j=0
    for i,c in enumerate(cap):
        cum+=c-int(i==h)
        if cum not in S: return None
        k=S.index(cum)
        ans.append(qjoin(w[j:k],q));j=k
    return tuple(ans) if j==len(w) else None

@lru_cache(None)
def locs(x,t,q):
    cap=tuple(monotone_len(a,q) for a in t)
    deficit=sum(cap)-monotone_len(x,q)
    assert deficit in (0,1)
    H=[]
    for h in (range(len(t)) if deficit else [-1]):
        p=split_at(x,cap,q,h)
        if p is not None and all(a in ds(b) for a,b in zip(p,t)):
            H.append(h)
    return tuple(H)

def test_deficit(n):
    cnt=overlap=two=sat=0
    for t in sep(n):
        q,T=root(t)
        cap=tuple(monotone_len(a,q) for a in T);C=sum(cap)
        for s in ds(t):
            if s and s not in unsafe(t) and monotone_len(s,q)==C-1:
                H=locs(s,T,q)
                assert H and H==tuple(range(H[0],H[-1]+1)),(s,t,H)
                cnt+=1
                for x in ds(t):
                    if s not in ds(x) or monotone_len(x,q)!=C-1: continue
                    hx=locs(x,T,q)
                    assert hx and hx==tuple(range(hx[0],hx[-1]+1)) and set(hx)<=set(H)
                    for y in ds(t):
                        if x not in ds(y) or monotone_len(y,q)!=C: continue
                        Y=split_at(y,cap,q,-1)
                        assert Y is not None and all(a in ds(b) for a,b in zip(Y,T))
                        Hxy=locs(x,Y,q)
                        assert Hxy and Hxy==tuple(range(Hxy[0],Hxy[-1]+1)) and set(Hxy)<=set(hx)
                        for h in Hxy[:-1]:
                            a=split_at(x,cap,q,h);b=split_at(x,cap,q,h+1)
                            p=list(a);p[h]=b[h]
                            z=qjoin(p,q)
                            assert x in ds(z) and z in ds(y) and monotone_len(z,q)==C
                            d=len(z)-len(x)
                            assert d in (1,2)
                            overlap+=1;two+=d==2
                            Z=split_at(z,cap,q,-1)
                            assert h in locs(x,Z,q) and h+1 in locs(x,Z,q)
                            if d==2:
                                for z1 in coatoms(z):
                                    if x not in ds(z1) or monotone_len(z1,q)!=C: continue
                                    Z1=split_at(z1,cap,q,-1)
                                    assert not {h,h+1}<=set(locs(x,Z1,q))
            elif monotone_len(s,q)==C:
                S=split_at(s,cap,q,-1)
                assert S is not None and all(a in ds(b) for a,b in zip(S,T))
                expected=1
                for a,b in zip(S,T): expected*=sum(a in ds(v) for v in ds(b))
                assert expected==sum(s in ds(x) for x in ds(t))
                sat+=1
    return cnt,overlap,two,sat

@lru_cache(maxsize=200000)
def contains(p,t):
    if len(p)>len(t): return False
    if not p: return True
    if len(p)==len(t): return p==t
    if len(p)<4 and len(t)<7: return p in ds(t)
    return any(std(tuple(t[i] for i in I))==p for I in combinations(range(len(t)),len(p)))

def anchors(s,t):
    q,T=root(t)
    sf=signed_factors(s,q);ranges=[]
    j=0
    for f in sf: ranges.append((j,j+len(f)));j+=len(f)
    asg=[set() for f in sf]
    child_of={};i=0
    for k,u in enumerate(T):
        for z in range(i,i+len(u)): child_of[z]=k
        i+=len(u)
    for I in occ(s,t):
        for j,(a,b) in enumerate(ranges): asg[j].add(child_of[I[a]])
    ans=[]
    for j,(p,A) in enumerate(zip(sf,asg)):
        if len(A)!=1: continue
        i=next(iter(A));u=T[i]
        if len(u)==1 or all(not contains(p,v) for v in root(u)[1]):
            ans.append((j,i))
    return q,T,sf,ans

def test_anchor(n):
    cnt=0
    for t in sep(n):
        for s in ds(t):
            if not s: continue
            q,T,S,A=anchors(s,t)
            for j,i in A:
                top=(qjoin(T[:i],q),T[i],qjoin(T[i+1:],q))
                bot=(qjoin(S[:j],q),S[j],qjoin(S[j+1:],q))
                from itertools import product
                triples=product(*(tuple(x for x in ds(b) if a in ds(x)) for a,b in zip(bot,top)))
                images={}
                for X in triples:
                    x=qjoin(X,q)
                    assert x not in images and s in ds(x) and x in ds(t)
                    images[x]=X
                assert set(images)=={x for x in ds(t) if s in ds(x)}
                for x,X in images.items():
                    for y,Y in images.items():
                        assert (x in ds(y))==all(a in ds(b) for a,b in zip(X,Y))
                cnt+=1
    return cnt

def rand_sep(n,rng,q=None):
    if n==1: return (1,)
    q=rng.choice((-1,1)) if q is None else q
    k=rng.randint(1,n-1)
    return qjoin((rand_sep(k,rng),rand_sep(n-k,rng)),q)

def interval_levels(s,t):
    layers=[{t}]
    for n in range(len(t)-1,len(s)-1,-1):
        nextl=set()
        for u in layers[-1]:
            for v in coatoms(u):
                if contains(s,v): nextl.add(v)
        layers.append(nextl)
    return layers

def homology(s,t,layers):
    V=sorted(set().union(*layers[1:-1]),key=lambda p:(len(p),p))
    adj=[[j for j in range(i+1,len(V)) if len(V[i])<len(V[j]) and contains(V[i],V[j])] for i in range(len(V))]
    faces=[[(i,) for i in range(len(V))]]
    while faces[-1]:
        nex=[F+(j,) for F in faces[-1] for j in adj[F[-1]]]
        if not nex: break
        faces.append(nex)
        if len(nex)>100000: return None
    ranks=[0]
    for k in range(1,len(faces)):
        fm={F:i for i,F in enumerate(faces[k-1])}
        ranks.append(gf2_rank(sum(1<<fm[F[:j]+F[j+1:]] for j in range(k+1)) for F in faces[k]))
    return [len(F)-ranks[k]-(ranks[k+1] if k+1<len(ranks) else 0) for k,F in enumerate(faces)]

def search_long():
    rng=random.Random(119);C=Counter()
    for _ in range(3810):
        n=rng.randrange(10,15);r=rng.choice((4,4,5,5,6))
        t=rand_sep(n,rng)
        I=sorted(rng.sample(range(n),n-r));s=std(tuple(t[i] for i in I))
        C['sampled']+=1
        q,T=root(t)
        if monotone_len(s,q)==monotone_len(t,q) or anchors(s,t)[3]: continue
        C['no-split']+=1
        layers=interval_levels(s,t)
        if any(contains(s,p) for u in chain.from_iterable(layers[:-1]) for p in bad_lowers(u)): continue
        C['safe-hard']+=1
        b=homology(s,t,layers)
        if b is None: C['large']+=1;continue
        C['homology']+=1
        assert b[0]==1 and not any(b[1:-1]),(s,t,b)
    print("Fixed-seed unsplit safe homology search",dict(C),flush=True)

if __name__=="__main__":
    expected=[(2,2,0,2),(10,12,0,10),(56,78,4,50),(372,552,24,292),(2604,4330,132,1876)]
    for n,e in zip(range(2,7),expected):
        a=test_deficit(n)
        assert a==e,(n,a,e)
        print("size",n,"one-deficit/overlap/double/saturated",a,"anchors",test_anchor(n),flush=True)
    search_long()
    print("PASS exact saturation, anchor products and one-deficit overlap checks",flush=True)
