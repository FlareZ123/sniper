#!/usr/bin/env python3
"""Finite diagnostics for the clique/cycle-block extension of WOWII 180.

Python 3 + NetworkX 3.6.1. These checks are not part of the proof.
"""
from functools import lru_cache
from itertools import product
import random
import networkx as nx


def path_opt(weights):
    a = b = 0
    for w in weights:
        a, b = max(a, b), a + w
    return max(a, b)


def local_checks(max_cycle=13):
    count = 0
    for m in range(4, max_cycle + 1):
        q = m - 1
        odd = [min(i, m-i) % 2 for i in range(1, m)]
        for state in product(range(3), repeat=q):
            # 0: nonterminal A=0; 1: nonterminal A=1;
            # 2: terminal A=1. Worst possible z is m mod 2.
            A = [x > 0 for x in state]
            terminal = [x == 2 for x in state]
            g = path_opt(A)
            e = int(g > path_opt(A[1:-1]))
            s = max([int(terminal[0]), int(terminal[-1])] +
                    [int(terminal[i]) + int(terminal[i+1])
                     for i in range(q-1)])
            base = q - sum(terminal) + s - g
            ce = base + sum(a for a, p in zip(A, odd) if p)
            co = base + sum(a for a, p in zip(A, odd) if not p)
            z = m % 2
            assert ce >= 1 + z + (1-e), (m, state, ce)
            assert co >= 1 + z - e, (m, state, co)
            count += 1
    return count


def admissible(G):
    for C in nx.biconnected_components(G):
        H = G.subgraph(C)
        q = len(C)
        if H.number_of_edges() == q*(q-1)//2:
            continue
        if q >= 4 and all(d == 2 for _, d in H.degree()):
            continue
        return False
    return True


def exact_invariants(G):
    G = nx.convert_node_labels_to_integers(G)
    n = len(G)
    full = (1 << n) - 1
    adj = [sum(1 << u for u in G[v]) for v in range(n)]

    @lru_cache(None)
    def alpha(S):
        if not S:
            return 0
        bit = S & -S
        v = bit.bit_length() - 1
        return max(alpha(S ^ bit), 1 + alpha(S & ~(bit | adj[v])))

    @lru_cache(None)
    def independent(S):
        if not S:
            return True
        bit = S & -S
        return not (S & adj[bit.bit_length()-1]) and independent(S ^ bit)

    a = alpha(full)
    b = max(S.bit_count() + alpha(full ^ S)
            for S in range(full+1) if independent(S))

    def cds(S):
        if not S:
            return False
        reached = frontier = S & -S
        dominated = 0
        while frontier:
            bit = frontier & -frontier
            frontier ^= bit
            nb = adj[bit.bit_length()-1]
            dominated |= nb | bit
            new = nb & S & ~reached
            reached |= new
            frontier |= new
        return reached == S and dominated == full

    L = 2 if n == 2 else n - min(S.bit_count() for S in range(1,full+1) if cds(S))
    blocks = list(nx.biconnected_components(G))
    roots = 0
    for r in G:
        E = sum(d % 2 == 0 for d in nx.single_source_shortest_path_length(G,r).values())
        m = sum(r in C for C in blocks)
        assert L+b-a-E >= max(1,m-1), (list(G.edges()),r,L,b,a,E,m)
        roots += 1
    return roots


def random_graph(rng, n):
    G = nx.empty_graph(1)
    while len(G) < n:
        v = rng.randrange(len(G))
        q = rng.randint(1,min(6,n-len(G)))
        child = list(range(len(G),len(G)+q))
        block = [v] + child
        G.add_nodes_from(child)
        if q <= 2 or rng.randrange(2):
            for i,u in enumerate(block):
                G.add_edges_from((u,w) for w in block[i+1:])
        else:
            G.add_edges_from(zip(block,block[1:]+block[:1]))
    return G


def main():
    print('Local cycle states:',local_checks(),flush=True)
    atlas=[G for G in nx.graph_atlas_g() if len(G)>=2 and nx.is_connected(G) and admissible(G)]
    print('Atlas admissible graphs:',len(atlas),'roots:',sum(map(exact_invariants,atlas)),flush=True)
    rng=random.Random(1802026)
    graphs=[random_graph(rng,rng.randint(8,14)) for _ in range(200)]
    print('Random block graphs:',len(graphs),'roots:',sum(map(exact_invariants,graphs)),flush=True)
    print('PASS')

if __name__ == '__main__':
    main()
