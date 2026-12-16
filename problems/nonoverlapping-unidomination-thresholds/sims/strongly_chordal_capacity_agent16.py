"""Exact small-graph checks for the sharp strongly chordal U capacity theorem."""
import itertools
import random
import networkx as nx


def neighborhoods(g):
    return {v: set(g[v]) | {v} for v in g}


def simple_vertices(g):
    N = neighborhoods(g)
    return [v for v in g if all(N[x] <= N[y] or N[y] <= N[x]
                               for x, y in itertools.combinations(N[v], 2))]


def is_strongly_chordal(g):
    h = g.copy()
    while h:
        vv = simple_vertices(h)
        if not vv:
            return False
        h.remove_node(vv[0])
    return True


def block_partition(g):
    h = g.copy()
    blocks = []
    while h:
        vv = simple_vertices(h)
        if not vv:
            return None
        v = vv[0]
        k = set(h[v]) | {v}
        blocks.append((v, k))
        h.remove_nodes_from(k)
    return blocks


def unique_score(g, D):
    N = neighborhoods(g)
    counts = [len(N[v] & D) for v in g]
    return sum(c == 1 for c in counts) if all(counts) else -1


def max_u(g):
    N = [sum(1 << x for x in set(g[v]) | {v}) for v in range(len(g))]
    best = 0
    for D in range(1, 1 << len(g)):
        score = 0
        for m in N:
            c = m & D
            if not c:
                break
            score += (c & (c - 1)) == 0
        else:
            best = max(best, score)
    return best


def alpha_two_witness(h, v, K):
    B = set(h) - K
    assert B and all(h.has_edge(x, y) for x, y in itertools.combinations(B, 2))
    for x in h:
        if h.degree(x) == len(h) - 1:
            return {x}
    y = next(y for y in B if not (set(h[y]) & K))
    return {v, y}


def block_witness(h, K):
    N = neighborhoods(h)
    u = max(K, key=lambda x: len(N[x]))
    assert all(N[x] <= N[u] for x in K)
    residual = h.copy()
    I = set()
    while set(residual) - K:
        v = next(v for v in residual if v not in K and
                 all(residual.has_edge(x, y) for x, y in itertools.combinations(residual[v], 2)))
        if not (set(h[v]) & I):
            I.add(v)
        residual.remove_node(v)
    return {u} | (I - N[u])


def check(g, exhaustive=True):
    g = nx.convert_node_labels_to_integers(g)
    if not g or not is_strongly_chordal(g):
        return False
    blocks = block_partition(g)
    assert blocks is not None
    a = len(blocks)
    if a == 1:
        assert g.number_of_edges() == len(g)*(len(g)-1)//2
        return True
    T = 0
    prior = set()
    h = g.copy()
    for i, (v, K) in enumerate(blocks):
        if i == a - 2:
            D = alpha_two_witness(h, v, K)
            assert unique_score(h, D) == len(h)
            T = max(T, unique_score(g, D | prior))
            assert unique_score(g, D | prior) >= i + len(h)
        else:
            D = block_witness(h, K)
            score = unique_score(g, D | prior)
            assert score >= a - 1 + len(K)
            T = max(T, score)
        prior.add(v)
        h.remove_nodes_from(K)
    assert len(g) <= 1 + (a-1)*(T-a+1)
    assert len(g) <= 1 + T*T//4
    if exhaustive:
        U = max_u(g)
        assert T <= U
        assert len(g) <= 1 + (a-1)*(U-a+1)
        assert len(g) <= 1 + U*U//4
    return True


def random_strongly_chordal(n, rng):
    # Add a new simple vertex whose neighbor set is a chain of closed neighborhoods.
    g = nx.Graph()
    for v in range(n):
        N = neighborhoods(g)
        order = list(g)
        rng.shuffle(order)
        K = []
        for x in order:
            if rng.random() < 0.8 and all(N[x] <= N[y] or N[y] <= N[x] for y in K):
                K.append(x)
        g.add_node(v)
        g.add_edges_from((v, x) for x in K)
    return g


def extremal(a, q):
    # alpha=a, U=a+q, n=1+(a-1)*(q+1) for a>=2, q>=1.
    # m=a-1 independent vertices; a clique with one empty pattern, q copies of each singleton.
    m = a - 1
    g = nx.empty_graph(m)
    C = list(range(m, m + 1 + m*q))
    g.add_nodes_from(C)
    g.add_edges_from(itertools.combinations(C, 2))
    for i in range(m):
        g.add_edges_from((i, m+1+i*q+j) for j in range(q))
    return g


def main():
    atlas = sum(check(g) for g in nx.graph_atlas_g())
    rng = random.Random(20261202)
    random_count = 0
    for n in range(1, 15):
        for _ in range(40):
            assert check(random_strongly_chordal(n, rng))
            random_count += 1
    extremal_count = 0
    for a in range(2, 9):
        for q in range(1, 9):
            g = extremal(a, q)
            assert len(g) == 1+(a-1)*(q+1)
            assert len(block_partition(g)) == a
            assert nx.is_connected(g)
            assert check(g, exhaustive=len(g)<=16)
            if len(g)<=16:
                assert max_u(g) == a+q
            extremal_count += 1
    print(f'{atlas} atlas, {random_count} random, {extremal_count} extremal checks PASS')


if __name__ == '__main__':
    main()
