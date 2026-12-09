from itertools import product
from fractions import Fraction
from math import factorial
from collections import Counter, defaultdict
import heapq

def moments(n):
    p={(0,0):Fraction(1)}
    for _ in range(n):
        q=defaultdict(Fraction)
        for (h,d),w in p.items():
            for k in range(h+2):
                q[k,d+h]+=w/Fraction(factorial(h-k+1))
        p=q
    return {d:v*factorial(n) for (h,d),v in p.items() if h==0}

def trees(n):
    if n==0: return {0:1}
    N=n+1; out=Counter()
    for seq in product(range(N), repeat=N-2):
        degree=[1]*N
        for x in seq: degree[x]+=1
        heap=[i for i in range(N) if degree[i]==1]; heapq.heapify(heap)
        adj=[[] for i in range(N)]
        for v in seq:
            u=heapq.heappop(heap)
            adj[u].append(v); adj[v].append(u); degree[v]-=1
            if degree[v]==1: heapq.heappush(heap,v)
        u,v=heap; adj[u].append(v); adj[v].append(u)
        inv=0; stack=[(0,-1,())]
        while stack:
            u,p,anc=stack.pop(); inv+=sum(a>u for a in anc)
            stack.extend((v,u,anc+(u,)) for v in adj[u] if v!=p)
        out[inv]+=1
    return dict(out)

if __name__=="__main__":
    for n in range(7):
        a,b=moments(n),trees(n)
        assert a==b,(n,a,b)
        print(n, sum(a.values()), dict(sorted(a.items())))
