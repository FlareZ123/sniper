#!/usr/bin/env python3
"""Independent diagnostic of degree-two path matching compression (Agent70).
Requires NetworkX. Proof is analytic; tests are not a premise.
"""
import itertools
import random
from collections import Counter
from functools import lru_cache
import networkx as nx


def matching(G):
    return len(nx.max_weight_matching(G, maxcardinality=True))


def exact_small(G):
    n = len(G)
    adj = [sum(1 << v for v in G[u]) for u in range(n)]
    @lru_cache(None)
    def dp(mask):
        if not mask:
            return 0
        p = mask & -mask
        u = p.bit_length()-1
        m = mask ^ p
        best = dp(m)
        z = adj[u] & m
        while z:
            x = z & -z
            z ^= x
            best = max(best, 1 + dp(m ^ x))
        return best
    return dp((1 << n)-1)


def compressed(G):
    S = {v for v in G if G.degree(v) == 2}
    T = set(G) - S
    if not T:
        return None
    J = G.subgraph(T).copy()
    m0 = even = 0
    paths = []
    for C in nx.connected_components(G.subgraph(S)):
        k = len(C)
        # Every S component has exactly two boundary incidences, even a singleton.
        B = [v for u in C for v in G[u] if v in T]
        assert len(B) == 2
        assert nx.is_connected(G.subgraph(C)) and G.subgraph(C).number_of_edges() == k-1
        a, b = B
        m0 += k // 2
        if k % 2:
            h = ('dummy', len(paths))
            J.add_edges_from([(h, a), (h, b)])
        else:
            even += 1
            if a != b:
                J.add_edge(a, b)
        paths.append((k,a,b))
    return m0, even, J, paths, S, T


def equality_geometry(G):
    n = len(G)
    # Odd-order paths (including P3).
    if n % 2 == 1 and nx.is_tree(G) and max(dict(G.degree()).values()) <= 2:
        return True
    # Hub joined to leaves and attached cycles: after removing hub, each
    # nontrivial component is a path whose endpoints are the only hub neighbors.
    for h in G:
        R = G.copy(); R.remove_node(h)
        cycles = []
        leaves = 0
        for C in nx.connected_components(R):
            B = G.subgraph(C)
            if len(C) == 1:
                if next(iter(C)) not in G[h]:
                    break
                leaves += 1
            elif (nx.is_tree(B) and max(dict(B.degree()).values()) <= 2 and
                  {v for v in C if v in G[h]} == {v for v in C if B.degree(v) == 1}):
                cycles.append(len(C)+1)
            else:
                break
        else:
            if all(x % 2 == 0 for x in cycles):
                return True
            if leaves == 0 and len(cycles) == 2 and all(x % 2 == 1 for x in cycles):
                return True
    return False


def check(G, use_small=False):
    assert nx.is_connected(G) and len(G)>1
    S = [v for v in G if G.degree(v)==2]
    e = G.subgraph(S).number_of_edges()
    mu = matching(G)
    if use_small:
        assert mu == exact_small(G)
    co = compressed(G)
    if co is None:
        assert mu == len(G)//2 and e == len(G)
        return 'cycle'
    m0, even, J, paths, S, T = co
    mj = matching(J)
    assert mu == m0+mj, (G.edges(), co, mu)
    assert 2*mu-e == even+2*mj >= 2
    assert (2*mu-e == 2) == equality_geometry(G), (list(G.edges), even, mj)
    return 'equality' if 2*mu-e==2 else 'strict'


def subdivided(rng):
    # Connected random base including multicyclic and treelike examples.
    n = rng.randrange(2, 12)
    G = nx.random_labeled_tree(n, seed=rng.randrange(1<<32)) if hasattr(nx,'random_labeled_tree') else nx.random_tree(n, seed=rng.randrange(1<<32))
    for u,v in itertools.combinations(range(n),2):
        if rng.random()<0.13:
            G.add_edge(u,v)
    nextv=n
    for u,v in list(G.edges):
        k=rng.randrange(7)
        if not k: continue
        G.remove_edge(u,v)
        path=[u,*range(nextv,nextv+k),v]
        nextv += k
        nx.add_path(G,path)
    # Independently attach some cycles at original vertices to test loops.
    for _ in range(rng.randrange(4)):
        u=rng.randrange(n)
        k=rng.randrange(2,8)
        nx.add_path(G,[u,*range(nextv,nextv+k),u]); nextv+=k
    return G


def main():
    atlas=Counter()
    for G in nx.graph_atlas_g():
        if len(G)>1 and nx.is_connected(G): atlas[check(G, True)] += 1
    rng=random.Random(70)
    randoms=Counter()
    for _ in range(500): randoms[check(subdivided(rng))]+=1
    # Explicit all small parameter equality families.
    family=Counter()
    for l in range(6):
        for p in range(5):
            for lengths in itertools.product((4,6), repeat=p):
                G=nx.star_graph(l)
                nxt=l+1
                for length in lengths:
                    nx.add_path(G,[0,*range(nxt,nxt+length-1),0]);nxt+=length-1
                if len(G)>1 and not all(d==2 for _,d in G.degree()):
                    assert check(G)=='equality'; family['even-cycle hub']+=1
    for a,b in itertools.product(range(3,14,2),repeat=2):
        G=nx.Graph();nx.add_path(G,[0,*range(1,a),0]);nx.add_path(G,[0,*range(a,a+b-1),0])
        assert check(G)=='equality'; family['two odd cycles']+=1
    for n in range(3,40,2):
        assert check(nx.path_graph(n))=='equality'; family['odd path']+=1
    print('atlas',dict(atlas),'random',dict(randoms),'explicit families',dict(family),'PASS')

if __name__=='__main__':main()
