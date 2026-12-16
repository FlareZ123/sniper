"""Independent exact regression for sparse-complement endpoint lemmas.

Requires networkx.  All graph/threshold pairs are enumerated by direct
feasible-complement masks, not by bootstrap closure.
"""
from itertools import combinations
from collections import Counter, defaultdict
import random
import networkx as nx


def mask_data(F):
    n = len(F)
    a = [sum(1 << j for j in F[i]) for i in range(n)]
    full = (1 << n) - 1
    g = [full ^ (1 << i) ^ a[i] for i in range(n)]
    return a, g, full


def block_exception(F, k):
    """Recover disjoint 2-vertex twin sides, no subset search."""
    W = set()
    for component in nx.connected_components(F):
        H = F.subgraph(component)
        if len(H) == 1:
            W.update(H)
            continue
        # Connected K_2,2 or K_2,3 without additional edges.
        if len(H) in (4, 5) and nx.is_bipartite(H):
            X, Y = nx.bipartite.sets(H)
            if min(len(X), len(Y)) == 2 and H.number_of_edges() == len(X)*len(Y):
                W.update(X if len(X) == 2 else Y)
                continue
        twins = defaultdict(list)
        for v in H:
            twins[frozenset(H[v])].append(v)
        endpoints = [v for v in H if H.degree(v) == 3 and len(twins[frozenset(H[v])]) == 1]
        if not endpoints:
            return False
        for v in endpoints:
            pair = [u for u in H[v] if len(twins[frozenset(H[u])]) == 2]
            if len(pair) != 2 or set(H[pair[0]]) != set(H[pair[1]]):
                return False
            W.update(pair)
    R = set(F) - W
    if len(W) != k+2 or any(u in W for v in W for u in F[v]):
        return False
    pairs = defaultdict(list)
    for v in R:
        P = frozenset(F[v]) & W
        if len(P) != 2:
            return False
        pairs[P].append(v)
    if len(pairs) < 2 or any(len(B) not in (2, 3) for B in pairs.values()):
        return False
    return all(not (a & b) for a,b in combinations(pairs,2))


def exact_checks(F, counts):
    n = len(F)
    if n < 3:
        return
    F = nx.convert_node_labels_to_integers(F)
    a,g,full = mask_data(F)
    r = max(map(int.bit_count,a))
    delta = n-1-r
    Delta = max(map(int.bit_count,g))
    gammaF = n
    C = [0]*max(1,Delta)
    for w in range(1 << n):
        R = full ^ w
        if all((w >> i)&1 or a[i]&w for i in range(n)):
            gammaF = min(gammaF,w.bit_count())
        if all(not ((w >> i)&1) or g[i]&R for i in range(n)):
            cap = max(((g[i]&w).bit_count() for i in range(n) if (R >> i)&1),default=0)
            for k in range(max(1,cap),Delta):
                C[k] = max(C[k],w.bit_count())
    c4free = all((a[i]&a[j]).bit_count() < 2 for i,j in combinations(range(n),2))
    comps = list(nx.connected_components(F))
    cycles = [s for s in comps if len(s)==4 and all(F.degree(i)==2 for i in s)]
    only_c4_iso = all(len(s)==1 or s in cycles for s in comps)
    for k in range(1,Delta):
        strict = C[k] > k
        counts['all'] += 1
        if r and n > (r+1)*(k+1):
            assert not strict
            counts['automatic'] += 1
        if r and n == (r+1)*(k+1):
            efficient = any(all(a[i].bit_count()==r for i in S) and
                (sum((a[i] | (1 << i)).bit_count() for i in S)==n) and
                __import__('functools').reduce(int.__or__,(a[i]|(1<<i) for i in S),0)==full
                for S in combinations(range(n),k+1))
            assert strict == efficient
            counts['boundary'] += 1
        if r>=2 and 2*n > max(2*(k+2+r)+r*k,4*k+4*r):
            assert strict == (gammaF<=k+1)
            counts['band'] += 1
        if k >= delta:
            continue
        if c4free:
            assert strict == (gammaF<=k+1)
            counts['C4-free'] += 1
        if r<=2:
            ex=only_c4_iso and len(cycles)>=2 and n-2*len(cycles)==k+2
            assert strict == (gammaF<=k+1 or ex)
            counts['maxdeg2'] += 1
        if r<=3:
            ex=block_exception(F,k)
            assert strict == (gammaF<=k+1 or ex)
            counts['maxdeg3'] += 1
            counts['genuine_block_exception'] += int(strict and gammaF>k+1)


def main():
    counts=Counter()
    for F in nx.graph_atlas_g():
        exact_checks(F,counts)
    print('atlas',dict(counts))
    counts=Counter()
    rng=random.Random(231005)
    for trial in range(60):
        b=[rng.choice([2,3]),rng.choice([2,3])]
        F=nx.Graph(); F.add_nodes_from(range(sum(b)+4+rng.randrange(3)))
        off=0; R=[]
        for size in b:
            W=list(range(off,off+2)); B=list(range(off+2,off+2+size)); R+=B
            F.add_edges_from((u,v) for u in W for v in B)
            off+=2+size
        rng.shuffle(R)
        for u,v in zip(R[::2],R[1::2]):
            if rng.randrange(2): F.add_edge(u,v)
        exact_checks(F,counts)
    print('60 seeded block graphs',dict(counts))


if __name__=='__main__':
    main()
