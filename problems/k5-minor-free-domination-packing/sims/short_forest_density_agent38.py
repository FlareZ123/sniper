#!/usr/bin/env python3
"""Finite diagnostics for the balanced-rank and short-forest candidate."""
from collections import Counter
from functools import lru_cache
import random
import networkx as nx

SEED = 38116303
RNG = random.Random(SEED)

def sources(G, X):
    return {v: (set(G[v]) | {v}) & X for v in G}

def support(G, X):
    H = G.subgraph(X).copy()
    for v in G.nodes - X:
        C = set(G[v]) & X
        if len(C) >= 3:
            H.add_edges_from((v, u) for u in C)
    return H

def valid_support(H, X):
    for S in nx.connected_components(H):
        if H.subgraph(S).number_of_edges() > len(S):
            return False
        cyc = H.subgraph(S).number_of_edges() == len(S)
        diameters = []
        for P in nx.connected_components(H.subgraph(S & X)):
            T = H.subgraph(P)
            if not nx.is_tree(T):
                return False
            diameters.append(nx.diameter(T))
        if max(diameters, default=0) > (4 if cyc else 5):
            return False
        if not cyc and diameters.count(5) > 1:
            return False
    return True

def words_balanced(H, X, S):
    def options(v):
        R, C = len(S[v]) >= 4, v in X
        return (['R'] if R else []) + (['C'] if C else []) + (['RC', 'CR'] if R and C else [])
    def compat(a, b):
        return a[-1] != b[0] and not (len(a) == len(b) == 2)
    for cyc in nx.cycle_basis(H):
        for first in options(cyc[0]):
            states = {(first, len(first) % 4)}
            for v in cyc[1:]:
                states = {(w, (r + len(w)) % 4) for a, r in states for w in options(v) if compat(a, w)}
            if any(r == 2 and compat(a, first) for a, r in states):
                return False
    return True

def direct_balanced(S, X):
    B = nx.Graph()
    B.add_nodes_from((1, u) for u in X)
    for v, C in S.items():
        if len(C) >= 4:
            B.add_edges_from(((0, v), (1, u)) for u in C)
    return not any(len(cyc) % 4 == 2 for cyc in nx.chordless_cycles(B))

def add_ports(H, X, attempts=24):
    G = H.copy()
    V = sorted(X)
    for _ in range(attempts):
        u, v = RNG.sample(V, 2)
        if nx.has_path(G, u, v) and nx.shortest_path_length(G, u, v) < 6:
            continue
        w = max(G.nodes) + 1
        G.add_edges_from([(u, w), (v, w)])
        if not nx.check_planarity(G)[0]:
            G.remove_node(w)
    return G

def gen_tree():
    n = RNG.randrange(6, 18)
    H = nx.random_labeled_tree(n, seed=RNG)
    X = set(H)
    for v in RNG.sample(list(H), n):
        if H.degree(v) >= 3 and set(H[v]) <= X and RNG.random() < 0.6:
            X.remove(v)
    return H, X

def gen_cycle():
    l = RNG.randrange(8, 15)
    H = nx.cycle_graph(l)
    X = set(H)
    for v in RNG.sample(range(l), l):
        if set(H[v]) <= X and RNG.random() < 0.42:
            X.remove(v)
    for v in range(l):
        if v not in X:
            n = RNG.choice([3, 4, 4]) - H.degree(v)
        else:
            n = RNG.choice([0, 0, 1, 2])
        for _ in range(n):
            w = max(H.nodes) + 1
            H.add_edge(v, w)
            X.add(w)
    return H, X

def explicit_models():
    H = nx.Graph([(0, i) for i in range(1, 4)])
    for i in range(1, 4):
        H.add_edges_from((i, j) for j in (2*i+2, 2*i+3))
    yield H, set(H)
    H = nx.path_graph(6)
    H.add_edges_from([(2, 6), (6, 7), (6, 8), (6, 9)])
    yield H, set(H) - {6}
    for l in [8, 10, 12, 14]:
        H = nx.cycle_graph(l)
        X = set(range(0, l, 2))
        for v in range(1, l, 2):
            for _ in range(2):
                w = max(H.nodes)+1
                H.add_edge(v, w)
                X.add(w)
        yield H, X
    H = nx.cycle_graph(9)
    X = set(H)-{0, 4}
    H.add_edges_from([(0,9), (4,10), (4,11)])
    X.update([9,10,11])
    yield H, X
    H = nx.path_graph(4)
    H.add_edges_from([(1,4),(4,5),(4,6),(5,7),(7,8),(6,9),(9,10)])
    yield H, set(H)-{4}

def girth8(G):
    return not any(len(c) < 8 for c in nx.chordless_cycles(G))

def solve(G, X):
    V = sorted(X)
    N = len(V)
    loc = {v: i for i,v in enumerate(V)}
    C = [sum(1 << loc[u] for u in s) for s in sources(G, X).values() if s]
    C = sorted(set(C))
    adj = [0]*N
    cover_at = [[] for _ in V]
    for c in C:
        for i in range(N):
            if c >> i & 1:
                adj[i] |= c
                cover_at[i].append(c)
    @lru_cache(None)
    def alpha(Y):
        if not Y:
            return 0
        i=max((i for i in range(N) if Y>>i&1), key=lambda i:(adj[i]&Y).bit_count())
        return max(alpha(Y ^ (1<<i)), 1+alpha(Y&~adj[i]))
    @lru_cache(None)
    def theta(Y):
        if not Y:
            return 0
        i=(Y&-Y).bit_length()-1
        return 1+min(theta(Y&~c) for c in cover_at[i])
    J = nx.Graph()
    J.add_nodes_from(range(N))
    J.add_edges_from((i,j) for i in range(N) for j in range(i+1,N) if adj[i]>>j&1)
    return V,C,J,alpha,theta

def surplus(high):
    best=0
    def rec(j,U,k):
        nonlocal best
        if j==len(high):
            best=max(best,U.bit_count()-3*k)
            return
        rec(j+1,U,k)
        rec(j+1,U|high[j],k+1)
    rec(0,0,0)
    return best

def check_model(G, X, stats):
    H=support(G,X); S=sources(G,X)
    assert nx.check_planarity(G)[0] and girth8(G)
    assert valid_support(H,X)
    bal=words_balanced(H,X,S)
    assert bal==direct_balanced(S,X), (H.edges(), X, S)
    stats['cycle_tests']+=1
    if not bal:
        stats['unbalanced']+=1
        return
    stats['accepted']+=1
    stats['forest' if nx.is_forest(H) else 'cyclic']+=1
    V,C,J,alpha,theta=solve(G,X)
    n=len(V); allmask=(1<<n)-1
    stats['nonplanar_conflicts']+=not nx.check_planarity(J)[0]
    stats['multiple_high_memberships']+=any(sum(v in s and len(s)>=4 for s in S.values())>2 for v in X)
    assert theta(allmask)<=2*alpha(allmask)-1
    @lru_cache(None)
    def mindel(Y):
        r=max((c&Y for c in C),key=int.bit_count,default=0)
        if r.bit_count()<=3:
            return 0
        return 1+min(mindel(Y^(1<<i)) for i in range(n) if r>>i&1)
    if n<=11:
        samples=list(range(1,allmask+1))
    else:
        samples=[allmask]+[RNG.randrange(1,allmask) for _ in range(192)]
    for Y in samples:
        stats['subsets']+=1
        assert theta(Y)<=2*alpha(Y)-1
        high=sorted({c&Y for c in C if (c&Y).bit_count()>=4})
        if high:
            if len(high)<=15:
                b=surplus(high)
                assert mindel(Y)==b,(G.edges(),X,Y,high,b,mindel(Y))
                stats['rank_deletions']+=1
            continue
        T={V[i] for i in range(n) if Y>>i&1}; q=len(T)
        ds=Counter(dict(G.subgraph(T).degree()).values())
        z3=sum(len(set(G[v])&T)==3 for v in G.nodes-T)
        assert 2*z3+2*ds[2]-ds[1]<=q,(G.edges(),T,z3,ds)
        if q>=5:
            e=J.subgraph(i for i in range(n) if Y>>i&1).number_of_edges()
            assert 4*e<=9*q-16
        assert 4*alpha(Y)>=q+1
        stats['density_checks']+=1

def main():
    stats=Counter()
    for H,X in explicit_models():
        assert valid_support(H,X)
        check_model(add_ports(H,X),X,stats)
    for fn, wanted in [(gen_tree,100),(gen_cycle,100)]:
        checked=0
        while checked<wanted:
            H,X=fn()
            if not valid_support(H,X) or not X or len(X)>20:
                continue
            G=add_ports(H,X)
            check_model(G,X,stats)
            checked+=1
    print('seed',SEED, 'NetworkX', nx.__version__)
    for k in sorted(stats):print(k,stats[k])
    print('PASS')

if __name__=='__main__':
    main()
