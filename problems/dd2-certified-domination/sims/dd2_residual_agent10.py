#!/usr/bin/env python3
"""Residual penalty formula, improved bipartite DP, and reduction tests."""
from itertools import product
from random import Random
import networkx as nx


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def adjacency(g):
    return [sum(1 << j for j in g[i]) for i in range(len(g))]


def brute(g):
    a = adjacency(g)
    n = len(a)
    full = (1 << n) - 1
    gd = gc = n
    for mask in range(full + 1):
        k = mask.bit_count()
        if k >= gc:
            continue
        reached = mask
        for i in bits(mask):
            reached |= a[i]
        if reached == full:
            gd = min(gd,k)
            if all((a[i] & ~mask).bit_count() != 1 for i in bits(mask)):
                gc = k
    return gd,gc


def residual(g):
    """For a component of size >=3, return S,R,U,W and neighbor masks."""
    a = adjacency(g)
    L = sum(1 << i for i,d in enumerate(a) if d.bit_count() == 1)
    S = sum(1 << i for i,d in enumerate(a) if d & L)
    W = sum(1 << i for i in bits(S) if (a[i] & L).bit_count() == 1)
    R = ((1 << len(a)) - 1) & ~(L | S)
    U = sum(1 << i for i in bits(R) if not a[i] & S)
    return S,R,U,W,a


def core_formula(g):
    S,R,U,W,a = residual(g)
    gd = gc = 10**9
    X = R
    while True:
        if all((a[i] | (1 << i)) & X for i in bits(U)):
            gd = min(gd, X.bit_count())
            penalty = sum(not (a[s] & R & ~X) for s in bits(W))
            gc = min(gc, X.bit_count()+penalty)
        if not X:
            break
        X = (X-1) & R
    return S.bit_count()+gd,S.bit_count()+gc


def component_graph(g, nodes):
    return nx.convert_node_labels_to_integers(g.subgraph(nodes), ordering='sorted')


def formula(g):
    gd = gc = 0
    for nodes in nx.connected_components(g):
        if len(nodes) == 1:
            gd += 1
            gc += 1
        elif len(nodes) == 2:
            gd += 1
            gc += 2
        else:
            x,y = core_formula(component_graph(g,nodes))
            gd += x
            gc += y
    return gd,gc


def component_bipartite(g,A):
    """Improved DP on one component of order >=3. A bitmask is given."""
    S,R,U,W,a = residual(g)
    RA,RB = R & A,R & ~A
    WA,WB = W & A,W & ~A
    UA,UB = U & A,U & ~A
    ans = 10**9
    X = RA
    while True:
        need = UA & ~X
        dp = {0:0}
        for v in bits(RB):
            force = bool((1 << v) & UB) and not (a[v] & X)
            nxt = {}
            for flags,cost in dp.items():
                k = flags | (a[v] & need)
                nxt[k] = min(nxt.get(k,10**9),cost+1)
                if not force:
                    k = flags | (a[v] & WA)
                    nxt[k] = min(nxt.get(k,10**9),cost)
            dp = nxt
        base = S.bit_count()+X.bit_count()+sum(not(a[s]&RA&~X) for s in bits(WB))
        for flags,cost in dp.items():
            if flags & need == need:
                ans = min(ans,base+cost+(WA & ~flags).bit_count())
        if not X:
            break
        X = (X-1) & RA
    return ans


def bipartite(g,part_a):
    ans = 0
    for nodes in nx.connected_components(g):
        if len(nodes) <= 2:
            ans += len(nodes)
            continue
        sub = component_graph(g,nodes)
        A = sum(1 << i for i,v in enumerate(sorted(nodes)) if v in part_a)
        if A.bit_count() > len(nodes)-A.bit_count():
            A ^= (1 << len(nodes))-1
        ans += component_bipartite(sub,A)
    return ans


def weak_gadget(J,p):
    r = len(J)
    G = nx.empty_graph(r)
    for i,j in J.edges():
        u = len(G)
        G.add_edges_from([(i,u),(j,u)])
    for i in range(r):
        s = len(G)
        G.add_edge(i,s)
        for _ in range(1 if i == p else 2):
            G.add_edge(s,len(G))
    return G


def core_covers(J,p):
    a = adjacency(J)
    tau = wt = len(a)+1
    for x in range(1 << len(a)):
        if any(a[i] & ~x for i in range(len(a)) if not x >> i & 1):
            continue
        tau = min(tau,x.bit_count())
        wt = min(wt,x.bit_count()+((x >> p)&1))
    return tau,wt


def main():
    rng = Random(231209)
    count = 0
    for g in nx.graph_atlas_g():
        g = nx.convert_node_labels_to_integers(g)
        b = brute(g)
        assert formula(g) == b, (g.edges(), formula(g),b)
        if nx.is_bipartite(g):
            color = nx.bipartite.color(g)
            A = {i for i in g if color[i] == 0}
            assert bipartite(g,A) == b[1]
        count += 1
    print('Graph atlas residual identity:',count,flush=True)
    count = 0
    for a in range(4):
        for b in range(a,5):
            for columns in product(range(1 << a),repeat=b):
                g = nx.empty_graph(a+b)
                g.add_edges_from((i,a+j) for j,m in enumerate(columns) for i in bits(m))
                assert bipartite(g,set(range(a))) == brute(g)[1]
                count += 1
    for _ in range(200):
        a,b = 4,rng.randrange(4,7)
        g = nx.empty_graph(a+b)
        g.add_edges_from((i,a+j) for j in range(b) for i in range(a) if rng.randrange(2))
        assert bipartite(g,set(range(a))) == brute(g)[1]
        count += 1
    print('Improved bipartite DP:',count,flush=True)
    count = 0
    for J in nx.graph_atlas_g():
        if not 3 <= len(J) <= 5 or not nx.is_connected(J) or min(dict(J.degree()).values()) < 2:
            continue
        for p in J:
            g = weak_gadget(J,p)
            assert nx.is_connected(g) and nx.is_bipartite(g)
            S,R,U,W,_ = residual(g)
            assert W.bit_count() == 1
            t,w = core_covers(J,p)
            assert formula(g) == (len(J)+t,len(J)+w)
            count += 1
    print('Single-weak-support reductions:',count,flush=True)


def hub_gadget(J,k):
    n = len(J)
    G = nx.empty_graph(n+k-1)
    A = set(G)
    y = len(G)
    G.add_edges_from((i,y) for i in A)
    for i in range(n,n+k-1):
        G.add_edge(i,len(G))
    for u,v in J.edges():
        for _ in range(2):
            z = len(G)
            G.add_edges_from(((u,z),(v,z)))
    return G,A


def hub_tests():
    count = 0
    for J in nx.graph_atlas_g():
        if not 2 <= len(J) <= 4 or min(dict(J.degree()).values()) < 1:
            continue
        al = max(x.bit_count() for x in range(1<<len(J))
                 if all(not(x>>i&1 and x>>j&1) for i,j in J.edges()))
        for k in range(2,len(J)+1):
            g,A = hub_gadget(J,k)
            assert nx.is_connected(g) and nx.is_bipartite(g)
            assert all(g.degree(i)>=2 for i in A) and 2*len(A)<=len(g)
            expected = len(A)-max(0,al-k)
            assert formula(g)[1] == expected, (J.edges(),k,expected)
            assert bipartite(g,A) == expected
            count += 1
    print('Already-certified smaller-side hub reductions:',count,flush=True)


if __name__ == '__main__':
    main()
    hub_tests()
