#!/usr/bin/env python3
"""Exact (no hash keys) equal-side mixture census and sharp constructions."""
from collections import Counter, defaultdict, deque
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import argparse


def canon(adj, r, mark=-1, colors=None):
    def go(u, p):
        tag = (int(u == mark), 0 if colors is None else colors.get(u, 0))
        return (tag, tuple(sorted(go(v, u) for v in adj[u] if v != p)))
    return go(r, -1)


def adj_of(n, edges):
    a = [set() for _ in range(n)]
    for u, v in edges:
        a[u].add(v)
        a[v].add(u)
    return a


def tree_from_code(t):
    edges, parents = [], []
    def go(c, p):
        u = len(parents)
        parents.append(p)
        if p >= 0:
            edges.append((p, u))
        for z in c:
            go(z, u)
    go(t, -1)
    return edges, parents


@lru_cache(None)
def codes(n):
    if n == 1:
        return ((),)
    out = [(c,) for c in codes(n-1)]
    for i in range(1, (n-1)//2+1):
        j = n-1-i
        for x in codes(i):
            for y in codes(j):
                if i < j or x <= y:
                    out.append(tuple(sorted((x, y))))
    return tuple(sorted(set(out)))


def ancestors(par, u):
    out = []
    while u >= 0:
        out.append(u)
        u = par[u]
    return tuple(reversed(out))


def lca(p, q):
    k = 0
    while k+1 < min(len(p), len(q)) and p[k+1] == q[k+1]:
        k += 1
    return p[k], k


def all_chords(a, paths):
    chords = []
    for x, y in combinations(range(len(a)), 2):
        if len(a[x]) > 2 or len(a[y]) > 2 or len(paths[x]) != len(paths[y]):
            continue
        q, k = lca(paths[x], paths[y])
        path = frozenset(paths[x][k:] + paths[y][k:])
        assert len(path) >= 3
        o = canon(a, 0, colors={x: 1, y: 1})
        chords.append((x, y, q, path, o))
    return chords


def tree_at(a, r):
    n = len(a)
    dist = [-1]*n
    par = [-1]*n
    dist[r] = 0
    todo = deque([r])
    while todo:
        u = todo.popleft()
        for v in a[u]:
            if dist[v] < 0:
                dist[v] = dist[u]+1
                par[v] = u
                todo.append(v)
            elif dist[v] == dist[u]+1:
                assert par[v] == u, (r, u, v, par[v], 'nongeodetic')
    assert min(dist) >= 0
    return adj_of(n, ((u, p) for u, p in enumerate(par) if p >= 0))


def deck(n, edges, mark=0):
    a = adj_of(n, edges)
    return Counter(canon(tree_at(a, r), r, mark) for r in range(n))


def key(c):
    assert all(v > 0 for v in c.values())
    return tuple(sorted(c.items()))


def ce(e):
    return e[:2]


def census(max_n):
    trees = split_cases = conc_cases = mixtures = ambiguous = 0
    for n in range(3, max_n+1):
        local = [0]*5
        for t in codes(n):
            if len(t) != 2:
                continue
            edges, par = tree_from_code(t)
            a = adj_of(n, edges)
            paths = [ancestors(par, u) for u in range(n)]
            ch = all_chords(a, paths)
            if not ch:
                continue
            local[0] += 1
            base = deck(n, edges)
            orbits = {}
            for e in ch:
                if e[4] not in orbits:
                    orbits[e[4]] = deck(n, edges + [ce(e)])
            by_pair = {}
            by_deck = {}
            for x, y in combinations_with_replacement(sorted(orbits), 2):
                k = key(orbits[x] + orbits[y])
                pair = (x, y)
                assert k not in by_deck or by_deck[k] == pair
                by_pair[pair] = k
                by_deck[k] = pair
                local[1] += 1
            expected, observed = defaultdict(set), defaultdict(dict)
            for e, f in combinations(ch, 2):
                if e[3] & f[3]:
                    continue
                q1, q2 = e[2], f[2]
                _, k = lca(paths[q1], paths[q2])
                parallel = k+1 < min(len(paths[q1]), len(paths[q2]))
                pair = tuple(sorted((e[4], f[4])))
                c1 = canon(a, 0, colors={e[0]: 1, e[1]: 1, f[0]: 2, f[1]: 2})
                c2 = canon(a, 0, colors={e[0]: 2, e[1]: 2, f[0]: 1, f[1]: 1})
                typ = min(c1, c2)
                dc = key(deck(n, edges + [ce(e), ce(f)]) + base)
                local[2] += 1
                if parallel:
                    expected[pair].add(k)
                    assert dc == by_pair[pair], (n, 'parallel', e, f)
                    if k in observed[pair]:
                        assert observed[pair][k] == typ
                    observed[pair][k] = typ
                else:
                    assert dc not in by_deck, (n, 'serial collision', e, f)
            for pair, depths in expected.items():
                assert set(observed[pair]) == depths
                assert len(set(observed[pair].values())) == len(depths)
                assert 4*2**len(depths) <= n+1
                if len(depths) >= 2:
                    assert n != 4*2**len(depths)
            local[3] += len(by_pair)
            local[4] += len(expected)
        trees += local[0]
        split_cases += local[1]
        conc_cases += local[2]
        mixtures += local[3]
        ambiguous += local[4]
        print('n', n, 'H/split/concentrated/mixtures/ambiguous', *local, flush=True)
    print('census PASS', trees, split_cases, conc_cases, mixtures, ambiguous, flush=True)


def sharp_side(f, short):
    site = ((), ())
    if short:
        # q has two children x,y; each has one binary-root child.
        site = ((((), ()),), (((), ()),))
    t = site
    for _ in range(f):
        t = (t, t)
    edges, par = tree_from_code(t)
    paths = [ancestors(par, u) for u in range(len(par))]
    sites = [u for u in range(len(par)) if len(paths[u]) == f+1]
    ch = []
    for q in sites:
        x, y = [u for u, p in enumerate(par) if p == q]
        ch.append((x, y, q))
    return edges, par, paths, ch


def max_segment(a, marker):
    # Augment by a temporary stub, but count paths wholly inside the side.
    degree = [len(z)+(u == marker) for u,z in enumerate(a)]
    best = 0
    for u in range(len(a)):
        for v in a[u]:
            p, w, length = u, v, 1
            while degree[w] == 2:
                nxt = [z for z in a[w] if z != p]
                if not nxt:
                    break
                p, w, length = w, nxt[0], length+1
            best = max(best, length)
    return best


def verify_conditions(n, edges, e, f, d):
    a = adj_of(n, edges)
    degree = [len(z)+(u == 0) for u,z in enumerate(a)]
    alpha = {}
    for u in range(1, n):
        if degree[u] == 2:
            alpha[u] = 0
        elif degree[u] == 1:
            v, p, k = u, -1, 0
            while True:
                w, = [z for z in a[v] if z != p]
                p, v, k = v, w, k+1
                if degree[v] != 2:
                    break
            alpha[u] = k
    depth = [-1]*n
    depth[0] = 0
    todo = deque([0])
    while todo:
        u = todo.popleft()
        for v in a[u]:
            if depth[v] < 0:
                depth[v] = depth[u]+1
                todo.append(v)
    k = d//2
    for u in alpha:
        for v in alpha:
            if k+depth[u] == d-k+depth[v]:
                assert 1+alpha[u]+alpha[v] < d
    for chord in (e, f):
        g = adj_of(n, edges+[chord])
        for r in range(n):
            assert max_segment(tree_at(g,r),0) < d


def glued(n, edges, left, right, d):
    far = [(u+n,v+n) for u,v in edges+right]
    mid = [0]+list(range(2*n, 2*n+d-1))+[n]
    return edges+left+far+list(zip(mid,mid[1:]))


def sharp(max_f):
    for d in (3,4,5):
        for f in range(1,max_f+1):
            if d==3 and f>3:
                continue
            edges, par, paths, ch = sharp_side(f,d==3)
            n = len(par)
            assert n == (10 if d==3 else 4)*2**f-1
            e = ch[0][:2]
            verify_conditions(n, edges, e, e, d)
            whole = 2*n+d-1
            target = deck(whole,glued(n,edges,[e],[e],d),-1)
            base = deck(n,edges)
            un = deck(n,edges+[e])
            depths = set()
            for v in ch[1:]:
                _, k = lca(paths[ch[0][2]],paths[v[2]])
                if k in depths:
                    continue
                depths.add(k)
                g = glued(n,edges,[e,v[:2]],[],d)
                assert deck(whole,g,-1)==target
                assert deck(n,edges+[e,v[:2]])+base==un+un
            assert depths==set(range(f))
            print('sharp PASS d/f/m/N/F',d,f,n,whole,f+1,flush=True)


def padded_side(f, d, extra):
    edges, par, _, ch = sharp_side(f,d==3)
    old_n = len(par)
    nxt = old_n
    top = 0
    def vertex():
        nonlocal nxt
        u = nxt
        nxt += 1
        return u
    def add_branch(parent, order):
        assert order >= 1 and order % 2 == 1
        root = vertex()
        edges.append((parent,root))
        if order > 1:
            add_branch(root,1)
            add_branch(root,order-2)
    def wrap(unary=False, spare=1):
        nonlocal top
        p = vertex()
        if unary:
            w = vertex()
            edges.extend(((p,w),(w,top)))
        else:
            edges.append((p,top))
        add_branch(p,spare)
        top = p
    if extra == 1:
        assert f == 1 and d >= 5
        q = ch[0][2]
        edges.remove((0,q))
        w = vertex()
        edges.extend(((0,w),(w,q)))
    elif extra >= 2 and d >= 4:
        odd = extra % 2
        wrap(bool(odd),extra-1-odd)
    elif extra >= 2:
        k, rem = divmod(extra+1,3)
        assert k >= 1
        wrap(rem == 1,3 if rem == 2 else 1)
        for _ in range(k-1):
            wrap(True,1)
    assert nxt == old_n+extra
    ren = {top:0, **{u:i+1 for i,u in enumerate(v for v in range(nxt) if v != top)}}
    return nxt, [(ren[u],ren[v]) for u,v in edges], [tuple(ren[u] for u in e) for e in ch]


def padding(max_f):
    cases = 0
    for d in (3,4,5):
        for f in range(1,min(max_f,3)+1):
            extras = [0]+list(range(2,19))
            if d >= 5 and f == 1:
                extras.append(1)
            for extra in extras:
                n, edges, ch = padded_side(f,d,extra)
                verify_conditions(n,edges,ch[0][:2],ch[-1][:2],d)
                if extra == 1:
                    assert n == 8
                cases += 1
    print('padding PASS',cases,flush=True)


if __name__ == '__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-n',type=int,default=11)
    ap.add_argument('--max-f',type=int,default=3)
    args=ap.parse_args()
    census(args.max_n)
    sharp(args.max_f)
    padding(args.max_f)
