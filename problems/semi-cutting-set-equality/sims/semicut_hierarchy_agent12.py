#!/usr/bin/env python3
"""Exact diagnostics for hierarchical nearest-set realization and extremal counts.
Run alongside semicut_voronoi_agent12.py (Python 3, networkx).
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
from math import factorial, prod
import random
from semicut_voronoi_agent12 import distances, potential, norm, check, components


def realize(k, steps):
    """Step is (list of child terminal sets, list of prescribed nearest sets,
    tree edges indexed by child). Return exact integer-weight instance."""
    T=set(range(k)); V=set(T); E=[]; N={}; clusters={frozenset([t]) for t in T}
    for i,(children,nearest,tree) in enumerate(steps,1):
        children=list(map(frozenset,children)); assert len(set(children))==len(children)
        assert all(A in clusters for A in children)
        assert len(children)==len(tree)+1
        clusters.difference_update(children); clusters.add(frozenset().union(*children))
        L=(k+2)*i; ports=list(range(len(V),len(V)+len(children))); V.update(ports)
        for p,A,B in zip(ports,children,nearest):
            assert B and set(B)<=A; N[p]=set(B)
            E.extend((t,p,L+(t not in B),False) for t in sorted(A))
        E.extend((ports[u],ports[v],1,True) for u,v in tree)
    assert clusters=={frozenset(T)}
    return V,E,T,N


def verify(k,steps,rng,stats):
    V,E,T,N=realize(k,steps)
    H={t:distances(V,E,t,True) for t in T}
    G={t:distances(V,E,t) for t in T}
    assert all(G[a][b]<H[a][b] for a,b in combinations(T,2))
    d=norm(potential(V,E,T,rng),min(T))
    assert all(d[t]==0 for t in T)
    assert all({t for t in T if d[t]+H[t][p]==d[p]}==B for p,B in N.items())
    count=prod(len(N[a])*len(N[b]) for a,b,w,m in E if m)
    c=len(steps); assert count<=max_count(k-1,c)
    stats['realizations']+=1
    # Independent MST count via Kruskal + Matrix Tree (no cut enumeration).
    from semicut_voronoi_agent12 import bareiss
    import networkx as nx
    by=defaultdict(list)
    for a,b in combinations(T,2): by[G[a][b]].append((a,b))
    prev=[]; n_mst=1
    for w in sorted(by):
        cc=components(T,prev); idx={v:i for i,C in enumerate(cc) for v in C}
        graph=nx.MultiGraph(); graph.add_nodes_from(range(len(cc)))
        graph.add_edges_from((idx[a],idx[b]) for a,b in by[w] if idx[a]!=idx[b])
        for C in nx.connected_components(graph):
            if len(C)==1: continue
            ix={v:i for i,v in enumerate(sorted(C))}; lap=[[0]*len(ix) for _ in ix]
            for a,b in graph.subgraph(C).edges():
                i,j=ix[a],ix[b]; lap[i][i]+=1; lap[j][j]+=1; lap[i][j]-=1; lap[j][i]-=1
            n_mst*=bareiss([row[:-1] for row in lap[:-1]])
        prev.extend(by[w])
    assert n_mst==count
    stats['mst_counts']+=1
    return count


@lru_cache(None)
def max_count(m,c):
    if c==0: return int(m==0)
    if m<c: return 0
    return max(max_count(m-j,c-1)*(m-j+1)**j for j in range(1,m-c+2))


def maximizer(m,c):
    if c==0: return []
    j=max(range(1,m-c+2),key=lambda j:max_count(m-j,c-1)*(m-j+1)**j)
    return maximizer(m-j,c-1)+[j]


def comb(ms):
    s=1; steps=[]
    for m in ms:
        children=[set(range(s))]+[{j} for j in range(s,s+m)]
        steps.append((children,children,[(0,j) for j in range(1,m+1)])); s+=m
    return steps


def random_steps(k,rng):
    clusters=[{i} for i in range(k)]; steps=[]
    while len(clusters)>1:
        r=rng.randint(2,len(clusters)); children=rng.sample(clusters,r)
        nearest=[set(rng.sample(sorted(A),rng.randint(1,len(A)))) for A in children]
        order=list(range(r)); rng.shuffle(order)
        tree=[(order[i],rng.choice(order[:i])) for i in range(1,r)]
        steps.append((children,nearest,tree))
        clusters=[A for A in clusters if A not in children]+[set().union(*children)]
    return steps


@lru_cache(None)
def integer_partitions(n,maxpart=None):
    if n==0: return ((),)
    if maxpart is None: maxpart=n
    return tuple((j,)+p for j in range(1,min(n,maxpart)+1) for p in integer_partitions(n-j,j))


@lru_cache(None)
def unrestricted_hierarchy(k,c):
    """Independent exhaustive DP over all arities and child size/count splits.
    Sort sizes; best tree on each merge is a star at largest child.
    """
    if k==1: return int(c==0)
    if c<1 or c>k-1: return 0
    best=0
    for sizes in integer_partitions(k):
        if len(sizes)<2: continue
        m=len(sizes)-1
        merge=max(sizes)**(m-1)*prod(sizes)
        def alloc(i,left,val):
            nonlocal best
            if i==len(sizes):
                if left==0: best=max(best,val*merge)
                return
            for a in range(min(left,sizes[i]-1)+1):
                v=unrestricted_hierarchy(sizes[i],a)
                if v: alloc(i+1,left-a,val*v)
        alloc(0,c-1,1)
    return best


def main():
    rng=random.Random(12122026); stats=defaultdict(int)
    for k in range(2,16):
        for c in range(1,k):
            assert unrestricted_hierarchy(k,c)==max_count(k-1,c)
            stats['extremal_dp']+=1
            ms=maximizer(k-1,c)
            assert ms==sorted(ms)
            assert verify(k,comb(ms),rng,stats)==max_count(k-1,c)
        assert max_count(k-1,k-1)==factorial(k-1)
        assert all(max_count(k-1,c)<max_count(k-1,c+1) for c in range(1,k-1))
    for _ in range(3000):
        k=rng.randrange(2,15); verify(k,random_steps(k,rng),rng,stats)
    print(dict(stats))
    for k in range(2,11): print(k,[max_count(k-1,c) for c in range(1,k)])

if __name__=='__main__': main()
