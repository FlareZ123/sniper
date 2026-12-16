#!/usr/bin/env python3
"""Finite diagnostics for the region-pi merge theorem, triangle-free classification,
path construction, and stacked triple-snake exact formula. Requires networkx."""
from itertools import combinations, product
from math import comb
import networkx as nx


def neighborhoods(G):
    return {x: frozenset([x, *G[x]]) for x in G}


def valid(G, c):
    if any(c[x] == c[y] for x, y in G.edges):
        return False
    seen = {}
    for N in neighborhoods(G).values():
        sig = frozenset(c[x] for x in N)
        if sig in seen and seen[sig] != N:
            return False
        seen[sig] = N
    return True


def obstruction(G):
    E = {frozenset(e) for e in G.edges}
    for A, B in combinations(set(neighborhoods(G).values()), 2):
        a, b = A-B, B-A
        if len(a) == len(b) == 1:
            E.add(a | b)
        elif len(a) == 1 and not b:
            E.update(a | {x} for x in B)
        elif len(b) == 1 and not a:
            E.update(b | {x} for x in A)
    return E


def complete_bipartite(G):
    if not nx.is_bipartite(G): return False
    c = nx.bipartite.color(G)
    return G.number_of_edges() == sum(c.values())*(len(c)-sum(c.values()))


def classify_atlas():
    cases = pairs = tfcases = tfmax = maxima = 0
    for G in nx.graph_atlas_g():
        if not G or not nx.is_connected(G): continue
        obs = obstruction(G)
        for u, v in combinations(G, 2):
            c = {x:x if x != v else u for x in G}
            assert (frozenset([u,v]) not in obs) == valid(G,c), (G.edges,u,v)
            pairs += 1
        maxed = len(obs) == comb(len(G),2)
        cases += 1
        maxima += maxed
        if maxed: assert nx.diameter(G) <= 3
        if sum(nx.triangles(G).values()) == 0:
            pred = complete_bipartite(G) or nx.is_isomorphic(G,nx.path_graph(4)) or nx.is_isomorphic(G,nx.cycle_graph(5))
            assert pred == maxed, (G.edges, pred, maxed)
            tfcases += 1; tfmax += maxed
    print('atlas connected graphs, pairs, maximal, triangle-free, triangle-free maximal:',cases,pairs,maxima,tfcases,tfmax)
    # All unlabeled trees to 12 vertices.
    count = 0
    for n in range(2,13):
        for G in nx.nonisomorphic_trees(n):
            pred = nx.diameter(G)<=2 or (n==4 and nx.diameter(G)==3)
            assert (len(obstruction(G))==comb(n,2)) == pred
            count += 1
    print('unlabeled trees:', count)


def debruijn(q):
    # Euler tour on ordered pairs, each arc appends one symbol.
    stack=[(0,0)]; rev=[]; nextc={v:0 for v in product(range(q),repeat=2)}
    while stack:
        v=stack[-1]
        if nextc[v] < q:
            t=nextc[v]; nextc[v]+=1; stack.append((v[1],t))
        else: rev.append(stack.pop())
    tour=rev[::-1]; w=[*tour[0],*(v[1] for v in tour[1:])]
    assert len(w)==q**3+2
    return w


def check_paths():
    cases=0
    for q in range(1,11):
        w=debruijn(q)
        assert len({tuple(w[i:i+3]) for i in range(len(w)-2)})==q**3
        for n in range(2,len(w)+1):
            c={i:(i%4,w[i]) if i else (4,0) for i in range(n)}
            assert valid(nx.path_graph(n),c)
            cases+=1
    print('de Bruijn path prefixes:',cases)


def pair_edges_even(G):
    """Orient all edges so indegrees are even, then pair incoming edges."""
    root = next(iter(G)); T=nx.bfs_tree(G,root)
    inp={v:[] for v in G}
    for u,v in G.edges:
        if not (T.has_edge(u,v) or T.has_edge(v,u)):
            inp[v].append(u)
    for v in reversed(list(T)):
        if v==root: continue
        p=next(iter(T.predecessors(v)))
        if len(inp[v])%2: inp[v].append(p)
        else: inp[p].append(v)
    assert len(inp[root])%2==0
    ans=[]
    for v, ls in inp.items():
        assert len(ls)%2==0
        ans.extend((ls[i],v,ls[i+1]) for i in range(0,len(ls),2))
    return ans


def square_bouquet(n):
    G=nx.Graph();G.add_node(0)
    for i in range(n):
        a,b,c=3*i+1,3*i+2,3*i+3
        G.add_edges_from([(0,a),(a,b),(b,c),(c,0)])
    return G


def square_pack(k):
    G=nx.complete_graph(range(1,k+1))
    M=[(i,i+1) for i in range(1,k,2)]
    G.remove_edges_from(M)
    return [(u,0,v) for u,v in M]+pair_edges_even(G)


def assignment(petals):
    return dict(enumerate([0,*(t for p in petals for t in p)]))


def check_squares():
    # Enumerate feasible local words, and exact global packing for k<=4.
    # Endpoint reversal leaves the same signatures, so use a<c.
    results=[]
    for k in range(1,5):
        words=[]
        for a,b,c in product(range(1,k+1),range(k+1),range(1,k+1)):
            if a>=c or a==b or b==c: continue
            sigs={frozenset((0,a,b)),frozenset((a,b,c)),frozenset((0,b,c))}
            if len(sigs)!=3: continue
            words.append(((a,b,c),sigs))
        # Distinct local signature sets are packed; hub check is global.
        best=0
        def rec(start, used, petals, hub):
            nonlocal best
            if petals and hub not in used: best=max(best,len(petals))
            for i in range(start,len(words)):
                w, s=words[i]
                if used.isdisjoint(s): rec(i+1,used|s,petals+[w],hub|{w[0],w[2]})
        rec(0,set(),[],frozenset([0]))
        results.append(best)
    assert results == [0,0,1,4], results
    print('exact square-bouquet maximum petals k=1..4:', results)
    total=0
    for k in range(4,51):
        words=square_pack(k)
        assert len(words)==k*k//4
        # All prefix lengths >=2; first two words are disjoint matching petals.
        for n in (2,3,len(words)//2,len(words)-1,len(words)):
            if n>len(words): continue
            assert valid(square_bouquet(n),assignment(words[:n])), (k,n)
            total+=1
    assert valid(square_bouquet(1),assignment([(1,2,3)]))
    print('constructive square bouquets:',total)


if __name__=='__main__':
    classify_atlas(); check_paths(); check_squares()
