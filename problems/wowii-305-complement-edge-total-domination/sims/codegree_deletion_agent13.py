import random
import itertools
import networkx as nx

def gamma_t(g):
    n = len(g)
    adj = [sum(1 << y for y in g[x]) for x in range(n)]
    full = (1 << n) - 1
    for k in range(2, n + 1):
        for s in itertools.combinations(range(n), k):
            mask = 0
            for x in s:
                mask |= adj[x]
            if mask == full:
                return k
    raise AssertionError('no total dominating set')

def tds(g, s):
    return all(set(g[x]) & s for x in g)

def rooted(g, u):
    a = set(g[u])
    b = set(g) - a - {u}
    p = set(a)
    for x in sorted(a):
        if p - {x} and all(set(g[y]) & (p - {x}) for y in b):
            p.remove(x)
    if b:
        alt = {min(set(g[y]) & a) for y in b}
        p = min((p, alt), key=len)
    else:
        p = {min(a)}
    return p | {u}

def check(g):
    g = nx.convert_node_labels_to_integers(g)
    n = len(g)
    nonedges = list(nx.non_edges(g))
    if not nonedges:
        return False
    u, v = min(nonedges, key=lambda e: len(set(g[e[0]]) & set(g[e[1]])))
    w = set(g[u]) & set(g[v])
    m = len(w)
    q = n-m
    h = nx.complement(g)
    assert q == max(len(set(h[x]) | set(h[y])) for x,y in h.edges)
    t = gamma_t(g)
    assert t <= (2*q+2)//3
    if m == 0:
        assert t <= 2*n//3
        return True
    k = g.copy()
    k.remove_nodes_from(w-{min(w)})
    assert nx.diameter(k) == 2
    s = rooted(k,u)
    assert tds(k,s) and tds(g,s) and len(s) <= q//2+1
    if q >= 5:
        assert t <= (q+1)//2
        if q % 2 == 0 and len(s) > q//2:
            s = rooted(k,v)
            if len(s) > q//2:
                a = set(k[u]); b = set(k)-a-{u}
                multi = [x for x in a if len(set(k[x]) & b) >= 2]
                if multi:
                    x = multi[0]
                    s = {u,x} | {min(set(k[y])&a) for y in b-set(k[x])}
                else:
                    assert all(len(set(k[x])&b)==1 for x in a)
                    av = next(iter(set(k[v])&a))
                    assert set(k[v])&b == b-{v}
                    s = {u,av,v}
            assert tds(g,s) and len(s)<=q//2
    if t >= 3:
        assert nx.diameter(h) <= 2 and max(dict(h.degree()).values()) <= q-2
        assert n <= 1+(q-2)**2
    if q in (2,3):
        assert t == 2
    if q == 4 and t==3:
        assert nx.is_isomorphic(g,nx.cycle_graph(5))
    return True

if __name__ == '__main__':
    atlas = [g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_connected(g)]
    a = sum(check(g) for g in atlas)
    rng = random.Random(305)
    b = 0
    for _ in range(600):
        n = rng.randrange(3,13)
        g = nx.gnp_random_graph(n,rng.uniform(.15,.95),seed=rng.randrange(2**32))
        if nx.is_connected(g):
            b += check(g)
    for r in range(2,6):
        g = nx.path_graph(r)
        g.add_edges_from((i,r+2*i) for i in range(r))
        g.add_edges_from((r+2*i,r+2*i+1) for i in range(r))
        assert check(g) and gamma_t(g)==2*r
    for p in range(2,4):
        g = nx.convert_node_labels_to_integers(nx.cartesian_product(nx.complete_graph(p),nx.complete_graph(p)))
        assert check(g) and gamma_t(g)==p
    print(f'PASS {a} atlas, {b} seeded connected noncomplete, 4 coronas, 2 rook graphs')
