#!/usr/bin/env python3
"""Exact small-gap synchronization diagnostic for the pure-core witness."""
from collections import Counter,defaultdict
from math import factorial as f
from spatial_large_word68 import allA

def intervals(A):
    ep={j+d:(j,d) for j,o,e in A for d in (o,e)};left={}
    for b,(j,d) in sorted(ep.items()):left[b]=min([j]+[left[k] for k in range(j,b)])
    return ep,left

def exact_layouts(A,word):
    ep,left=intervals(A);L=[b for b,(j,d) in ep.items() if d>=2];m=len(L);assert len(word)==m
    partner={b:next((c for c in L if c!=b and ep[c][0]==ep[b][0]),None) for b in L}
    def rec(rem,order):
        if not rem:yield tuple(order);return
        for b in rem:
            j,d=ep[b]
            if d!=word[len(order)] or any(left[c]<=b<c for c in rem):continue
            if any(p is not None and c not in rem and p in rem and ep[c][0]>j for c,p in partner.items()):continue
            yield from rec(rem-{b},order+[b])
    yield from rec(set(L),[])

def small_profile(A,layout,d):
    ep,left=intervals(A);S=tuple(b for b,(j,x) in ep.items() if x==d);m=len(layout)
    low={b:max([0]+[k+1 for k,c in enumerate(layout) if left[c]<=b<c]) for b in S}
    high={b:min([m]+[k for k,c in enumerate(layout) if left[b]<=c<b]) for b in S}
    # If the mate is large, this small event is its close. Any later
    # lower-label large event must wait for that close.
    for b in S:
        j=ep[b][0];mate=next((k for k,c in enumerate(layout) if ep[c][0]==j),None)
        if mate is not None:
            low[b]=max(low[b],mate+1)
            high[b]=min([high[b]]+[k for k,c in enumerate(layout) if k>mate and ep[c][0]<j])
    # A pending pair with both events large forbids small lower labels in
    # every intermediate gap.
    forbid={b:set() for b in S}
    for b in S:
        j=ep[b][0]
        for k,c in enumerate(layout):
            if ep[c][0]<=j:continue
            for h in range(k+1,len(layout)):
                if ep[layout[h]][0]==ep[c][0]:forbid[b].update(range(k+1,h+1))
    pred={b:{c for c in S if left[c]<=b<c} for b in S}
    G=Counter()
    def rec(rem,prev,gaps):
        if not rem:G[tuple(gaps)]+=1;return
        for b in rem:
            if pred[b]&rem:continue
            for g in range(max(prev,low[b]),high[b]+1):
                if g in forbid[b]:continue
                gaps[g]+=1;rec(rem-{b},g,gaps);gaps[g]-=1
    rec(set(S),0,[0]*(m+1));return G

def certify(js,key,word):
    As=[A for A in allA(js) if tuple(sorted(d for j,o,e in A for d in (o,e)))==key]
    D=defaultdict(int);num=0
    for A in As:
        for l in exact_layouts(A,word):
            num+=1;G0=small_profile(A,l,0);G1=small_profile(A,l,1)
            for x,a in G0.items():
                for y,b in G1.items():D[x,y]+=min(a,b)
    print('assignments',len(As),'large layouts',num,'gap pairs',len(D),'max',max(D.values(),default=0),'argmax',max(D,key=D.get) if D else None)
    return max(D.values(),default=0)

if __name__=='__main__':
    js=(0,1,2,4,7,8,9)
    key=(0,0,0,0,0,1,1,1,1,1,3,4,5,12);word=(12,5,4,3)
    assert certify(js,key,word)==120
