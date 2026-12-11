"""Finite diagnostics for the slice and forest lemmas, not proof substitutes."""
from itertools import product,combinations
from functools import lru_cache
from heapq import heappop,heappush
import random
rng=random.Random(5203)

def div(a,b):return all(x<=y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def unit(n,i,k=1):return tuple(k if i==j else 0 for j in range(n))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def order(gens):
    @lru_cache(None)
    def go(a):
        return max([0]+[1+go(sub(a,g)) for g in gens if div(g,a)])
    return go

forests=0
for _ in range(500):
    n=rng.randrange(2,9)
    edges=[(rng.randrange(1,7),i,j) for i,j in combinations(range(n),2) if rng.random()<.45]
    par=list(range(n))
    def root(i):
        while par[i]!=i:i=par[i]
        return i
    cost=0
    for w,i,j in sorted(edges):
        a,b=root(i),root(j)
        if a!=b:par[a]=b;cost+=w
    dist={0:0};heap=[(0,0)]
    while heap:
        d,p=heappop(heap)
        if d!=dist[p]:continue
        for w,i,j in edges:
            q=p^(1<<i)^(1<<j)
            if d+w<dist.get(q,10**9):
                dist[q]=d+w;heappush(heap,(d+w,q))
    assert cost<=4*max(dist.values())
    assert len(dist)==2**(n-len({root(i) for i in range(n)}))
    forests+=1

slices=0
for _ in range(12):
    n=5;ell=3
    Q=[unit(n,i,2) for i in range(ell)]
    Q += [add(unit(n,i),unit(n,j)) for i,j in combinations(range(n),2) if rng.random()<.2]
    G=[]
    for i,j in combinations(range(ell),2):
        if rng.random()<.65:
            g=add(add(unit(n,i),unit(n,j)),unit(n,rng.randrange(2,n),rng.randrange(1,3)))
            if not any(div(q,g) for q in Q) and all(g[t]<=1 for t in range(ell)):G.append(g)
    gens=Q+G;ordJ=order(tuple(gens))
    for R in [r for s in range(1,ell+1) for r in combinations(range(ell),s)]:
        x=tuple(int(i in R) for i in range(n))
        if ordJ(x):continue
        for k in range(1,4):
            pad=add(x,unit(n,R[0],2*(k-1)))
            for a,b in product(range(4),repeat=2):
                y=(0,0,0,a,b)
                assert (ordJ(add(pad,y))>=k)==(ordJ(add(x,y))>=1)
                slices+=1

resets=0
for _ in range(8):
    n=3;G=[(2,0,0),(0,2,0),(1,1,rng.randrange(1,4))]
    if rng.random()<.5:G.append((0,0,2))
    H=[(0,)+g for g in G]+[unit(n+1,0,2)]+[add(unit(n+1,0),unit(n+1,i+1)) for i in range(n)]
    ordH=order(tuple(H))
    @lru_cache(None)
    def padded(y,k,a):
        if k==0:return sum(y)>=a
        return any(div(g,y) and padded(sub(y,g),k-1,a) for g in G)
    for k in range(1,4):
        for a in range(2*k+1):
            for y in product(range(4),repeat=n):
                expect=(sum(y)>=2*k-a) if a>=k else padded(y,k-a,a)
                assert (ordH((a,)+y)>=k)==expect
                resets+=1
print(f'PASS: {forests} weighted parity/MST cases, {slices} padded-slice identities, {resets} universal-loop slice identities (seed 5203)')
