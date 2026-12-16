"""Exact reference for ordered noncommuting clique-scope partition functions.
Python 3.11+, networkx 3.x. Run `python ordered_separator15.py`.
The optional exponential invariant audit is for tests, not the algorithm.
"""
from itertools import product, combinations
from random import Random
import networkx as nx


def zero(d):
    return (0,) * (d*d)


def identity(d):
    return tuple(int(i == j) for i in range(d) for j in range(d))


def add(a, b):
    return tuple(x+y for x, y in zip(a, b))


def mm(a, b, d):
    return tuple(sum(a[i*d+k]*b[k*d+j] for k in range(d))
                 for i in range(d) for j in range(d))


def keys(scope, q):
    return product(range(q), repeat=len(scope))


def event(scope, q, d, matrix=None):
    scope = tuple(scope)
    return (scope, {a: identity(d) if matrix is None else matrix()
                    for a in keys(scope, q)})


def flat(events):
    return [v for scope, _ in events for v in scope]


def clique(g, s):
    return all(g.has_edge(u, v) for u, v in combinations(s, 2))


def nonalternating(g, events):
    """Exponential independent oracle: no alternating anticomplete connected sets."""
    vs = list(g)
    word = flat(events)
    for mask in range(1, (1 << len(vs))-1):
        u = {v for i, v in enumerate(vs) if mask >> i & 1}
        if not nx.is_connected(g.subgraph(u)):
            continue
        forbidden = u | {w for v in u for w in g[v]}
        for v in nx.connected_components(g.subgraph(set(vs)-forbidden)):
            # Four linear runs iff some four anchors alternate cyclically.
            colors = [int(w in u) for w in word if w in u or w in v]
            runs = sum(a != b for a, b in zip(colors, colors[1:])) + bool(colors)
            if runs >= 4:
                return False
    return True


def separator(g, u, v, candidate):
    """Inclusion-minimal u-v separator contained in candidate."""
    s = set(candidate)
    assert not nx.has_path(g.subgraph(set(g)-s), u, v)
    for w in sorted(s):
        if not nx.has_path(g.subgraph(set(g)-(s-{w})), u, v):
            s.remove(w)
    return s


def neighborhood(g, c):
    return {w for v in c for w in g[v]}-c


def full_components(g, s):
    return [c for c in nx.connected_components(g.subgraph(set(g)-s))
            if neighborhood(g, c) == s]


def enumerate_table(g, events, boundary, allowed, q, d):
    vs = tuple(g)
    out = {a: zero(d) for a in keys(boundary, q)}
    # Constraints on pairs with both endpoints present only; they are predicates.
    constraints = [(scope, vals) for scope, vals in allowed.items()
                   if set(scope) <= set(vs)]
    for a in keys(vs, q):
        f = dict(zip(vs, a))
        if not all(tuple(f[v] for v in scope) in vals for scope, vals in constraints):
            continue
        acc = identity(d)
        for scope, tab in events:
            acc = mm(acc, tab[tuple(f[v] for v in scope)], d)
        b = tuple(f[v] for v in boundary)
        out[b] = add(out[b], acc)
    return out


def solve(g, k, events, boundary, allowed, q, d, stats, audit=False):
    """Boundary is a clique, explicitly mentioned in the first identity event.
    k is a chordal supergraph. No nonalternation assumption about k is used.
    Graph edges not in allowed are unconstrained. Each graph vertex occurs.
    """
    stats['nodes'] += 1
    assert set(g) == set(k) == set(flat(events))
    assert all(k.has_edge(*e) for e in g.edges)
    assert clique(g, boundary)
    assert events[0][0] == boundary
    assert all(clique(g, scope) for scope, _ in events)
    if audit:
        assert nonalternating(g, events)
    missing = next(((u, v) for u, v in combinations(k, 2) if not k.has_edge(u, v)), None)
    if missing is None:
        stats['leaf_width'] = max(stats['leaf_width'], len(k))
        return enumerate_table(g, events, boundary, allowed, q, d)
    u, v = missing
    t = separator(k, u, v, set(k)-{u, v})
    assert clique(k, t)
    s = separator(g, u, v, t)
    stats['max_separator'] = max(stats['max_separator'], len(s))
    full = full_components(g, s)
    assert len(full) >= 2
    g = g.copy()
    fill = [(a, b) for a, b in combinations(s, 2) if not g.has_edge(a, b)]
    stats['fill_edges'] += len(fill)
    g.add_edges_from(fill)
    if audit:
        assert nonalternating(g, events)
    # Choose the narrowest full component not touching the distinguished boundary.
    def span(c):
        inds = [i for i, (scope, _) in enumerate(events) if c.intersection(scope)]
        return min(inds), max(inds)
    eligible = [c for c in full if not c.intersection(boundary)]
    assert eligible
    c = min(eligible, key=lambda a: span(a)[1]-span(a)[0])
    lo, hi = span(c)
    assert lo > 0
    l = set(flat(events[lo:hi+1]))-s
    r = set(g)-s-l
    assert l and r and set(boundary) <= r | s
    assert c <= l and any(dcomp <= r for dcomp in full)
    assert all(not g.has_edge(a, b) for a in l for b in r)
    assert all(set(scope) <= l | s for scope, _ in events[lo:hi+1])
    assert all(set(scope) <= r | s for scope, _ in events[:lo]+events[hi+1:])
    stats['nested_splits'] += int(l != c)
    bs = tuple(sorted(s))
    inside = [event(bs, q, d)] + events[lo:hi+1]
    tab = solve(g.subgraph(l | s).copy(), k.subgraph(l | s).copy(), inside,
                bs, allowed, q, d, stats, audit)
    outside = events[:lo]+[(bs, tab)]+events[hi+1:]
    return solve(g.subgraph(r | s).copy(), k.subgraph(r | s).copy(), outside,
                 boundary, allowed, q, d, stats, audit)


def run(g, k, events, allowed, q, d, audit=False):
    assert nx.is_chordal(k) if k else True
    stats = dict(nodes=0, leaf_width=0, fill_edges=0, nested_splits=0, max_separator=0)
    events = [event((), q, d)]+events
    ans = solve(g, k, events, (), allowed, q, d, stats, audit)[()]
    mu = len(g)*(len(g)-1)//2-g.number_of_edges()
    assert stats['nodes'] <= 2*mu+1
    return ans, stats


def random_completion(g, rng):
    k = g.copy()
    remaining = set(g)
    order = list(g)
    rng.shuffle(order)
    for v in order:
        nbr = remaining.intersection(k[v])
        k.add_edges_from(combinations(nbr, 2))
        remaining.remove(v)
    return k


def random_instance(rng, n, contracted, q, d):
    h = list(range(n))
    rng.shuffle(h)
    r = [rng.randrange(i, n) for i in range(n)]
    base = nx.Graph()
    base.add_nodes_from(range(n))
    base.add_edges_from((i, j) for i in range(n) for j in range(i+1, r[i]+1)
                        if h[i] < h[j])
    owner = list(range(n))
    if contracted:
        ed = list(base.edges)
        rng.shuffle(ed)
        for i, j in ed:
            if owner[i] != owner[j] and rng.random() < .28:
                old, new = owner[j], owner[i]
                owner = [new if x == old else x for x in owner]
    g = nx.Graph()
    g.add_nodes_from(owner)
    g.add_edges_from((owner[i], owner[j]) for i, j in base.edges if owner[i] != owner[j])
    allowed = {}
    for v in g:
        if rng.random() < .25:
            allowed[(v,)] = {a for a in keys((v,), q) if rng.random() < .8}
    for u, v in g.edges:
        if rng.random() < .85:
            allowed[(u, v)] = {a for a in keys((u, v), q) if rng.random() < .75}
    def randmat():
        return tuple(rng.randrange(4) for _ in range(d*d))
    events = [event((v,), q, d, randmat) for v in owner]
    # Form adjacent clique-scope events by multiplying their factors pointwise.
    # This tests the theorem for genuinely nonsingleton initial scopes as well.
    i = 0
    while i+1 < len(events):
        a, ta = events[i]
        b, tb = events[i+1]
        scope = tuple(dict.fromkeys(a+b))
        if len(scope) <= 3 and clique(g, scope) and rng.random() < .3:
            tab = {}
            for k in keys(scope, q):
                f = dict(zip(scope, k))
                tab[k] = mm(ta[tuple(f[v] for v in a)], tb[tuple(f[v] for v in b)], d)
            events[i:i+2] = [(scope, tab)]
        else:
            i += 1
    return g, events, allowed


def main():
    rng = Random(1504042026)
    totals = dict(nodes=0, fill_edges=0, nested_splits=0, max_separator=0,
                  max_leaf_width=0, nonalternating_completion_failures=0)
    ncases = 1600
    for case in range(ncases):
        q = 3 if case % 5 == 0 else 2
        d = 3 if case % 7 == 0 else 2
        g, ev, allowed = random_instance(rng, rng.randrange(1, 10), bool(case % 2), q, d)
        assert nonalternating(g, ev)
        k = random_completion(g, rng)
        totals['nonalternating_completion_failures'] += int(not nonalternating(k, ev))
        exact = enumerate_table(g, ev, (), allowed, q, d)[()]
        ans, stats = run(g, k, ev, allowed, q, d, audit=True)
        assert ans == exact, (case, g.edges, ev, ans, exact)
        for key in ('nodes', 'fill_edges', 'nested_splits'):
            totals[key] += stats[key]
        totals['max_separator'] = max(totals['max_separator'], stats['max_separator'])
        totals['max_leaf_width'] = max(totals['max_leaf_width'], stats['leaf_width'])
    print(f'{ncases} exact noncommuting matrix/brute-force comparisons; {totals}')
    # A two-vertex separator with full components b,v and nonfull leaves.
    # The first full-component interval swallows the leaf w, testing nesting.
    g = nx.Graph()
    g.add_nodes_from(range(7))
    b, v, a, c, w, z1, z2 = range(7)
    g.add_edges_from([(b,a),(b,c),(v,a),(v,c),(w,a),(z1,a),(z2,a)])
    k = g.copy()
    k.add_edge(a,c)
    q, d = 2, 2
    ev = [event((x,), q, d, lambda: tuple(rng.randrange(4) for _ in range(d*d)))
          for x in [b,w,b,a,c,v,z1,z2,v]]
    ans, stats = run(g, k, ev, {}, q, d, audit=True)
    assert ans == enumerate_table(g, ev, (), {}, q, d)[()]
    assert stats['nested_splits'] >= 1
    print(f'nested full/nonfull split: {stats}')
    # A concrete arbitrary chordal completion violating nonalternation.
    g = nx.Graph()
    g.add_nodes_from(range(9))
    g.add_edges_from([(0,1),(0,5),(2,3),(2,4),(2,5),(2,6),(2,7),(4,5)])
    k = g.copy()
    k.add_edges_from([(1,5),(1,2),(1,3),(1,6),(3,6)])
    ev = [event((x,), q, d) for x in range(9)]
    assert nonalternating(g,ev) and nx.is_chordal(k) and not nonalternating(k,ev)
    assert run(g,k,ev,{},q,d,audit=True)[0] == enumerate_table(g,ev,(),{},q,d)[()]
    print('explicit arbitrary chordal completion obstruction: passed')
    # Large tree with repeated occurrences at nested anchor positions. The
    # clique-scope events put adjacent tree vertices together, so all supports
    # connected in the occurrence graph given by the depth-first walk.
    for n in (10, 40, 100, 250):
        g = nx.path_graph(n)
        q, d = 2, 2
        ev = [event((i, i+1), q, d) for i in range(n-1)]
        # Every assignment allowed; exact identity multiplied by 2**n.
        ans, stats = run(g, g, ev, {}, q, d, audit=n <= 10)
        assert ans == tuple(x*(2**n) for x in identity(d))
        print(f'path {n}: {stats}')

if __name__ == '__main__':
    main()
