#!/usr/bin/env python3
"""Exact graph-level reduction, and six-slot symmetry orbit verification.
Requires Python 3.10+ and networkx. No random choices.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from functools import lru_cache
import networkx as nx

N, M, DELTA = 20, 13, 3

def parts(n, k, cap=4):
    if k == 0:
        if n == 0:
            yield ()
        return
    for a in range(min(cap, n), (n+k-1)//k-1, -1):
        for p in parts(n-a, k-1, a):
            yield (a,) + p

def skeletons():
    # Fix a high edge 0--1; a,b exclusive neighbors, c common neighbors.
    for a in range(DELTA):
        for b in range(a+1):
            for c in range(DELTA-max(a,b)):
                t = a+b+c
                for p in parts(N-2-t, 8):
                    es = [(0,1)] + [(0,i) for i in range(2,2+a+c)]
                    es += [(1,i) for i in range(2+a,2+t)]
                    j = 2+t
                    for k in p:
                        es += list(combinations(range(j,j+k),2))
                        j += k
                    if len(es) > M:
                        continue
                    deg = Counter(v for e in es for v in e)
                    opts = [e for e in combinations(range(2,N),2)
                            if e not in es and all(deg[v]<DELTA for v in e)]
                    for extra in combinations(opts,M-len(es)):
                        d = deg + Counter(v for e in extra for v in e)
                        if max(d.values()) <= DELTA:
                            g = nx.Graph()
                            g.add_nodes_from(range(N))
                            g.add_edges_from(es + list(extra))
                            yield g

def cover_number(g, e):
    non = set(g)-set(e)-set(g[e[0]])-set(g[e[1]])
    def comp(c):
        vs = sorted(c)
        n = len(vs)
        adj = [sum(1<<j for j,v in enumerate(vs) if g.has_edge(u,v)) for u in vs]
        @lru_cache(None)
        def f(s):
            if not s:
                return 0
            v = (s&-s).bit_length()-1
            r = s^(1<<v)
            ne = adj[v]&r
            best = 1+f(r)
            t = ne
            while t:
                if all((t^(1<<i))&~adj[i]==0 for i in range(n) if t>>i&1):
                    best = min(best, 1+f(r^t))
                t = (t-1)&ne
            return best
        return f((1<<n)-1)
    return sum(comp(c) for c in nx.connected_components(g.subgraph(non)))

def feasible(g):
    es = sorted(tuple(sorted(e)) for e in g.edges)
    idx = {e:i for i,e in enumerate(es)}
    elig = 0
    low = [0]*M
    for i,(u,v) in enumerate(es):
        # Isolated high edges were separately excluded by matrix search.
        if g.degree(u)==g.degree(v)==1 or cover_number(g,(u,v))>8:
            continue
        elig |= 1<<i
        for a,b in [(u,v),(v,u)]:
            for w in set(g[a])-{b}-set(g[b]):
                low[i] |= 1<<idx[tuple(sorted((a,w)))]
    tris = []
    for a,b,c in combinations(range(N),3):
        if g.has_edge(a,b) and g.has_edge(a,c) and g.has_edge(b,c):
            tris.append(sum(1<<idx[e] for e in [(a,b),(a,c),(b,c)]))
    h = elig
    while h:
        if h.bit_count()>=2:
            l=0
            for i in range(M):
                if h>>i&1:
                    l |= low[i]
            if not h&l and not any((t&h).bit_count()>=2 and t&l for t in tris):
                pair = 3*M+4*h.bit_count()-2*l.bit_count()
                tri = 3*sum((t&h).bit_count()>=2 for t in tris)
                if pair-(3*tri+3)//4 >= 45:
                    yield h,l
        h = (h-1)&elig

def graph_certificate():
    buckets = defaultdict(list)
    raw=unlabeled=0
    survivors=[]
    for g in skeletons():
        raw+=1
        key=nx.weisfeiler_lehman_graph_hash(g)
        if any(nx.is_isomorphic(g,h) for h in buckets[key]):
            continue
        buckets[key].append(g)
        unlabeled+=1
        labels=list(feasible(g))
        if labels:
            survivors.append((g,labels))
    expected=[nx.disjoint_union_all([nx.complete_graph(3)]*2+[nx.complete_graph(2)]*7),
              nx.disjoint_union_all([nx.cycle_graph(6)]+[nx.complete_graph(2)]*7)]
    assert raw==43367 and unlabeled==156
    assert len(survivors)==2
    for h in expected:
        assert sum(nx.is_isomorphic(g,h) for g,_ in survivors)==1
    cycle,labels=next((g,ls) for g,ls in survivors if nx.is_isomorphic(g,expected[1]))
    es=sorted(tuple(sorted(e)) for e in cycle.edges)
    assert len(labels)==2
    for h,l in labels:
        assert h.bit_count()==l.bit_count()==3
        assert all(cycle.degree(es[i][0])==cycle.degree(es[i][1])==2 for i in range(M) if (h|l)>>i&1)
    print('graph census:',raw,'skeletons,',unlabeled,'isomorphism classes; two survivors, alternating C6 labels')

def xor_image(cols,z):
    return (cols[0] if z&1 else 0)^(cols[1] if z&2 else 0)^(cols[2] if z&4 else 0)

def slot_orbits():
    # Output GL(3,2) fixing u=1, and all GL(2,2) permutations of ker(l)-0.
    gp=[tuple(xor_image((1,b,c),z)-2 for z in range(2,8))
        for b,c in product(range(1,8),repeat=2)
        if len({xor_image((1,b,c),z) for z in range(8)})==8]
    sp=[tuple(2*p[z//2]+z%2 for z in range(6)) for p in permutations(range(3))]
    assert len(gp)==24 and len(sp)==6
    rem=set(permutations(range(6)))
    reps=[]
    while rem:
        p=min(rem)
        orb={tuple(s[p[i]] for i in g) for g in gp for s in sp}
        rem-=orb
        reps.append(p)
    expected=[(0,1,2,3,4,5),(0,1,2,3,5,4),(0,1,2,4,3,5),(0,1,2,4,5,3),
              (0,1,2,5,3,4),(0,1,2,5,4,3),(0,2,1,4,3,5),(0,2,1,4,5,3),
              (0,3,1,4,2,5),(0,3,1,4,5,2)]
    assert reps==expected
    print('all 720 slot bijections reduced to ten orbit representatives')

if __name__=='__main__':
    slot_orbits()
    graph_certificate()
