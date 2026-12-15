#!/usr/bin/env python3
"""Finite independent graph-cell regression for critical-half stability.
Maximum classifications and no-minority bounds are integer/rational exact.
For mixed minority factors use a conservative integral tie constant.
"""
from itertools import product
from functools import lru_cache
from fractions import Fraction as F
from math import prod
import random

@lru_cache(None)
def graph(shape):
    V=tuple(product(*(range(t) for t in shape)))
    N=tuple(sum(1<<j for j,y in enumerate(V) if all(a!=b for a,b in zip(x,y))) for x in V)
    return V,N

def bits(s):
    while s:
        q=s&-s; s^=q; yield q.bit_length()-1

@lru_cache(None)
def indsets(shape):
    V,N=graph(shape); ans=[]
    def rec(S,Q):
        ans.append(S)
        while Q:
            q=Q&-Q; Q^=q; i=q.bit_length()-1
            rec(S|q,Q&~N[i])
    rec(0,(1<<len(V))-1);return tuple(ans)

def check(parts):
    d=len(parts);shape=tuple(map(len,parts));V,N=graph(shape)
    totals=tuple(map(sum,parts));n=prod(totals);p=[F(w[0],s) for w,s in zip(parts,totals)]
    assert all(w[0]==max(w) for w in parts)
    P=[i for i in range(d) if p[i]>=F(1,2)];A=[i for i in P if p[i]>F(1,2)];C=[i for i in P if p[i]==F(1,2)];B=[i for i in range(d) if i not in P]
    if not P:return 0
    W=[prod(parts[i][v[i]] for i in range(d)) for v in V];pat=[sum((v[i]==0)<<j for j,i in enumerate(P)) for v in V]
    k=1<<len(P);full=k-1;pw=[sum(W[i] for i,t in enumerate(pat) if t==s) for s in range(k)]
    masks=[sum(1<<i for i,t in enumerate(pat) if t==s) for s in range(k)]
    adj=lambda s,t: not (s&t) and all((s|t)>>j&1 or shape[i]>=3 for j,i in enumerate(P))
    pairs=[(s,full^s) for s in range(k) if s<(full^s)]
    M=sum(max(pw[s],pw[t]) for s,t in pairs)
    sig=[F(abs(pw[s]-pw[t]),pw[s]+pw[t]) for s,t in pairs if pw[s]!=pw[t]];kap=min(sig,default=F(1))
    opts=[(s,) if pw[s]>pw[t] else (t,) if pw[t]>pw[s] else (s,t) for s,t in pairs]
    maxima=set()
    for X in product(*opts):
        if all(not adj(s,t) for s in X for t in X):maxima.add(sum(masks[s] for s in X))
    assert maxima
    K=F(1)
    for i in C:
        if len(parts[i])>=3:
            r=F(max(parts[i][1:]),sum(parts[i][1:]));K*=min(1,(1-r)/r)
    theta=1/(1+K)
    if not B:DB=F(1)
    else:
        import math
        pb=max(p[i] for i in B);c=math.log(float(1-pb))/math.log(float(pb))
        DB=F(math.ceil(1+2/(2**(1-c)-1))+1)
    D=DB if not C else DB*(1+2/K)
    bound=max(1/kap,D); count=0; observed=set()
    for S in indsets(shape):
        vals=[0]*k
        for i in bits(S):vals[pat[i]]+=W[i]
        total=sum(vals);assert total<=M
        if total==M:observed.add(S)
        selected=set();tie=[]
        for s,t in pairs:
            if pw[s]!=pw[t]:selected.add(s if pw[s]>pw[t] else t)
            elif not C:selected.add(s if vals[s]>=vals[t] else t)
            elif F(vals[s],pw[s])>theta:selected.add(s)
            elif F(vals[t],pw[t])>theta:selected.add(t)
            else:tie.append((s,t))
        assert all(not adj(s,t) for s in selected for t in selected)
        for s,t in tie:
            good=[q for q in (s,t) if not adj(q,q) and all(not adj(q,j) for j in selected)]
            assert good;selected.add(good[0])
        T=sum(masks[s] for s in selected);assert T in maxima
        distance=sum(W[i] for i in bits(S^T));assert distance<=bound*(M-total),(parts,S,T,distance,bound,M-total)
        count+=1
    assert observed==maxima,(parts,len(observed),len(maxima))
    return count

def main():
    rng=random.Random(149);opts=[(1,1),(2,1),(3,1),(2,1,1),(3,2,1),(4,3,1),(3,1,1),(4,1,1),(1,1,1),(2,2,1),(2,1,1,1)]
    cases=[]
    for d in (1,2):cases.extend(product(opts,repeat=d))
    for _ in range(60):cases.append(tuple(rng.choice(opts[:-1]) for _ in range(3)))
    cases.extend([((2,1,1),)*3,((4,3,1),)*3,((2,1),(2,1),(4,1)),((1,1),)*4,((2,1),(1,1),(1,1,1))])
    ncases=0;ns=0
    for p in cases:
        z=check(p)
        if z:ncases+=1;ns+=z
    print('PASS stability classification and rounding',ncases,'factor profiles',ns,'independent cell sets')
if __name__=='__main__':main()
