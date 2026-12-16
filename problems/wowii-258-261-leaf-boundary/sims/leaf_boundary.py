"""Exact small-graph diagnostics for WOWII 258--261. Python 3, networkx."""
import itertools
import random
import networkx as nx


def neighbors(G):
    n = len(G)
    return [sum(1 << v for v in G[u]) for u in range(n)]


def unions(A):
    U = [0] * (1 << len(A))
    for mask in range(1, len(U)):
        bit = mask & -mask
        U[mask] = U[mask ^ bit] | A[bit.bit_length()-1]
    return U


def connected(A, mask):
    reached = mask & -mask
    todo = reached
    while todo:
        bit = todo & -todo
        todo ^= bit
        extra = A[bit.bit_length()-1] & mask & ~reached
        reached |= extra
        todo |= extra
    return reached == mask


def verify(G, exhaustive_subsets=True):
    G = nx.convert_node_labels_to_integers(G)
    n = len(G)
    full = (1 << n)-1
    A = neighbors(G)
    U = unions(A)
    t = min(m.bit_count() for m in range(1, full+1) if U[m] == full)
    L = 2 if n == 2 else n-min(m.bit_count() for m in range(1, full+1)
                             if (m | U[m]) == full and connected(A,m))
    assert 2 <= L and max(a.bit_count() for a in A) <= L
    assert n <= L+t+2*(t//2)-2
    degrees = dict(G.degree())
    ecc = nx.eccentricity(G)
    M = sum(1 << v for v in G if degrees[v] == max(degrees.values()))
    B = sum(1 << v for v in G if ecc[v] == max(ecc.values()))
    S = sum(1 << v for v in G if degrees[v] == 2)
    even = max(sum(d%2 == 0 for d in nx.single_source_shortest_path_length(G,v).values()) for v in G)
    b = [ (U[X] & ~X).bit_count() for X in (M,B,S) ]
    assert 2*even <= t*L
    assert 2*max(b) <= t*L
    subsets = 0
    if L >= 3 and exhaustive_subsets:
        for X, XN in enumerate(U):
            assert 2*(XN & ~X).bit_count() <= t*L
            subsets += 1
    return (t,L,even,*b,subsets)


def main():
    counts = [0,0,0,0]
    eq = [0,0,0,0]
    for G in nx.graph_atlas_g():
        if len(G) < 2 or not nx.is_connected(G): continue
        t,L,*bs,c = verify(G)
        counts[0] += 1
        counts[1] += c
        for i,b in enumerate(bs): eq[i] += 2*b == t*L
    print('atlas connected graphs, general-subset cases:', counts[:2])
    print('equality counts for 258,259,260,261:',eq)
    rng = random.Random(510258)
    for n in range(8,13):
        for _ in range(100):
            G = nx.random_labeled_tree(n, seed=rng.randrange(2**32))
            p = rng.random()*.55
            for u,v in itertools.combinations(range(n),2):
                if not G.has_edge(u,v) and rng.random() < p: G.add_edge(u,v)
            *_,c = verify(G)
            counts[2] += 1
            counts[3] += c
    print('seeded connected graphs, general-subset cases:', counts[2:])
    for n in range(2,13):
        verify(nx.path_graph(n)); verify(nx.star_graph(n-1))
        if n>=3: verify(nx.cycle_graph(n))
    print('path/star/cycle family checks PASS')
    # All arithmetic cases up to t,L=200; this is only a sanity check.
    for t in range(2,201):
        for L in range(3,201):
            n = L+t+2*(t//2)-2
            assert 2*(L*n//(L+1)) <= t*L
            assert 2*((n-1+L)//2) <= t*L
    print('39,402 arithmetic parameter pairs PASS')


if __name__ == '__main__': main()
