#!/usr/bin/env python3
"""Independent exact diagnostics for one-hub and multihigh envelopes.
Requires networkx for graph atlas and complement matching. No test is a proof premise.
"""
from functools import lru_cache
from itertools import product, combinations_with_replacement
import random
import networkx as nx


def gamma(G):
    n = len(G)
    G = nx.convert_node_labels_to_integers(G)
    masks = tuple(sum(1 << v for v in G[u]) for u in G)
    @lru_cache(None)
    def solve(rows):
        if not rows:
            return 0
        pivot = min(rows, key=int.bit_count)
        opts = []
        while pivot:
            x = pivot & -pivot
            pivot -= x
            opts.append(1 + solve(tuple(r for r in rows if not r & x)))
        return min(opts)
    return solve(tuple(sorted(set(masks))))


def hh(G):
    a = sorted((d for _, d in G.degree()), reverse=True)
    k = 0
    r = 0
    while a and min(a) > 0:
        d = a.pop(0)
        r += d >= 3
        assert d <= len(a)
        a = sorted([v - (j < d) for j, v in enumerate(a)], reverse=True)
        k += 1
    return k, r


def bouquet(arms, cycles):
    G = nx.Graph()
    G.add_node(0)
    for L, close in [(L, False) for L in arms] + [(C - 1, True) for C in cycles]:
        p = 0
        for _ in range(L):
            v = len(G)
            G.add_edge(p, v)
            p = v
        if close:
            G.add_edge(p, 0)
    return G


def decompose(G):
    H = [u for u, d in G.degree() if d >= 3]
    assert len(H) == 1
    u = H[0]
    arms, cycles = [], []
    for C in nx.connected_components(G.subgraph(set(G) - {u})):
        m = sum(G.has_edge(u, v) for v in C)
        assert m in (1, 2)
        (arms if m == 1 else cycles).append(len(C) + (m == 2))
    return tuple(sorted(arms)), tuple(sorted(cycles))


def is_sharp(arms, cycles, k):
    if k == 2 and not arms and all(C == 3 for C in cycles):
        return True
    q = sum(L - 2 for L in arms) + sum(C - 3 for C in cycles)
    if q != 3 * k - 4 and not (k % 2 == 1 and q == 3 * k - 5):
        return False
    if all(L <= 3 for L in arms) and all(C <= 5 for C in cycles):
        return (not arms or any(L <= 2 for L in arms) or any(C <= 4 for C in cycles))
    if k == 2 and arms == (4,) and cycles and all(C == 3 for C in cycles):
        return True
    if k == 2 and arms == (1,) and cycles and cycles[-1] == 6 and all(C == 3 for C in cycles[:-1]):
        return True
    return False


def check_bouquet(G, arms, cycles):
    k, _ = hh(G)
    if k < 2:
        return False
    n = len(G)
    g = gamma(G)
    nu = len(nx.max_weight_matching(nx.complement(G), maxcardinality=True))
    assert nu == n // 2, (arms, cycles, n, nu)
    m = len(cycles)
    bound = (3 * (k - 1) + 1) // 2 - m
    q = sum(L - 2 for L in arms) + sum(C - 3 for C in cycles)
    assert k == 2 + q // 3
    assert g - nu <= bound, (arms, cycles, k, g, nu, bound)
    assert (g - nu == bound) == is_sharp(arms, cycles, k), (arms, cycles, k, g, nu, bound)
    return True


def two_hubs(M, c1, c2, b1=1, b2=1):
    G = nx.Graph([(0, 1)])
    def arm(u, L):
        for _ in range(L):
            v = len(G)
            G.add_edge(u, v)
            u = v
    for _ in range(M):
        v = len(G)
        G.add_edges_from([(0, v), (1, v), (v, v + 1)])
    for u, c, b in [(0, c1, b1), (1, c2, b2)]:
        for _ in range(c): arm(u, 3)
        for _ in range(b): arm(u, 2)
    return G


def check_two(k, M, c1, c2):
    # Both original hub degrees must be at least four, so both remain high.
    b1, b2 = max(1,3-M-c1), max(1,3-M-c2)
    G = two_hubs(M, c1, c2, b1, b2)
    q = c1+c2
    assert hh(G) == (k, 2)
    assert G.number_of_edges() - len(G) + 1 == M
    h = sum(d > 1 for _, d in G.degree())
    # exact transversal; every core vertex also has an explicit private witness.
    assert gamma(G) == h
    assert 2*h-len(G) == q+2
    nu = len(nx.max_weight_matching(nx.complement(G), maxcardinality=True))
    assert nu == len(G)//2
    assert h-nu == (3*(k-1)+1)//2-1


def component_cost(kind, L, hub):
    """Independent enumerative local check of the four state minima."""
    m = L if kind == 'arm' else L-1
    best = [10**9, 10**9]
    for x in product((0,1), repeat=m):
        z = (hub,) + x + ((hub,) if kind == 'cycle' else ())
        if any(z[i-1]+z[i+1] == 0 for i in range(1,L)):
            continue
        if kind == 'arm' and z[L-1] == 0:
            continue
        nb = int(bool(x[0] or (kind=='cycle' and x[-1])))
        best[nb] = min(best[nb], sum(x))
    return tuple(best)


def main():
    # Audit the analytic table and the long-component omission claims.
    inf = 10**9
    tab = {
        ('arm',1): ((0,1),(inf,inf)),
        ('arm',2): ((inf,1),(inf,2)),
        ('arm',3): ((2,2),(2,2)),
        ('arm',4): ((2,3),(2,3)),
        ('cycle',3): ((0,1),(inf,2)),
        ('cycle',4): ((inf,1),(inf,2)),
        ('cycle',5): ((2,2),(2,3)),
        ('cycle',6): ((2,3),(3,4)),
    }
    for (kind,L), expect in tab.items():
        assert tuple(component_cost(kind,L,h) for h in (1,0)) == expect
    for L in range(5,16):
        assert min(component_cost('arm',L,1)) <= L-3
    for C in range(7,16):
        assert min(component_cost('cycle',C,1)) <= C-5
    atlas_bouquets = atlas_multihigh = 0
    for G in nx.graph_atlas_g():
        if len(G) < 3 or not nx.is_connected(G): continue
        h = sum(d >= 3 for _,d in G.degree())
        k,_ = hh(G)
        if h == 1:
            arms, cycles = decompose(G)
            atlas_bouquets += check_bouquet(G, arms, cycles)
        elif h >= 2 and k >= 3:
            assert 2*gamma(G)-len(G) <= 3*(k-1)-2
            atlas_multihigh += 1
    bouquets = 0
    for a in range(5):
        for c in range(4):
            if a+2*c < 3: continue
            for arms in combinations_with_replacement(range(1,8),a):
                for cycles in combinations_with_replacement(range(3,9),c):
                    if 1+sum(arms)+sum(C-1 for C in cycles) > 22: continue
                    bouquets += check_bouquet(bouquet(arms,cycles),arms,cycles)
    rng=random.Random(49287)
    random_bouquets=0
    for _ in range(1000):
        a,c=rng.randrange(1,6),rng.randrange(5)
        if a+2*c<3:continue
        arms=tuple(sorted(rng.randrange(1,11) for _ in range(a)))
        cycles=tuple(sorted(rng.randrange(3,12) for _ in range(c)))
        random_bouquets+=check_bouquet(bouquet(arms,cycles),arms,cycles)
    two=0
    for k in range(3,10):
        for M in range(8):
            q=3*k-7
            for c1 in {0,q//2,q}:
                check_two(k,M,c1,q-c1)
                two+=1
            if k%2:
                q=3*k-8
                check_two(k,M,q//2,q-q//2)
                two+=1
    print('PASS local_table=8 long_arm=11 long_cycle=9')
    print(f'PASS atlas_bouquets={atlas_bouquets} atlas_multihigh={atlas_multihigh} bouquets={bouquets} random_bouquets={random_bouquets} two_hub={two}')

if __name__ == '__main__':
    main()
