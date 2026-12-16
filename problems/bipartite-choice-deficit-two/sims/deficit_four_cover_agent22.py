#!/usr/bin/env python3
"""Exact fixed-incidence deficit-four right-cover count (s >= 10).

Requires networkx >= 3 (integer network simplex); no floating-point LP.
The compressed binary-support dual is the dual of an integral demand
edge cover. See the accompanying manuscript for the proof.
"""
from itertools import combinations, product
from math import comb, prod
import networkx as nx


def punctured_cover(g, a, b, exceptional):
    """g interchangeable axes of (a ordinary,b special) and exceptional axes.
    Return exact minimum # coordinate projections covering nonempty support.
    All axis alphabet sizes positive; all ordinary/special counts positive.
    """
    exceptional = tuple(exceptional)
    t = len(exceptional)
    nodes = [(h, mask) for h in range(g+1) for mask in range(1 << t)
             if h or mask]
    need = {v: comb(g, v[0]) for v in nodes}
    cap = sum(need.values())
    source, sink = 'source', 'sink'
    G = nx.DiGraph()
    G.add_nodes_from((v, {'demand': 0}) for v in nodes+[source, sink])

    def arc(u, v, cost, lower=0):
        assert not G.has_edge(u, v)
        G.add_edge(u, v, weight=cost, capacity=cap-lower)
        G.nodes[u]['demand'] += lower
        G.nodes[v]['demand'] -= lower

    def odd(v):
        return (v[0]+v[1].bit_count()) % 2

    def edge(v, w, cost):
        if v == (0, 0):
            v = None
        if w == (0, 0):
            w = None
        if v is None or w is None:
            x = w if v is None else v
            assert x is not None
            if odd(x):
                arc(x, sink, cost)
            else:
                arc(source, x, cost)
        else:
            assert odd(v) != odd(w)
            if not odd(v):
                v, w = w, v
            arc(v, w, cost)

    for v in nodes:
        if odd(v):
            arc(source, v, 0, need[v])
        else:
            arc(v, sink, 0, need[v])
    arc(sink, source, 0)

    for h in range(g+1):
        for mask in range(1 << t):
            fixed = prod(B if (mask >> j)&1 else A
                         for j, (A, B) in enumerate(exceptional))
            if h < g:
                edge((h, mask), (h+1, mask), a**(g-h-1)*b**h*fixed)
            for j, (A, B) in enumerate(exceptional):
                if not (mask >> j)&1:
                    assert fixed % A == 0
                    edge((h, mask), (h, mask | (1 << j)),
                         a**(g-h)*b**h*(fixed//A))
    cost, flow = nx.network_simplex(G)
    # Verify the exact demand edge-cover witness, independent of flow balances.
    load = dict.fromkeys(nodes, 0)
    total = 0
    for u, v, z in G.edges(data=True):
        if not z['weight']:
            continue
        y = flow[u][v]
        total += y*z['weight']
        if u in load:
            load[u] += y
        if v in load:
            load[v] += y
    assert total == cost and all(load[v] >= need[v] for v in nodes)
    # Independently certify the exact integer optimum: feasible circulation
    # and absence of a negative residual cycle (all arithmetic is integer).
    residual = nx.DiGraph()
    residual.add_nodes_from(G.nodes)
    def residual_arc(u,v,w):
        if residual.has_edge(u,v):
            residual[u][v]['weight'] = min(residual[u][v]['weight'],w)
        else:
            residual.add_edge(u,v,weight=w)
    for u,v,z in G.edges(data=True):
        f=flow[u][v]
        assert 0<=f<=z['capacity']
        if f<z['capacity']:
            residual_arc(u,v,z['weight'])
        if f:
            residual_arc(v,u,-z['weight'])
    for v in G:
        assert sum(flow[u][v] for u in G.predecessors(v))-sum(flow[v].values())==G.nodes[v]['demand']
    assert not nx.negative_edge_cycle(residual,weight='weight')
    return cost


def subsets(labels):
    return (J for t in range(len(labels)+1) for J in combinations(labels,t))


def deficit_four(s):
    assert s >= 10
    r = s-4
    K = tuple(range(4))
    rows = range(s-1)
    n = lambda i,j: 1+(i==j) # four distinct duplicate rows, 0..3
    inc = lambda i,L: prod(n(i,j) for j in L)
    avail = lambda i,J: s-sum(n(i,j) for j in J)
    P = lambda J,exclude=(): prod(avail(i,J) for i in rows if i not in exclude)
    F = s*sum((-1)**len(J)*P(J) for J in subsets(K))
    pair = 0
    for i in rows:
        for L in combinations(K,2):
            U=tuple(j for j in K if j not in L)
            pair += inc(i,L)*sum((-1)**len(H)*P(L+H,(i,)) for H in subsets(U))
    A = punctured_cover(s-6,r,1,[(r-1,1)]*3+[(r-1,2)])
    B = punctured_cover(s-5,r,1,[(r-1,1)]*2+[(r-1,2)])
    C = punctured_cover(s-5,r,1,[(r-1,1)]*3)
    triple=4*(s-5)*A+24*B+4*C
    doubles=0
    for i,j in combinations(rows,2):
        for L in combinations(K,2):
            M=tuple(x for x in K if x not in L)
            num=inc(i,L)*inc(j,M)*P(K,(i,j))
            assert num%r==0
            doubles += num//r
    quadruple=0
    for i in rows:
        num=inc(i,K)*P(K,(i,))
        assert num%(r*r)==0
        quadruple+=num//(r*r)
    return F,pair,triple,doubles,quadruple


def explicit_grid_edge_cover(alphabets):
    """Full (uncompressed) support edge-cover solution by exact flow."""
    return punctured_cover(0,1,1,alphabets)


def literal_grid_cover(alphabets):
    """Tiny exact bitset set-cover oracle independent of orbit reduction."""
    from functools import lru_cache
    d=len(alphabets)
    points=[p for p in product(*(range(a+b) for a,b in alphabets))
            if any(p[i]>=alphabets[i][0] for i in range(d))]
    assert len(points)<=70
    ix={p:i for i,p in enumerate(points)}
    lines=set()
    for i,(a,b) in enumerate(alphabets):
        for fixed in product(*(range(sum(alphabets[j])) for j in range(d) if j!=i)):
            cand=[fixed[:i]+(v,)+fixed[i:] for v in range(a+b)]
            mask=sum(1<<ix[p] for p in cand if p in ix)
            if mask:
                lines.add(mask)
    hit=[[] for p in points]
    for mask in lines:
        for i in range(len(points)):
            if mask>>i&1:
                hit[i].append(mask)
    @lru_cache(None)
    def go(todo):
        if not todo:
            return 0
        i=min((i for i in range(len(points)) if todo>>i&1),
              key=lambda j: len(hit[j]))
        return 1+min(go(todo&~L) for L in hit[i])
    return go((1<<len(points))-1)


if __name__=='__main__':
    from itertools import combinations_with_replacement
    n=0
    opts=[(1,1),(2,1),(1,2),(2,2)]
    for d in (1,2,3):
        for A in combinations_with_replacement(opts,d):
            if prod(a+b for a,b in A)-prod(a for a,b in A)>48:
                continue
            g=A.count(A[0])
            compressed=punctured_cover(g,*A[0],A[g:])
            full=explicit_grid_edge_cover(A)
            literal=literal_grid_cover(A)
            assert compressed==full==literal,(A,compressed,full,literal)
            n+=1
    print('tiny punctured grids: PASS',n)
    for r in range(1,9):
        for d in range(1,10):
            expected=((r+1)**d-r**d+r)//(r+1)
            assert punctured_cover(d,r,1,[])==expected,(r,d)
    print('uniform punctured grids: PASS',8*9)
    for s in [10,11,12,13,16,20,30,50,100]:
        result=deficit_four(s)
        assert all(x>0 for x in result)
        print('s=',s,'components=',result if s<=16 else tuple(str(x)[:18]+'...' for x in result),'total=',sum(result) if s<=16 else str(sum(result))[:25]+'...')
