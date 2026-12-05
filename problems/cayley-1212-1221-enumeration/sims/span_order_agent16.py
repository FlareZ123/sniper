#!/usr/bin/env python3
"""Independent checks of regular primitive hardness lift and near-proper XP DP."""
from itertools import permutations
from functools import lru_cache
from collections import defaultdict
from math import comb

def arcs(word, m):
    p = [[] for _ in range(max(word, default=-1)+1)]
    for i, x in enumerate(word): p[x].append(i)
    return tuple(sum(1<<j for j,b in enumerate(p) if j!=i and sum(a[0]<q<a[-1] for q in b)>=m) for i,a in enumerate(p))

def exact(g):
    n=len(g)
    @lru_cache(None)
    def f(s):
        if not s: return 1
        return sum(f(s^(1<<v)) for v in range(n) if s>>v&1 and not g[v]&s)
    return f((1<<n)-1)

def lift(L,R,m):
    k=len(L)
    return tuple(L)*(m-1)+tuple([k,k+1]*m)+tuple(reversed(R))

def xp(g, core, exc):
    d=len(exc); z=(0,)*(d+1); total=0
    for order in permutations(exc):
        rank={v:i for i,v in enumerate(order)}
        if any(g[v]>>w&1 and rank[v]>=rank[w] for v in order for w in order): continue
        lo=[];hi=[]
        for v in core:
            lo.append(max([0]+[rank[w]+1 for w in order if g[w]>>v&1]))
            hi.append(min([d]+[rank[w] for w in order if g[v]>>w&1]))
        @lru_cache(None)
        def f(a,b):
            if a>b: return {z:1}
            out=defaultdict(int); mask=sum(1<<core[i] for i in range(a,b+1))
            for i in range(a,b+1):
                if g[core[i]]&mask:continue
                for l,L in f(a,i-1).items():
                    for r,R in f(i+1,b).items():
                        s=tuple(x+y for x,y in zip(l,r))
                        ways=L*R
                        for x,y in zip(l,r):ways*=comb(x+y,x)
                        last=max((j for j,x in enumerate(s) if x),default=0)
                        for j in range(max(last,lo[i]),hi[i]+1):
                            t=list(s);t[j]+=1;out[tuple(t)]+=ways
            return dict(out)
        total+=sum(f(0,len(core)-1).values())
    return total

def rg(n):
    if n==0: yield ();return
    def rec(w,k):
        if len(w)==n: yield w;return
        for x in range(k+1):yield from rec(w+(x,),max(k,x+1))
    yield from rec((0,),1)

def check():
    lifts=0
    for k in range(2,7):
        L=tuple(range(k))
        for R in permutations(L):
            r={x:i for i,x in enumerate(R)}
            p=tuple(sum(1<<j for j in range(i+1,k) if r[i]<r[j]) for i in range(k))
            for m in range(2,6):
                w=lift(L,R,m); g=arcs(w,m)
                assert all(a!=b for a,b in zip(w,w[1:]))
                assert g==tuple(x|(3<<k) for x in p)+(0,0)
                assert exact(g)==2*exact(p)
                lifts+=1
    count=0
    for n in range(1,9):
        for w in rg(n):
            k=max(w)+1; starts=[w.index(i) for i in range(k)]; ends=[len(w)-1-w[::-1].index(i) for i in range(k)]
            core=[i for i in range(k) if starts[i]<ends[i] and not any(starts[j]<starts[i] and ends[i]<ends[j] for j in range(k))]
            core.sort(key=lambda i:starts[i]); exc=[i for i in range(k) if i not in core]
            singles=[i for i in exc if starts[i]==ends[i]]
            exc=[i for i in exc if i not in singles]
            for m in (2,3):
                g=arcs(w,m); e=exact(g); val=xp(g,core,exc)
                for j in range(k-len(singles)+1,k+1):val*=j
                assert e==val,(w,m,e,val,core,exc)
                count+=1
    print('PASS regular primitive lifts',lifts,'near-proper exact comparisons',count)
if __name__=='__main__':check()
