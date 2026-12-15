#!/usr/bin/env python3
"""Polynomial exact mixed-embedding width for a fixed separable lower endpoint.
width(p,t) is the largest implication SCC over all pairs of embeddings of p in t,
or zero if the occurrence is unique. No pair enumeration in width().
"""
from functools import lru_cache
from itertools import combinations
from collections import defaultdict
from separable_obstruction_dp23 import standard, cuts, root, contains, sep, down, literal_duplicate_bottoms
from separable_embedding_scc23 import mixed_components
import argparse, time

@lru_cache(None)
def mixed_width(p,t):
    if not p or len(p)==len(t):return 0
    sign,ch=root(t);bs=cuts(p,sign);k=len(bs)-1;s=len(ch)
    seg={(a,b):standard(p[bs[a]:bs[b]]) for a in range(k+1) for b in range(a,k+1)}
    fits=[{(a,b) for (a,b),q in seg.items() if contains(q,child)} for child in ch]
    pre=[{0}]
    for j in range(s):pre.append({b for a,b in fits[j] if a in pre[-1]})
    assert k in pre[-1],(p,t)
    suf=[set() for _ in range(s+1)];suf[s]={k}
    for j in reversed(range(s)):suf[j]={a for a,b in fits[j] if b in suf[j+1]}
    hosts=[0]*k;ans=0
    for j,child in enumerate(ch):
        diff=[0]*(k+1)
        for a,b in fits[j]:
            if a not in pre[j] or b not in suf[j+1]:continue
            # A local mixed SCC can be extended with a fixed outside allocation.
            ans=max(ans,mixed_width(seg[a,b],child))
            diff[a]+=1;diff[b]-=1
        active=0
        for i in range(k):
            active+=diff[i]
            if active:hosts[i]+=1
    for i,c in enumerate(hosts):
        if c>=2:ans=max(ans,bs[i+1]-bs[i])
    return ans

@lru_cache(None)
def literal_fixed_ranks(t):
    ans={}
    for u in down(t):
        for p in literal_duplicate_bottoms(u):ans[p]=max(ans.get(p,2),len(u)-len(p))
    return ans

def check(lo,hi,pair_hi):
    start=time.monotonic();grand=pairs=0
    for n in range(lo,hi+1):
        ct=0;hist=defaultdict(int)
        for t in sep(n):
            exact=literal_fixed_ranks(t)
            if n<=pair_hi:
                groups=defaultdict(list)
                for k in range(n+1):
                    for E in combinations(range(n),k):groups[standard(tuple(t[i] for i in E))].append(E)
            for p in down(t):
                w=mixed_width(p,t);hist[w]+=1;ct+=1
                assert max(2,w)==exact.get(p,2),(p,t,w,exact.get(p,2))
                if n<=pair_hi:
                    best=0
                    for E,F in combinations(groups[p],2):
                        best=max(best,max(map(len,mixed_components(p,t,E,F)),default=0));pairs+=1
                    assert w==best,(p,t,w,best)
        grand+=ct
        print(f'n={n} tops={len(sep(n))} intervals={ct} widths={dict(sorted(hist.items()))} cumulative={grand} explicit_pairs={pairs} elapsed={time.monotonic()-start:.3f}',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--lo',type=int,default=1);ap.add_argument('--hi',type=int,default=8);ap.add_argument('--pair-hi',type=int,default=7)
    a=ap.parse_args();check(a.lo,a.hi,a.pair_hi)
