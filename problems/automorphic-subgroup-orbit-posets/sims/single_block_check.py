#!/usr/bin/env python3
"""Exact small-group tests of single-block normal forms and inclusion rules.

Enumerates actual subgroups in automorphism orbits of proposed labels,
compares total count with the independent Gaussian-binomial subgroup count,
and tests every pair of labels by literal set inclusion across the target orbit.
No external packages. The proof, not these tests, establishes arbitrary sizes.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from math import comb
import sys


def labels_low(a, b, r):
    d = a-b
    for v in range(b+1):
        for k in range(min(r, d-1, b-v)+1):
            for ts in combinations(range(1, d), k):
                for ws in combinations(range(v+1, b+1), k):
                    for pure in combinations_with_replacement(range(a+1), r-k):
                        yield v, tuple(zip((t+w for t,w in zip(ts,ws)), ws))+tuple((u,0) for u in pure)


def labels_high(a,b,s):
    d=a-b
    for u in range(a+1):
        L=max(1,u-d+1); R=min(b,u-1)
        for k in range(min(s,max(0,R-L+1))+1):
            for ws in combinations(range(L,R+1),k):
                for ss in combinations(range(1,ws[0]+1) if ws else [],k):
                    for pure in combinations_with_replacement(range(b+1),s-k):
                        yield u,tuple((w-t,w) for w,t in zip(ws,reversed(ss)))+tuple((v,0) for v in pure)


def perfect(edges):
    n=len(edges)
    return any(all(edges[i][j] for i,j in enumerate(perm)) for perm in permutations(range(n)))


def below_low(a,b,source,target):
    d=a-b; v,src=source; V,tgt=target
    if v>V: return False
    edges=[]
    for u,w in src:
        l0=max([V,max(0,u-d)]+[W for U,W in tgt if U<u])
        caps=[max(0,W-max(U-u,0)) if U>=u else 0 for U,W in tgt]
        lstar=max(caps,default=0)
        if w>max(l0,lstar): return False
        e=[u<=U for U,W in tgt]
        if lstar>l0:
            assert caps.count(lstar)==1
            j=caps.index(lstar)
            if w!=lstar: e[j]=False
        edges.append(e)
    return perfect(edges)


def below_high(a,b,source,target):
    d=a-b; u,src=source; U,tgt=target
    if u>U: return False
    edges=[]
    for V,W in tgt:
        R=max(0,W-(U-u))
        caps=[max(0,w-max(v-V,0)) for v,w in src]
        l0=max([V,max(0,u-d)]+[L for (v,w),L in zip(src,caps) if v>V])
        lstar=max([w for v,w in src if v<=V],default=0)
        if R>max(l0,lstar): return False
        e=[v<=V for v,w in src]
        if lstar>l0:
            js=[i for i,(v,w) in enumerate(src) if v<=V and w==lstar]
            assert len(js)==1
            if R!=lstar: e[js[0]]=False
        edges.append(e)
    return perfect(edges)


def gaussian(n,k,p):
    if k<0 or k>n: return 0
    v=1
    for i in range(k):
        v*=p**(n-i)-1
    den=1
    for i in range(k): den*=p**(k-i)-1
    return v//den


def total_subgroups(exps,p):
    lam=[sum(a>=i for a in exps) for i in range(1,max(exps)+1)]
    ans=0
    for mu in product(*(range(k+1) for k in lam)):
        if any(mu[i]<mu[i+1] for i in range(len(mu)-1)): continue
        val=1
        for i,k in enumerate(lam):
            nxt=mu[i+1] if i+1<len(mu) else 0
            val*=p**(nxt*(k-mu[i]))*gaussian(k-nxt,mu[i]-nxt,p)
        ans+=val
    return ans


def count_low(a,b,r):
    return sum(comb(a-b-1,k)*comb(b+1,k+1)*comb(a+r-k,r-k) for k in range(min(r,a-b-1,b)+1))


def count_high(a,b,s):
    d=a-b
    return (a+1)*comb(b+s,s)+sum(comb(b+s-k,s-k)*sum(max(0,d-1-(ws[-1]-ws[0]))*comb(ws[0],k) for ws in combinations(range(1,b+1),k)) for k in range(1,min(s,b)+1))


def check(p,a,b,r,s):
    assert r==1 or s==1
    exps=[a]*r+[b]*s; mods=[p**e for e in exps]; n=len(exps)
    strides=[1]
    for m in mods[:-1]: strides.append(strides[-1]*m)
    size=mods[-1]*strides[-1]
    def decode(i): return tuple(i//t%m for t,m in zip(strides,mods))
    def encode(v): return sum(t*(x%m) for t,x,m in zip(strides,v,mods))
    vals=[decode(i) for i in range(size)]
    def subgroup(gs):
        H={0}
        for g in gs:
            cyc=set(); v=(0,)*n
            while True:
                c=encode(v)
                if c in cyc: break
                cyc.add(c); v=tuple((x+y)%m for x,y,m in zip(v,g,mods))
            H={encode(tuple(x+y for x,y in zip(vals[h],vals[c]))) for h in H for c in cyc}
        return frozenset(H)
    low=s==1
    labels=list(labels_low(a,b,r) if low else labels_high(a,b,s))
    expected=count_low(a,b,r) if low else count_high(a,b,s)
    assert len(labels)==expected
    def rep(label):
        if low:
            v,src=label; gs=[]
            for i,(u,w) in enumerate(src):
                g=[0]*n; g[i]=p**(a-u);g[-1]=p**(b-w);gs.append(g)
            g=[0]*n;g[-1]=p**(b-v);gs.append(g)
        else:
            u,src=label;gs=[]
            g=[p**(a-u)]+[p**(b-w) for v,w in src];gs.append(g)
            for i,(v,w) in enumerate(src,1):
                g=[0]*n;g[i]=p**(b-v);gs.append(g)
        return subgroup(gs)
    # Elementary transvections and units generate all ambient automorphisms.
    # Repeated addition generates all allowed off-diagonal coefficients.
    maps=[]
    for i in range(n):
        for j in range(n):
            if i==j: continue
            c=p**max(exps[i]-exps[j],0)
            maps.append([idx+strides[i]*(((v[i]+c*v[j])%mods[i])-v[i]) for idx,v in enumerate(vals)])
        for c in ([-1,5] if p==2 else [2] if p==3 else range(1,mods[i])):
            if c%p:
                maps.append([idx+strides[i]*(((c*v[i])%mods[i])-v[i]) for idx,v in enumerate(vals)])
    reps=[]; orbits=[]; seen={}
    for k,label in enumerate(labels):
        h=rep(label)
        assert h not in seen, ('duplicated labels',label,labels[seen[h]] if h in seen else None)
        reps.append(h)
        seen[h]=k; todo=[h]
        for x in todo:
            for f in maps:
                y=frozenset(f[j] for j in x)
                if y not in seen: seen[y]=k;todo.append(y)
                else: assert seen[y]==k
        orbits.append([sum(1<<j for j in x) for x in todo])
    assert len(seen)==total_subgroups(exps,p),('incomplete',len(seen),total_subgroups(exps,p))
    def bits(h): return sum(1<<j for j in h)
    masks=[bits(h) for h in reps]
    pred=below_low if low else below_high
    for i,j in product(range(len(labels)),repeat=2):
        actual=len(reps[i])<=len(reps[j]) and any(masks[i]&x==masks[i] for x in orbits[j])
        guess=pred(a,b,labels[i],labels[j])
        assert actual==guess,('comparison',p,a,b,r,s,labels[i],labels[j],actual,guess)
    print('p,a,b,r,s',p,a,b,r,s,'orbits',len(labels),'subgroups',len(seen),'comparisons',len(labels)**2,flush=True)


if __name__=='__main__':
    cases=[(2,3,1,2,1),(2,3,1,1,2),(2,4,1,2,1),(2,4,1,1,2),(2,4,2,2,1),(2,4,2,1,2),(2,5,2,1,2),(2,5,2,2,1),(3,3,1,1,2),(3,3,1,2,1),(2,4,1,3,1),(2,5,2,1,3)]
    if len(sys.argv)>1: cases=[tuple(map(int,sys.argv[1:]))]
    for c in cases: check(*c)
