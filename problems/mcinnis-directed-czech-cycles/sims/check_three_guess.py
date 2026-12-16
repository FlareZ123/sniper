"""Exact support-state test, independent of the three-guess theorem."""
from functools import lru_cache, reduce
from itertools import combinations, permutations
from operator import or_
import random

def formula(b,layers):
    m=(b+2)//3
    if any(3*h<b*d for h,d in layers):return False
    if b%3==0:return True
    tight=[i for i,(h,d) in enumerate(layers) if h<m*d]
    if not tight:return True
    if len(tight)>1:return False
    j=tight[0]; h,d=layers[j]
    rest=[p for i,p in enumerate(layers) if i!=j]
    if b%3==2:return all(H>=(m+2)*D for H,D in rest)
    if all(H>=(m+2)*D for H,D in rest):return True
    if 2*h>=(2*m-1)*d and all(H>=(m+1)*D for H,D in rest):return True
    soft=[i for i,(H,D) in enumerate(rest) if H<(m+1)*D]
    return (3*h>=(3*m-1)*d and len(soft)==1 and
            2*rest[soft[0]][0]>=(2*m+1)*rest[soft[0]][1] and
            all(i==soft[0] or H>=(m+2)*D for i,(H,D) in enumerate(rest)))

@lru_cache(None)
def antichains(b):
    masks=[sum(1<<j for j in c) for k in (1,2,3) for c in combinations(range(b),k)]
    compat={m:tuple(n for n in masks if m&n!=m and m&n!=n) for m in masks}
    out=[]
    def go(S,rem,union):
        if union==(1<<b)-1:out.append(S)
        for i,m in enumerate(rem):go(S+(m,),tuple(n for n in rem[i+1:] if n in compat[m]),union|m)
    go((),tuple(masks),0)
    out.sort(key=lambda t:(len(t),t))
    return tuple(out)

@lru_cache(None)
def stock(masks,dem):
    if not any(dem):return 0
    i=max(range(len(dem)),key=dem.__getitem__)
    return 1+min((stock(masks,tuple(max(0,d-((m>>j)&1)) for j,d in enumerate(dem))) for m in masks if m>>i&1),default=10**6)

@lru_cache(None)
def perm_maps(b):
    return tuple(tuple(sum(1<<p[j] for j in range(b) if s>>j&1) for s in range(1<<b)) for p in permutations(range(b)))

@lru_cache(None)
def canonical(b,S):
    return min(tuple(sorted(p[s] for s in S)) for p in perm_maps(b))

@lru_cache(None)
def reduced_states(b):
    return tuple(sorted({canonical(b,s) for s in antichains(b)}, key=lambda s:(len(s),s)))

@lru_cache(None)
def transitions(b,S,h,d):
    out=set()
    for T in antichains(b):
        if len(T)>h:break
        masks=tuple(sum(1<<j for j,s in enumerate(S) if s&t==s) for t in T)
        if reduce(or_,masks,0)!=(1<<len(S))-1:continue
        r=tuple(max(0,d-sum(m>>i&1 for m in masks)) for i in range(len(S)))
        if len(T)+stock(tuple(sorted(set(masks)-{0})),r)<=h:out.add(canonical(b,T))
    return frozenset(out)

def solve(b,layers):
    state={tuple(1<<j for j in range(b))}
    for h,d in layers:
        state={T for S in state for T in transitions(b,S,h,d)}
        if not state:return False
    return bool(state)

def main():
    rng=random.Random(20261209)
    for b in (4,5):
        print('b',b,'states',len(antichains(b)),'orbits',len(reduced_states(b)),flush=True)
        m=(b+2)//3
        test=[]
        for d in range(1,7):
            hs=range(max(d+1,(b*d+2)//3-1), (m+2)*d+2)
            test.extend([((h,d),) for h in hs])
        for _ in range(300):
            layers=[]
            for i in range(rng.randrange(2,7)):
                d=rng.randrange(1,7)
                cuts=[(b*d+2)//3,m*d,(2*m-1)*d//2,(3*m-1)*d//3,(2*m+1)*d//2,(m+1)*d,(m+2)*d]
                h=max(d+1,rng.choice(cuts)+rng.randrange(-1,2))
                layers.append((h,d))
            test.append(tuple(layers))
        for idx,layers in enumerate(test):
            got=solve(b,layers);want=formula(b,layers)
            assert got==want,(b,layers,got,want)
            if idx%100==99:print('checked',idx+1,'cache',transitions.cache_info(),flush=True)
        print('PASS',b,len(test),flush=True)

if __name__=='__main__':main()
