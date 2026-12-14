"""Independent exact regression for the 1-KE joint-invariant spectrum.
All independent sets are enumerated, and matching sizes are computed independently
with NetworkX's exact unweighted maximum-matching algorithm. No use of the formula
under test to obtain any of the invariants or good vertices.
"""
from itertools import combinations
import networkx as nx


def independent_sets(g):
    v = list(g)
    yield frozenset()
    for i in range(1, len(v) + 1):
        for a in combinations(v, i):
            if all(not g.has_edge(x, y) for x, y in combinations(a, 2)):
                yield frozenset(a)


def neighborhood(g, a):
    return set().union(*(g[x] for x in a)) if a else set()


def matching(g):
    return len(nx.max_weight_matching(g, maxcardinality=True))


def invariants(g):
    n, mu = len(g), matching(g)
    ind = list(independent_sets(g))
    alpha = max(map(len, ind))
    if n != alpha + mu + 1:
        return None
    maxind = [a for a in ind if len(a) == alpha]
    core = set.intersection(*(set(a) for a in maxind))
    d = max(len(a) - len(neighborhood(g, a)) for a in ind)
    critical = [a for a in ind if len(a) - len(neighborhood(g, a)) == d]
    p = max(map(len, critical))
    dia = set().union(*critical)
    good = {v for v in g if v not in core and matching(g.subgraph(set(g) - {v})) == mu}
    return (n, mu, d, p, len(core), len(dia), len(good)), core, dia, good


def permitted(n, mu, d, p, xi, beta, rho):
    s = n - 2*mu
    eps = s-d
    b, t = p-d, xi-d
    m = mu-b
    if not (eps in (0, 1) and min(s, d, b, t) >= 0 and m >= 2-eps):
        return False
    a, h = m-1+eps, 2*m+eps
    cmax = a if a >= 2 else 0
    k = beta-p
    return (t <= b+cmax and 0 <= k <= b-max(0,t-cmax)
            and rho == eps*(h+b-t-k))


def construct(m, eps, d, b, t, k):
    a, h = m-1+eps, 2*m+eps
    cmax = a if a >= 2 else 0
    c = min(cmax, t)
    ca = t-c
    r = b-ca-k
    assert min(c, ca, r, k) >= 0
    # H: join c isolated vertices and a-c independent K2 components to clique Q.
    g = nx.empty_graph(h)
    fsize = 2*a-c
    for i in range(a-c):
        g.add_edge(c+2*i, c+2*i+1)
    q = list(range(fsize, h))
    g.add_edges_from(combinations(q, 2))
    g.add_edges_from((x,y) for x in range(fsize) for y in q)
    u = q[0]  # outside core(H), including a=1 case
    g.add_nodes_from(range(h, h+d+2*b))
    for i in range(b):
        leaf, center = h+d+2*i, h+d+2*i+1
        g.add_edge(leaf, center)
        if i < ca:
            g.add_edges_from((center, x) for x in range(h))
        elif i < ca+r:
            g.add_edge(center,u)
    return g


def main():
    atlas = 0
    for g in nx.graph_atlas_g():
        v = invariants(g)
        if v is None:
            continue
        tup, core, dia, good = v
        assert permitted(*tup), (list(g.edges()), tup)
        n, mu, d, p, xi, beta, rho = tup
        eps = n-2*mu-d
        pred = set(g)-core-neighborhood(g,dia) if eps else set()
        assert good == pred
        atlas += 1
    count = 0
    # Every permitted tuple of bounded n, not just random sample.
    for eps in (0,1):
      for m in range(2-eps, 7):
       h = 2*m+eps
       a = m-1+eps
       cmax = a if a>=2 else 0
       for d in range(13-h):
        for b in range((12-h-d)//2+1):
         for t in range(b+cmax+1):
          for k in range(b-max(0,t-cmax)+1):
           g = construct(m,eps,d,b,t,k)
           p = d+b
           target = (h+d+2*b,m+b,d,p,d+t,p+k,eps*(h+b-t-k))
           assert permitted(*target)
           actual = invariants(g)
           assert actual is not None and actual[0] == target,(target,actual)
           count += 1
    print(f'{atlas} atlas 1-KE types; {count} complete admissible tuples with n<=12; PASS')

if __name__ == '__main__':
    main()
