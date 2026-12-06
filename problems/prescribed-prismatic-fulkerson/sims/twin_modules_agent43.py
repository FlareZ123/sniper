#!/usr/bin/env python3
"""Exact diagnostics for even-module parity and explicit prism realizations.
No experimental premise in the analytic module theorem. Standard library only.
"""
from itertools import permutations, product
from random import Random


def good(adj):
    n = len(adj)
    assert n % 2 == 0
    for col in product(range(3), repeat=n):
        sig = [col.count(t) % 2 for t in range(3)]
        if sum(sig) != 2:
            continue
        deg = [sum(col[u] != col[v] for u in adj[v]) % 2 for v in range(n)]
        if not any(deg) or all(deg[v] == sig[col[v]] for v in range(n)):
            return True
    return False


def graph(n, edges):
    a = [set() for _ in range(n)]
    for u, v in edges:
        a[u].add(v)
        a[v].add(u)
    return a


def join_module(a, b, neigh):
    m, n = len(a), len(b)
    g = [set(x) for x in a] + [{v + m for v in x} for x in b]
    for u in range(m):
        for v in neigh:
            g[u].add(m + v)
            g[m + v].add(u)
    return g


def blue_order(k, perm):
    return [0, 4*k+2] + [v for j in perm for v in (4*j, 4*j-2, 4*j+1, 4*j-1)] + [1]


def chord_graph(red, blue):
    n = len(red)
    orders = [red[1:], blue[1:]]
    single, d, twists = {}, [], []
    for l, order in enumerate(orders):
        for i in range(0, n-1, 2):
            a, b = (l, order[i]), (l, order[i+1])
            single[a] = b
            single[b] = a
        for i in range(1, n-2, 2):
            d.append(((l, order[i]), (l, order[i+1])))
        twists.append(((l, order[0]), (l, order[-1])))
    d += twists
    start = (0, red[1]); word = []; v = start
    while True:
        word.extend([v, single[v]])
        w = single[v]; v = (1-w[0], w[1])
        if v == start:
            break
        assert len(word) < 2*(n-1)
    assert len(set(word)) == len(word) == 2*(n-1)
    pos = {v: i for i,v in enumerate(word)}
    ends = [sorted((pos[u],pos[v])) for u,v in d]
    edges = []
    for i,(a,b) in enumerate(ends):
        for j in range(i):
            c,e = ends[j]
            if (a<c<b) != (a<e<b):
                edges.append((i,j))
    return d, graph(len(d), edges)


def check_prism(k, perm):
    n = 4*k+3
    r, b = list(range(n)), blue_order(k,perm)
    d, a = chord_graph(r,b)
    ix = {frozenset(e):i for i,e in enumerate(d)}
    groups = []
    for j in range(1,k+1):
        r0, b0, b1, r1 = [ix[frozenset(((l,u),(l,v)))] for l,u,v in
          ((0,4*j-2,4*j-1),(1,4*j,4*j-2),(1,4*j+1,4*j-1),(0,4*j,4*j+1))]
        block = [r0,b0,b1,r1]; groups.append(block)
        e = {frozenset((i,h)) for i in block for h in a[i] if h in block}
        # P4 on the four ordinary symbols, independent of the block permutation.
        assert e == {frozenset((r0,b1)),frozenset((b0,b1)),frozenset((b0,r1))}
        for i in block:
            assert len(a[i] & {len(d)-2,len(d)-1}) == 2
    p,q = len(d)-2,len(d)-1
    assert q not in a[p]
    at = {j:i for i,j in enumerate(perm)}
    for i in range(k):
        for j in range(i+1,k):
            expected = at[i+1] < at[j+1]
            assert all((v in a[u]) == expected for u in groups[i] for v in groups[j])
    # Four singletons from a whole block; complementary class has all odd gaps.
    omitted = set(range(2,6))
    for order in (r,b):
        keep = [i for i,x in enumerate(order) if x not in omitted]
        assert all((keep[(i+1)%len(keep)]-keep[i]) % n % 2 == 1 for i in range(len(keep)))
    if k <= 2:
        reduced = [x - {p,q} for x in a[:-2]]
        assert not good(reduced)


def main():
    p4 = graph(4,[(0,1),(1,2),(2,3)])
    assert not good(p4)
    rng = Random(43)
    cnt = 0
    for m,n in ((2,2),(2,4),(4,2),(4,4)):
        for _ in range(80):
            a,b = [graph(k,[(i,j) for i in range(k) for j in range(i) if rng.randrange(2)]) for k in (m,n)]
            g = join_module(a,b,[i for i in range(n) if rng.randrange(2)])
            assert good(g) == (good(a) or good(b))
            cnt += 1
    # Exhaustively check the P4 module with every two- and four-vertex outside graph and attachment.
    exact = 0
    for n in (2,4):
        es = [(i,j) for i in range(n) for j in range(i)]
        for mask in range(1<<len(es)):
            b = graph(n,[e for i,e in enumerate(es) if mask>>i&1])
            gb = good(b)
            for z in range(1<<n):
                assert good(join_module(p4,b,[i for i in range(n) if z>>i&1])) == gb
                exact += 1
    prs = 0
    for k in range(1,7):
        for perm in permutations(range(1,k+1)):
            check_prism(k,perm); prs += 1
    for k in (10,30,100):
        p = list(range(1,k+1)); rng.shuffle(p); check_prism(k,p); prs += 1
    print(f'PASS: {cnt} seeded module comparisons, {exact} exact P4 attachment comparisons, {prs} explicit prism reconstructions')

if __name__ == '__main__':
    main()
