"""Finite corroboration for t3-lower-clique-palette-splitting-handoff.md.
Requires Python 3 and NetworkX 3.x. No random graph or list evidence is used as proof.
"""
from itertools import combinations, product
import networkx as nx
from random import Random
rng=Random(20261130)

def turan(n,h):
    a,b=divmod(n,h); sizes=[a+1]*b+[a]*(h-b)
    return (n*n-sum(x*x for x in sizes))//2

def partition(g,p):
    n=len(g); c=[-1]*n
    def dfs(v,used):
        if v==n:return tuple(c)
        for i in range(min(used+1,p)):
            if all(c[w]!=i for w in g[v]):
                c[v]=i
                z=dfs(v+1,max(used,i+1))
                if z is not None:return z
                c[v]=-1
        return None
    return dfs(0,0)

def admissible(g,L,h):
    if any(len(L[u])==len(L[v])==1 and L[u]==L[v] for u,v in g.edges):return False
    for X in combinations(g,h+1):
        if any(not g.has_edge(u,v) and L[u]&L[v] for u,v in combinations(X,2)):continue
        if any(not any(g.has_edge(u,v) for u,v in combinations(Y,2)) for Y in combinations(X,3)):continue
        return False
    return True

def verify(g,c,Q,L,h,r):
    n=len(g); p=len(Q); parts=[[v for v in g if c[v]==i] for i in range(p)]
    missing=[(u,v) for u,v in combinations(g,2) if c[u]!=c[v] and not g.has_edge(u,v)]
    W={v if u in Q else u for u,v in missing}
    assert not set(Q)&W
    groups=[sorted({next(iter(L[v])) for v in A if v not in W and len(L[v])==1}) for A in parts]
    s=sum(len(A)>=2 for A in groups); assert p+s<=h
    palettes=[A[:2] for A in groups]
    used={x for A in palettes for x in A}; assert len(used)==sum(map(len,palettes))
    unused=iter(sorted(set(range(r))-used))
    for A in palettes:
        if not A:A.append(next(unused))
    colors=[next(iter(L[v])) if len(L[v])==1 and next(iter(L[v])) in palettes[c[v]] else palettes[c[v]][0] for v in g]
    assert all(colors[u]!=colors[v] for u,v in g.edges)
    D=sum(len(A)-1 for A in L); delta=turan(n,h)-g.number_of_edges()
    cost=sum(colors[v] not in L[v] for v in g)
    assert cost<=D+delta-s
    return s,cost

count=0; split=0; strict=0; graphs=0; lower=0; maxsplit=0
for g in nx.graph_atlas_g():
    n=len(g)
    if not 2<=n<=7:continue
    p=max(map(len,nx.find_cliques(g)))
    if p>4:continue
    c=partition(g,p)
    if c is None:continue
    Q=next(tuple(X) for X in nx.find_cliques(g) if len(X)==p)
    graphs+=1
    for h in range(p,min(4,n-1)+1):
        r=max(3,h)
        if n<=5:
            options=[tuple(frozenset([x]) for x in A) for A in product(range(r),repeat=n)]
        else:
            options=[]
        for _ in range(100):
            options.append(tuple(frozenset(rng.sample(range(r),rng.choice([1,1,1,2,r]))) for _ in g))
        for L in options:
            if not admissible(g,L,h):continue
            s,cost=verify(g,c,Q,L,h,r); count+=1; split+=s>0; lower+=p<h; maxsplit=max(maxsplit,s)
            strict+=cost<sum(len(A)-1 for A in L)+turan(n,h)-g.number_of_edges()
print(dict(graphs=graphs,admissible_cases=count,lower_clique_cases=lower,mixed_cases=split,strict_cases=strict,max_mixed_parts=maxsplit))
