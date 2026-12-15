"""Independent exact regression tests for witness-cover transfer.
Run: python roman_total123.py (requires networkx, tested 3.6.1).
All minima below use enumerations, except maximum matching.
"""
import itertools as it
import networkx as nx


def independent_number(G):
    n = len(G)
    V = tuple(G)
    for k in range(n, -1, -1):
        for S in it.combinations(V, k):
            if all(not G.has_edge(u, v) for u, v in it.combinations(S, 2)):
                return k, set(S)
    assert False


def total_number(G):
    V = tuple(G)
    for k in range(len(V)+1):
        for S0 in it.combinations(V, k):
            S = set(S0)
            if all(any(v in S for v in G[u]) for u in V):
                return k
    raise ValueError('isolated vertex')


def roman_minimum(G, alphabet=(0, 2, 3)):
    V = tuple(G)
    nbr = [tuple(V.index(v) for v in G[u]) for u in V]
    best = 3*len(V)+1
    opt = None
    for f in it.product(alphabet, repeat=len(V)):
        w = sum(f)
        if w >= best:
            continue
        if all((f[i] >= 2 or
                (f[i] == 1 and any(f[j] >= 2 for j in nbr[i])) or
                (f[i] == 0 and (any(f[j] == 3 for j in nbr[i]) or
                 sum(f[j] == 2 for j in nbr[i]) >= 2)))
               for i in range(len(V))):
            best, opt = w, dict(zip(V, f))
    assert opt is not None
    return best, opt


def witness_transfer(G, f):
    A = {v for v in G if f[v] == 2}
    B = {v for v in G if f[v] == 3}
    H = nx.Graph()
    H.add_nodes_from(A)
    witness = {}
    for z in G:
        if f[z] == 0 and not (set(G[z]) & B):
            u, v = sorted(set(G[z]) & A)[:2]
            H.add_edge(u, v)
            witness[frozenset((u, v))] = z
    I = {v for v in H if H.degree(v) == 0}
    H.remove_nodes_from(I)
    a, independent = independent_number(H)
    M = nx.max_weight_matching(H, maxcardinality=True)
    F = {frozenset(e) for e in M}
    covered = set().union(*F) if F else set()
    for u in set(H) - covered:
        F.add(frozenset((u, next(iter(H[u])))))
    assert len(F) == len(H)-len(M)
    S = B | (set(H)-independent) | {witness[e] for e in F}
    S |= {next(iter(G[u])) for u in B | I}
    assert all(set(G[v]) & S for v in G)
    assert len(S) <= 2*len(B)+len(I)+2*len(H)-a-len(M)
    if nx.check_planarity(G)[0]:
        assert nx.check_planarity(H)[0]
    assert max(dict(H.degree()).values(), default=0) <= max(dict(G.degree()).values(), default=0)
    return H, len(S), a, len(M)


def chromatic_number(G):
    V = sorted(G, key=lambda u: -G.degree(u))
    colors = {}
    def visit(i, q):
        if i == len(V):
            return True
        u = V[i]
        banned = {colors[v] for v in G[u] if v in colors}
        for c in range(q):
            if c in banned:
                continue
            colors[u] = c
            if visit(i+1, q):
                return True
            del colors[u]
        return False
    if not V:
        return 0
    for q in range(1, len(V)+1):
        colors.clear()
        if visit(0, q):
            return q
    assert False


def subdivision(t):
    H = nx.complete_graph(t)
    G = nx.Graph()
    G.add_nodes_from(range(t))
    for i, (u, v) in enumerate(H.edges(), t):
        G.add_edges_from(((u, i), (v, i)))
    return G


def main():
    counts = dict(atlas=0, no_ones=0, planar=0, subcubic=0, matching=0, sharp=0)
    for G in nx.graph_atlas_g():
        n = len(G)
        alpha, _ = independent_number(G)
        nu = len(nx.max_weight_matching(G, maxcardinality=True))
        q = max(3, chromatic_number(G))
        t = q if q % 2 else q-1
        assert 2*t*(alpha+nu) >= (t+1)*n
        counts['matching'] += 1
        if not n or min(dict(G.degree()).values()) == 0:
            continue
        dr, f = roman_minimum(G)
        gt = total_number(G)
        if n <= 5:
            assert roman_minimum(G, (0,1,2,3))[0] == dr
            counts['no_ones'] += 1
        H, k, a, m = witness_transfer(G, f)
        assert gt <= k and 4*gt <= 3*dr
        qh = max(3, chromatic_number(H))
        t = qh if qh % 2 else qh-1
        assert 4*t*gt <= (3*t-1)*dr
        if nx.check_planarity(G)[0]:
            assert 3*gt <= 2*dr
            counts['planar'] += 1
        D = max(dict(G.degree()).values())
        if D <= 3:
            assert 3*gt <= 2*dr
            counts['subcubic'] += 1
        t = max(3, D+1 - ((D+1)%2==0))
        assert 4*t*gt <= (3*t-1)*dr
        counts['atlas'] += 1
    for t in (3,5,7,9,11):
        G = subdivision(t)
        f = {v: 2 if v < t else 0 for v in G}
        H, k, a, m = witness_transfer(G, f)
        assert len(H) == t and H.number_of_edges() == t*(t-1)//2
        assert 2*k == 3*t-1
        if t <= 5:
            assert total_number(G) == k
        if t == 3:
            assert roman_minimum(G)[0] == 2*t
        counts['sharp'] += 1
    print('PASS:', ', '.join(f'{k}={v}' for k,v in counts.items()))


if __name__ == '__main__':
    main()
