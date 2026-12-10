#!/usr/bin/env python3
"""Independent exact regression for the induced-subgraph chain jet count formula."""
from functools import lru_cache
from itertools import product
from math import comb
import networkx as nx

def neighbors(G):
    n = len(G)
    return tuple(sum(1 << v for v in G[u]) for u in range(n))

def bits(S):
    while S:
        l = S & -S
        yield l.bit_length() - 1
        S ^= l

def chain_counts(G):
    adj = neighbors(G)
    V = sum(1 << v for v, a in enumerate(adj) if a)
    @lru_cache(None)
    def walk(S):
        # counts of all strict paths and strict paths terminating at empty
        C, P = [1], [int(not S)]
        Z = S
        while Z:
            if all(not adj[v] & Z for v in bits(Z)):
                N = 0
                for v in bits(Z):
                    N |= adj[v]
                R = S & ~(N | Z)
                if all(adj[v] & R for v in bits(R)):
                    c, p = walk(R)
                    while len(C) <= len(c):
                        C.append(0); P.append(0)
                    for i, (x, y) in enumerate(zip(c, p), 1):
                        C[i] += x; P[i] += y
            Z = (Z - 1) & S
        return tuple(C), tuple(P)
    return walk(V)

def formula(C, P, k):
    if k % 2:
        return sum(a * comb((k+1)//2, r) for r, a in enumerate(P))
    return sum(a * comb(k//2, r) for r, a in enumerate(C))

def direct(G, k):
    E = tuple(G.edges())
    adj = tuple(tuple(G[v]) for v in G)
    return sum(all(x[u]+x[v] >= k for u, v in E)
               and all(x[u] == 0 or any(x[u]+x[v] == k for v in adj[u]) for u in G)
               for x in product(range(k+1), repeat=len(G)))

def ordered_matching_number(G):
    n = len(G)
    # Independent first endpoints in removal order: each earlier a has no edge
    # to either endpoint of any later matched pair.
    @lru_cache(None)
    def om(S):
        return max((1 + om(S & ~((1 << a) | sum(1 << v for v in G[a])))
                    for a in bits(S) if any(S & (1 << b) for b in G[a])), default=0)
    # This removes closed neighborhood of chosen low endpoint and is independent
    # of the strict-chain isolate-free test. The removed neighbor is the witness.
    return om((1 << n)-1)

def literal_jet(G, k):
    J = nx.Graph()
    J.add_nodes_from((v,i) for v in G for i in range(k))
    J.add_edges_from(((u,i),(v,j)) for u,v in G.edges() for i in range(k) for j in range(k-i))
    return sum(1 for _ in nx.find_cliques(nx.complement(J))) if len(J) else 1

def intersection_poset(G):
    maximal = {sum(1 << v for v in I) for I in nx.find_cliques(nx.complement(G))}
    if not len(G): maximal = {0}
    P = set()
    for I in maximal:
        P |= {I} | {J & I for J in P}
    return P, maximal

def poset_counts(G):
    P, maximal = intersection_poset(G)
    B = min(P, key=int.bit_count)
    @lru_cache(None)
    def walk(S):
        c, p = [1], [int(S in maximal)]
        for T in P:
            if T != S and T & S == S:
                C,Q = walk(T)
                while len(c) <= len(C): c.append(0); p.append(0)
                for i,(x,y) in enumerate(zip(C,Q),1): c[i] += x; p[i] += y
        return tuple(c),tuple(p)
    return walk(B)

def chain_vectors(G,k):
    P,maximal = intersection_poset(G)
    h = (k-1)//2
    adj = neighbors(G)
    def walk(seq):
        if len(seq)==h+1:
            if k%2 and seq[-1] not in maximal: return
            x=[]
            for v in G:
                low=next((i for i,S in enumerate(seq) if S & (1<<v)),None)
                high=next((i for i,S in enumerate(seq) if S & adj[v]),None)
                assert low is None or high is None
                if low is not None: x.append(low)
                elif high is not None: x.append(k-high)
                else:
                    assert not k%2
                    x.append(k//2)
            yield tuple(x)
            return
        for T in P:
            if not seq or seq[-1]&T==seq[-1]: yield from walk(seq+(T,))
    return walk(())

def valid_vectors(G,k):
    return {x for x in product(range(k+1),repeat=len(G))
            if all(x[u]+x[v]>=k for u,v in G.edges())
            and all(x[u]==0 or any(x[u]+x[v]==k for v in G[u]) for u in G)}

if __name__ == '__main__':
    total = literal = bijections = 0
    for G in nx.graph_atlas_g():
        if len(G) > 5: continue
        C,P = chain_counts(G)
        assert poset_counts(G)==(C,P), (G.edges(),C,P,poset_counts(G))
        assert len(C)-1 == ordered_matching_number(G) and C[-1] == P[-1], (G.edges(),C,P)
        assert all(2*(C[r]-P[r]) <= (P[r+1] if r+1<len(P) else 0) for r in range(len(C)))
        for k in range(1,8):
            v = formula(C,P,k)
            assert direct(G,k)==v, (G.edges(),k,C,P,v)
            total += 1
            if k <= 5:
                vectors = list(chain_vectors(G,k))
                assert len(vectors)==len(set(vectors)) and set(vectors)==valid_vectors(G,k)
                bijections += 1
            if k <= 3:
                assert literal_jet(G,k)==v
                literal += 1
    print(f'PASS {total} direct prefix-vector, {bijections} exact chain-bijection, and {literal} literal jet maximal-clique comparisons')
    for name,G in [('K3',nx.complete_graph(3)),('P4',nx.path_graph(4)),('C5',nx.cycle_graph(5))]:
        C,P=chain_counts(G)
        print(name,C,P,[formula(C,P,k) for k in range(1,9)])

    for n in range(1,8):
        G=nx.complete_graph(n); G.add_nodes_from(range(n,2*n)); G.add_edges_from((i,n+i) for i in range(n))
        C,P=chain_counts(G)
        assert formula(C,P,1)==n+1 and formula(C,P,2)==2**n+n
    print('PASS 7 whiskered-clique cover-count identities')
