"""Exact fractional dual closure and bounded integer threshold (Agent 10)."""
from fractions import Fraction
from itertools import product
import random
import networkx as nx


def lower(adj, c, d):
    """Connected decreasing umbrella order; source n-1 can reach all vertices."""
    n = len(c)
    q = n-1
    S, T = 'source', 'sink'
    L = n-1
    powers = [1 << i for i in range(2*L+1)]  # common denominator 2**L
    weights = {(v,j):(d[v]-c[v])*(p-(powers[j-1] if j else 0))
               for v in range(n) for j,p in enumerate(powers)}
    M = 1+sum(abs(w) for w in weights.values())
    graph = nx.DiGraph()
    graph.add_nodes_from([S,T,*weights])
    for (v,j),w in weights.items():
        if w>0: graph.add_edge(S,(v,j),capacity=w)
        if w<0: graph.add_edge((v,j),T,capacity=-w)
        if j: graph.add_edge((v,j),(v,j-1),capacity=M)
        if v==q and j>L: graph.add_edge((v,j),T,capacity=M)
    for u,v in adj:
        for j in range(len(powers)):
            graph.add_edge((v,j),(u,max(0,j-1)),capacity=M)
    cut,_=nx.minimum_cut(graph,S,T,flow_func=nx.algorithms.flow.edmonds_karp)
    return Fraction(sum(max(0,w) for w in weights.values())-cut,1<<L)


def sweep(adj,c,d,p):
    c=list(c); c[-1]+=p
    for v in range(len(c)-1,-1,-1):
        if c[v]<d[v]: return False
        z=(c[v]-d[v])//2
        ns=sorted((w for u,w in adj if u==v),reverse=True)
        for w in ns:
            b=min(z,d[w]-c[w] if d[w]>c[w] else (c[w]-d[w])%2)
            c[w]+=b; z-=b
        if ns: c[ns[-1]]+=z
    return True


def threshold(adj,c,d,cap):
    f=lower(adj,c,d)
    lo=(f.numerator+f.denominator-1)//f.denominator
    hi=min(cap,lo+len(adj)*(1<<(len(c)-1)))
    if lo>hi or not sweep(adj,c,d,hi): return None
    while lo<hi:
        mid=(lo+hi)//2
        if sweep(adj,c,d,mid): hi=mid
        else: lo=mid+1
    return lo


def brute_dual(adj,c,d):
    n=len(c); L=n-1; denom=1<<L
    choices=[0]+[1<<i for i in range(2*L+1)]
    best=0
    for y in product(choices,repeat=n):
        if y[-1]>denom or any(y[v]>2*y[u] for u,v in adj): continue
        best=max(best,sum((d[i]-c[i])*y[i] for i in range(n)))
    return Fraction(best,denom)


def graphs(n):
    def go(a):
        i=len(a)
        if i==n:
            yield [(j,i) for i in range(n) for j in range(i+1,a[i]+1)]
            return
        for r in range(max(min(n-1,i+1),a[-1] if a else 0),n):
            yield from go(a+[r])
    return list(go([]))


def direct(adj,c,d,cap):
    if not sweep(adj,c,d,cap): return None
    l,h=0,cap
    while l<h:
        m=(l+h)//2
        if sweep(adj,c,d,m):h=m
        else:l=m+1
    return l


if __name__=='__main__':
    rng=random.Random(107348); nd=nt=0
    for n in range(1,8):
        gs=graphs(n)
        for _ in range(50):
            adj=rng.choice(gs)
            c=[rng.randrange(8) for _ in range(n)]
            d=[rng.randrange(8) for _ in range(n)]
            if n<=4:
                assert lower(adj,c,d)==brute_dual(adj,c,d); nd+=1
            cap=rng.randrange(2000)
            assert threshold(adj,c,d,cap)==direct(adj,c,d,cap); nt+=1
        for _ in range(25):
            adj=rng.choice(gs); c=[rng.randrange(10**100) for _ in range(n)]
            d=[rng.randrange(10**100) for _ in range(n)]; cap=rng.randrange(10**103)
            assert threshold(adj,c,d,cap)==direct(adj,c,d,cap); nt+=1
    print('exact enumerated dual tests',nd,'integer threshold tests',nt,'PASS')
