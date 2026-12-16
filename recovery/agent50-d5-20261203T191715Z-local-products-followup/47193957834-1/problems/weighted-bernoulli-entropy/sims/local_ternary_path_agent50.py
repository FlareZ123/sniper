#!/usr/bin/env python3
from itertools import product,combinations
from collections import defaultdict

def construct(m):
    """m modules on a path, ternary at even indices, binary at odd."""
    groups=[[[] for _ in range(3 if v%2==0 else 2)] for v in range(m)]
    weights=[]
    for v in range(m-1):
        a,b=(v,v+1) if v%2==0 else (v+1,v)
        for g in (0,1):
            for s in (1,-1):
                k=len(weights);weights.append(5**k)
                groups[a][g].append((k,1))
                groups[b][0].append((k,s))
    k0=len(weights)
    for v,G in enumerate(groups):
        target=5**(k0+v)
        for C in G:
            w=target-sum(s*weights[k] for k,s in C)
            assert w>0
            C.append((len(weights),1));weights.append(w)
    for G in groups:
        assert len({sum(s*weights[k] for k,s in C) for C in G})==1
    pats=[]
    for G in groups:
        ps=[]
        for C in G:
            pos=sum(1<<k for k,s in C if s>0)
            neg=sum(1<<k for k,s in C if s<0)
            ps.append((pos,neg,pos|neg))
        pats.append(ps)
    return weights,groups,pats

def local_factor(a,ps):
    plus=[];minus=[]
    for u,v,mask in ps:
        x=a&mask
        if x==u:plus.append((u,v,mask))
        if x==v:minus.append((u,v,mask))
    if not plus or not minus:return (0,{0})
    active=plus+minus;support=sum(mask for _,_,mask in active)
    out=set()
    for idx in combinations(range(len(active)),len(plus)):
        idx=set(idx)
        out.add(sum(u if i in idx else v for i,(u,v,_) in enumerate(active)))
    assert 2<=len(out)<=3
    if len(out)==3:assert support.bit_count()<=11
    return support,out

def exact_check(m):
    w,G,ps=construct(m);n=len(w);assert n<=22
    sums=[0]*(1<<n);F=defaultdict(list)
    for a in range(1<<n):
        if a:
            b=a&-a;sums[a]=sums[a^b]+w[b.bit_length()-1]
        F[sums[a]].append(a)
    counts=defaultdict(int)
    for f in F.values():
        a=f[0];support=0;factors=[];previous=-2
        for v,P in enumerate(ps):
            s,fac=local_factor(a,P)
            if not s:continue
            assert previous+1<v and not(support&s)
            previous=v;support|=s;factors.append(fac)
        pred={a&~support}
        for fac in factors:pred={x|y for x in pred for y in fac}
        assert pred==set(f)
        counts[len(f)]+=1
    return n,len(F),dict(sorted(counts.items()))

def coefficient_check(m):
    w,G,ps=construct(m);n=len(w)
    opts=[]
    for groups in G:
        local=[]
        for a in product((-1,0,1),repeat=len(groups)):
            if sum(a):continue
            r=[0]*n
            for c,C in zip(a,groups):
                for k,s in C:r[k]+=c*s
            assert sum(x*y for x,y in zip(r,w))==0
            local.append((bool(any(a)),r))
        opts.append(local)
    for vals in product(*opts):
        active=[v[0] for v in vals]
        feasible=all(abs(sum(r[k] for _,r in vals))<=1 for k in range(n))
        assert feasible==all(not(active[v] and active[v+1]) for v in range(m-1))
    return len(w)

if __name__=='__main__':
    for m in range(1,4):print('exact',m,exact_check(m),flush=True)
    for m in range(4,8):print('coefficients',m,coefficient_check(m),flush=True)
