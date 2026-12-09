"""Finite diagnostics for the chordal full-cover exact capacity theorem."""
from itertools import combinations
from math import comb
import random
import networkx as nx


def B(m):
    return comb(m, m//2)


def cap(t):
    if t <= 3:
        return t
    return t-2+2*B(t-2) if t % 2 == 0 else t-1+B(t-1)


def exact(g):
    n = len(g)
    N = [sum(1 << x for x in set(g[v]) | {v}) for v in range(n)]
    a, U, R = 0, 0, []
    for mask in range(1, 1 << n):
        score, dom, indep = 0, True, True
        for i, nb in enumerate(N):
            c = mask & nb
            if not c:
                dom = False
            elif not c & (c-1):
                score += 1
            elif mask & (1 << i):
                indep = False
        if dom:
            U = max(U, score)
        if indep:
            k = mask.bit_count()
            if k > a:
                a, R = k, [mask]
            elif k == a:
                R.append(mask)
    return a, U, R, N


def max_chain(m, pats):
    w = [0]*(1 << m)
    for p in pats:
        w[p] += 1
    d = w.copy()
    for s in range(1, len(w)):
        d[s] += max(d[s ^ (1 << j)] for j in range(m) if s & (1 << j))
    return d[-1]


def check(g, counts):
    g = nx.convert_node_labels_to_integers(g)
    if not g or not nx.is_chordal(g):
        return
    a, U, R, N = exact(g)
    q = U-a
    assert q >= 0 and len(g) <= cap(U)
    if a <= 2:
        assert U == len(g)
    if q <= 2:
        assert len(g) <= a+q*B(a)
    else:
        assert len(g) <= a+q*sum(B(j) for j in range(a)) <= cap(U)
    deg = [sum((I ^ I2).bit_count() == 2 for I2 in R) for I in R]
    assert max(deg) <= q
    if max(deg) > 2:
        return
    Rg = nx.Graph()
    Rg.add_nodes_from(range(len(R)))
    Rg.add_edges_from((i,j) for i,j in combinations(range(len(R)),2) if (R[i]^R[j]).bit_count()==2)
    assert nx.is_connected(Rg)
    y, j = 0, (1 << len(g))-1
    for I in R:
        y |= I
        j &= I
    J = [i for i in g if j & (1 << i)]
    F = g.subgraph([i for i in g if (y & ~j) & (1 << i)]).copy()
    r = a-len(J)
    if not F:
        kind = 'fixed'
    elif nx.is_isomorphic(F, nx.path_graph(2*r)):
        kind = 'path'
        assert q >= r
    elif nx.is_isomorphic(F, nx.complete_graph(3)):
        kind = 'triangle'
        assert q >= 2
    elif nx.is_isomorphic(F, nx.disjoint_union(nx.complete_graph(2),nx.complete_graph(2))):
        kind = '2K2'
        assert q >= 2
    else:
        raise AssertionError(('flexible classification',list(g.edges()),R,list(F.edges())))
    counts[kind] = counts.get(kind, 0)+1
    if q <= 2:
        pats = []
        for x in g:
            if y & (1 << x):
                continue
            assert all((N[x] & I).bit_count() >= 2 for I in R)
            pats.append(sum(1 << p for p,v in enumerate(J) if g.has_edge(x,v)))
        c = max_chain(len(J), pats)
        if kind == 'fixed':
            assert c <= q
        elif kind == 'triangle':
            assert c <= 2
        elif r == 1:
            assert c <= (1 if q==1 else 3)
        else:
            assert q==2 and r==2 and c <= 6
        counts['q<=2'] = counts.get('q<=2',0)+1


def random_chordal(n, rng):
    g = nx.Graph()
    for v in range(n):
        vs = list(g)
        rng.shuffle(vs)
        K = []
        for x in vs:
            if rng.random() < 0.8 and all(g.has_edge(x,y) for y in K):
                K.append(x)
        g.add_node(v)
        g.add_edges_from((v,x) for x in K)
    return g


def split(m, q):
    g = nx.empty_graph(m)
    X = [A for A in combinations(range(m),(m+1)//2) for _ in range(q)]
    C = list(range(m,m+len(X)))
    g.add_nodes_from(C)
    g.add_edges_from(combinations(C,2))
    for x,A in zip(C,X):
        g.add_edges_from((x,v) for v in A)
    return g


def main():
    counts = {}
    atlas = [g for g in nx.graph_atlas_g() if g and nx.is_chordal(g)]
    for g in atlas:
        check(g,counts)
    rng = random.Random(20261202)
    for n in range(1,15):
        for _ in range(35):
            check(random_chordal(n,rng),counts)
    split_count = 0
    for m in range(3,6):
        for q in (1,2):
            g=split(m,q)
            if len(g)<=20:
                a,U,_,_=exact(g)
                assert a==m and U==m+q and len(g)==a+q*B(a)
                check(g,counts)
                split_count += 1
    arithmetic = 0
    for a in range(1,301):
        S=sum(B(j) for j in range(a))
        for q in range(3,101):
            assert a+q*S <= cap(a+q)
            arithmetic += 1
    print(f'{len(atlas)} atlas, {14*35} random, {split_count} split examples, {arithmetic} arithmetic cases PASS')
    print(counts)


if __name__ == '__main__':
    main()
