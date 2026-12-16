"""Independent literal C_2/C_3 relation check for A72's support theorem.
Requires networkx and sympy. No author transfer code is imported.
The Smith forms are calculated over Z, not inferred from field ranks.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
import networkx as nx
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def key(G):
    H = nx.convert_node_labels_to_integers(G, ordering='sorted')
    return len(H), tuple(sorted(tuple(sorted(e)) for e in H.edges()))


def graph(K):
    n, E = K
    G = nx.Graph()
    G.add_nodes_from(range(n)); G.add_edges_from(E)
    return G


def cycles(G):
    return [len(B) for B in nx.biconnected_components(G) if len(B) >= 3]


def cactus(G):
    return all(len(B) == 2 or (len(B) >= 3 and
                               all(d == 2 for _, d in G.subgraph(B).degree()))
               for B in nx.biconnected_components(G))


def odd_girth(G):
    return min((l for l in cycles(G) if l % 2), default=None)


@lru_cache(None)
def profile(K, m):
    n, E = K
    bydeg = defaultdict(list)
    for a in product(range(m), repeat=n):
        bydeg[sum(a)].append(a)
    out = {}
    for d, rows in bydeg.items():
        row_index = {a: i for i, a in enumerate(rows)}
        columns = []
        for u, v in E:
            for b in bydeg.get(d-m+1, []):
                col = {}
                for j in range(m):
                    a = list(b)
                    a[u] += j; a[v] += m-1-j
                    i = row_index.get(tuple(a))
                    if i is not None:
                        col[i] = col.get(i, 0) + 1
                if col:
                    columns.append(col)
        if not columns:
            out[d] = (len(rows), ())
            continue
        A = Matrix.zeros(len(rows), len(columns))
        for j, col in enumerate(columns):
            for i, a in col.items():
                A[i,j] = a
        D = smith_normal_form(A, domain=ZZ)
        ds = [abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
        out[d] = (len(rows)-len(ds), tuple(a for a in ds if a != 1))
    return out


def support_and_bottom(G, m):
    p = profile(key(G), m)
    support = {d for d, (_, a) in p.items() if a}
    assert all(x == m for _, a in p.values() for x in a), (m, key(G), p)
    g = odd_girth(G)
    if g is None:
        assert not support
    elif m == 3:
        H = len(G) + nx.number_connected_components(G) - len(cycles(G))
        lo, hi = (g+3)//2, H+(3-g)//2
        assert support == set(range(lo, hi+1)), (key(G),support,lo,hi)
        assert len(p[lo][1]) == cycles(G).count(g)
    return support


def fully_decorated_high(G, m):
    # The inflated high factors are the literal Smith factors in the lower
    # graph index for every induced support; this tests all those contributions.
    n = len(G)
    out = Counter()
    maxima = []
    for bits in range(1 << n):
        H = G.subgraph([i for i in range(n) if bits >> i & 1])
        p = profile(key(H), m-2)
        for d, (_, a) in p.items():
            assert all(x == m-2 for x in a)
            if a:
                out[d+len(H)] += len(a)
        g = odd_girth(H)
        if g is not None:
            if m == 4:
                maxima.append(len(H)+nx.number_connected_components(H))
            else:
                maxima.append(3*len(H)-H.number_of_edges()+(3-g)//2)
    g = odd_girth(G)
    if g is None:
        assert not out and not maxima
    else:
        lo = g+1 if m == 4 else 3*(g+1)//2
        hi = max(maxima)
        assert set(out) == set(range(lo, hi+1)), (key(G),m,out,lo,hi)
        assert out[lo] == cycles(G).count(g)
    return out


def main():
    # All unlabeled cacti through 6 vertices (connected and disconnected).
    graphs = [G for G in nx.graph_atlas_g() if len(G) <= 6 and cactus(G)]
    for G in graphs:
        support_and_bottom(G, 3)
        fully_decorated_high(G, 4)
        fully_decorated_high(G, 5)
    print('PASS:',len(graphs),'unlabeled cacti through 6 vertices;',
          profile.cache_info().currsize,'literal C_2/C_3 Smith presentations;',
          3*len(graphs),'support and bottom-multiplicity assertions')

if __name__ == '__main__':
    main()
