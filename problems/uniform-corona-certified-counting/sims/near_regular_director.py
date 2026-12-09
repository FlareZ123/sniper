#!/usr/bin/env python3
"""Exact frontier DP and independent finite checks for the near-regular theorem.
Dependency: networkx 3.x. All arithmetic and counting are integral.
"""
from collections import defaultdict
from itertools import product
import random
import networkx as nx


def implication_dag(H, A, M, d):
    """Return condensation with *aggregated* positive weights and fixed bits."""
    A = set(A)
    degM = dict.fromkeys(H, 0)
    G = nx.DiGraph()
    G.add_nodes_from(H)
    for u, v in H.edges:
        a, b = (u, v) if u in A else (v, u)
        assert a in A and b not in A
        if frozenset((a, b)) in M:
            G.add_edge(b, a, weight=d-2)
            degM[a] += 1
            degM[b] += 1
        else:
            G.add_edge(a, b, weight=2)
    assert all(m <= 2 for m in degM.values())
    C = nx.condensation(G)
    c = C.graph['mapping']
    for u, v in C.edges:
        C[u][v]['weight'] = 0
    for u, v, data in G.edges(data=True):
        if c[u] != c[v]:
            C[c[u]][c[v]]['weight'] += data['weight']
    fixed = {}
    for u, m in degM.items():
        if m < 2:
            z = int(u in A)
            assert c[u] not in fixed or fixed[c[u]] == z
            fixed[c[u]] = z
    return C, fixed, degM


def max_2matching(H, A):
    A = set(A)
    B = set(H) - A
    s, t = object(), object()
    N = nx.DiGraph()
    N.add_nodes_from([s, t])
    N.add_edges_from((s, a, {'capacity': 2}) for a in A)
    N.add_edges_from((b, t, {'capacity': 2}) for b in B)
    N.add_edges_from((a, b, {'capacity': 1}) for a in A for b in H[a])
    val, flow = nx.maximum_flow(N, s, t)
    M = {frozenset((a, b)) for a in A for b in H[a] if flow[a][b]}
    assert val == len(M)
    return M


def frontier_count(C, fixed):
    order = list(nx.topological_sort(C))
    pos = {v: i for i, v in enumerate(order)}
    last = {v: max((pos[w] for w in C.successors(v)), default=-1) for v in C}
    dp = {(): 1}
    frontier = []
    max_live = 0
    max_weight = 0
    cross_weight = 0
    for i, v in enumerate(order):
        predecessors = list(C.predecessors(v))
        idx = {u: j for j, u in enumerate(frontier)}
        keep = [j for j, u in enumerate(frontier) if last[u] > i]
        v_live = last[v] > i
        out = defaultdict(int)
        for bits, count in dp.items():
            for z in ([fixed[v]] if v in fixed else [0, 1]):
                if any(bits[idx[u]] > z for u in predecessors):
                    continue
                state = tuple(bits[j] for j in keep) + ((z,) if v_live else ())
                out[state] += count
        dp = out
        frontier = [frontier[j] for j in keep] + ([v] if v_live else [])
        max_live = max(max_live, len(frontier))
        cross_weight += sum(C[v][w]['weight'] for w in C.successors(v))
        cross_weight -= sum(C[u][v]['weight'] for u in predecessors)
        assert cross_weight >= 0
        max_weight = max(max_weight, cross_weight)
    assert cross_weight == 0
    return dp.get((), 0), max_live, max_weight


def count(H, A, d=None, M=None):
    d = max(3, max((H.degree(v) for v in H), default=0)) if d is None else d
    assert d >= 3 and all(H.degree(v) <= d for v in H)
    A = set(A)
    M = max_2matching(H, A) if M is None else M
    h = d*len(H)-2*H.number_of_edges()
    D = 2*len(H)-2*len(M)
    assert d*D <= 2*h
    C, fixed, degM = implication_dag(H, A, M, d)
    ans, live, w = frontier_count(C, fixed)
    budget = (d*D+2*h)//2
    assert w <= budget and live <= budget//min(d-2, 2)
    assert ans > 0
    return ans, C, live, w, h, D


def brute(H):
    """Literal base objective, exhaustive over every X (not SCC assignments)."""
    pos = {v: i for i, v in enumerate(H)}
    masks = [(1 << pos[u]) | (1 << pos[v]) for u, v in H.edges]
    best = 2*len(H)+1
    count = 0
    for x in range(1 << len(H)):
        f = 2*x.bit_count() + sum((x & e) == 0 for e in masks)
        if f < best:
            best, count = f, 1
        elif f == best:
            count += 1
    return count


def mk_block(H, A, M, label, d, removed_kind):
    aa = [(label, 'a', i) for i in range(d)]
    bb = [(label, 'b', i) for i in range(d)]
    H.add_nodes_from(aa+bb)
    A.update(aa)
    for i, a in enumerate(aa):
        for j, b in enumerate(bb):
            if i == j == 0:
                continue
            H.add_edge(a, b)
            if (removed_kind == 'M' and (j-i) % d != 1) or (
                    removed_kind == 'U' and (j-i) % d in (1, 2)):
                M.add(frozenset((a, b)))
    assert removed_kind != 'M' or d == 3
    return aa[0], bb[0]


def cubic_chains(r, L):
    # r source B and r sink A defects, 2r directed chains of L blocks.
    assert r >= 1 and L >= 1
    H, A, M = nx.Graph(), set(), set()
    sources = [('source', i) for i in range(r)]
    sinks = [('sink', i) for i in range(r)]
    H.add_nodes_from(sources+sinks)
    A.update(sinks)
    for i in range(r):
        for side in range(2):
            old = sources[i]
            for j in range(L):
                a, b = mk_block(H, A, M, ('chain', i, side, j), 3, 'M')
                H.add_edge(old, a)
                M.add(frozenset((old, a)))
                old = b
            sink = sinks[(i+side) % r]
            H.add_edge(old, sink)
            M.add(frozenset((old, sink)))
    assert nx.is_connected(H)
    return H, A, M


def higher_chains(d, r, L):
    assert d >= 4 and r >= 1 and L >= 1
    H, A, M = nx.Graph(), set(), set()
    n = max(d, r)
    def core(label):
        aa = [(label, 'a', i) for i in range(n)]
        bb = [(label, 'b', i) for i in range(n)]
        H.add_nodes_from(aa+bb)
        A.update(aa)
        for i, a in enumerate(aa):
            for k in range(d):
                if k == 3 and i < r:
                    continue
                b = bb[(i+k) % n]
                H.add_edge(a,b)
                if k < 2:
                    M.add(frozenset((a,b)))
        return aa[:r], [bb[(i+3) % n] for i in range(r)]
    sa, sb = core('source')
    ta, tb = core('sink')
    for i in range(r):
        old = sa[i]
        for j in range(L):
            a,b = mk_block(H,A,M,('chain',i,j),d,'U')
            H.add_edge(old,b)  # U: A -> B
            old = a
        H.add_edge(old,tb[i])
    assert nx.is_connected(H)
    return H, A, M


def test():
    total = 0
    for a,b in [(1,1),(2,2),(3,3),(3,4)]:
        edges = list(product(range(a), range(a,a+b)))
        for mask in range(1<<len(edges)):
            H = nx.Graph()
            H.add_nodes_from(range(a+b))
            H.add_edges_from(e for i,e in enumerate(edges) if mask>>i&1)
            ans,*_ = count(H, range(a))
            assert ans == brute(H), (a,b,mask,ans,brute(H))
            total += 1
    rng = random.Random(20261209)
    for _ in range(300):
        a,b = rng.randint(1,5),rng.randint(1,5)
        H = nx.Graph()
        H.add_nodes_from(range(a+b))
        H.add_edges_from((u,v) for u in range(a) for v in range(a,a+b) if rng.random()<0.5)
        ans,*_ = count(H, range(a))
        assert ans == brute(H)
        total += 1
    print('exhaustive and seeded objective comparisons:', total)
    for r,L in product(range(1,6),[1,2,5,20]):
        H,A,M = cubic_chains(r,L)
        ans,C,live,w,h,D = count(H,A,3,M)
        assert h == 2*r and D == 0 and len(C) == 2*r*(L+1)
        assert ans >= (L+1)**(2*r)
        if r == 1:
            assert ans == (L+1)**2+2
        assert live <= h and w <= h
    for d,r,L in product([4,5,7],range(1,6),[1,2,5,20]):
        H,A,M = higher_chains(d,r,L)
        ans,C,live,w,h,D = count(H,A,d,M)
        assert h == 2*r and D == 0 and len(C) == r*L+2
        assert ans == (L+1)**r+2
        assert live <= r and w <= h
    print('constructed sharp exponent families: 80 cases PASS')

if __name__ == '__main__':
    test()
