"""Exact small-instance check for opened directed cycles (no dependencies)."""
from itertools import combinations, product
from functools import lru_cache
import random

def subsets(n,k):
    return [sum(1<<j for j in c) for c in combinations(range(n),k)]

@lru_cache(None)
def successors(labels,h,d,k):
    """Literal enumeration of every outregular wrong-edge matrix."""
    choices=subsets(h,d)
    results=set()
    for edges in product(choices,repeat=len(labels)):
        out=[0]*h
        for label,edge in zip(labels,edges):
            for i in range(h):
                if edge>>i&1: out[i]|=label
        if max(map(int.bit_count,out))<=k:
            results.add(tuple(sorted(out)))
    return frozenset(results)

def literal(b,k,layers):
    states={tuple(1<<i for i in range(b))}
    for h,d in layers:
        states={z for st in states for z in successors(st,h,d,k)}
        if not states:return False
    return bool(states)

def formula(b,k,layers):
    if k==1:return all(h>=b*d for h,d in layers)
    assert k==2
    if b%2==0:return all(2*h>=b*d for h,d in layers)
    m=(b+1)//2
    if any(2*h<b*d for h,d in layers):return False
    tight=[i for i,(h,d) in enumerate(layers) if h<m*d]
    return not tight or (len(tight)==1 and all(i==tight[0] or h>=(m+1)*d for i,(h,d) in enumerate(layers)))

@lru_cache(None)
def graph_states(b):
    E=subsets(b,2)
    out=[]
    for e in range(1<<len(E)):
        pairs=[E[j] for j in range(len(E)) if e>>j&1]
        union=0
        for p in pairs:union|=p
        singles=[1<<i for i in range(b) if not union>>i&1]
        out.append(tuple(pairs+singles))
    return tuple(out)

@lru_cache(None)
def stock(masks,dem):
    """Unlimited integer multicover with unit cost, exact recurrence."""
    if not any(dem):return 0
    i=max(range(len(dem)),key=dem.__getitem__)
    options=[m for m in masks if m>>i&1]
    if not options:return 10**9
    return 1+min(stock(masks,tuple(max(0,d-((m>>j)&1)) for j,d in enumerate(dem))) for m in options)

@lru_cache(None)
def transitions(b,prev,h,d):
    gs=graph_states(b);ans=[];old=gs[prev]
    for nxt,new in enumerate(gs):
        if prev&nxt!=prev or len(new)>h:continue
        masks=tuple(sum(1<<j for j,s in enumerate(old) if s&t==s) for t in new)
        remaining=tuple(max(0,d-sum(m>>i&1 for m in masks)) for i in range(len(old)))
        if len(new)+stock(tuple(sorted(set(masks)-{0})),remaining)<=h:ans.append(nxt)
    return tuple(ans)

def pair_dp(b,layers):
    states={0}
    for h,d in layers:
        states={z for s in states for z in transitions(b,s,h,d)}
        if not states:return False
    return bool(states)

def main():
    count=0
    for b in (2,3,4):
      for k in (1,2):
       if k>=b:continue
       profiles=[(h,d) for h in range(2,5) for d in range(1,h)]
       for length in (1,2,3):
        for layers in product(profiles,repeat=length):
            assert literal(b,k,layers)==formula(b,k,layers),(b,k,layers)
            count+=1
    print('literal PASS',count,flush=True)
    rng=random.Random(2026120904);count=0
    for b in (3,4,5):
        for _ in range(700):
            layers=[]
            for i in range(rng.randrange(1,7)):
                d=rng.randrange(1,6)
                h=max(d+1, (b*d+1)//2+rng.randrange(-2,2*d+1))
                layers.append((h,d))
            assert pair_dp(b,tuple(layers))==formula(b,2,layers),(b,layers)
            count+=1
        print('pair DP PASS through b=',b,'cumulative',count,flush=True)
if __name__=='__main__':main()
