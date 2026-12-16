#!/usr/bin/env python3
"""Exact tree DP and constructive replay of the three-domination region."""
from itertools import product
import networkx as nx


def optimum(G, total=False, core_only=False):
    """Return (minimum cardinality, selected set), via independent rooted-tree DP."""
    root = next(iter(G))
    def visit(v, parent):
        children = [visit(w, v) for w in G[v] if w != parent]
        table = {}
        for p, s in product((0, 1), repeat=2):
            if s and core_only and G.degree(v) == 1:
                continue
            states = {0: (s, (1 << v) if s else 0)}
            for ch in children:
                new = {}
                for seen, (cost, mask) in states.items():
                    for z in (0, 1):
                        if (s, z) not in ch:
                            continue
                        cc, mm = ch[s, z]
                        flag = seen | z
                        val = (cost + cc, mask | mm)
                        if flag not in new or val < new[flag]:
                            new[flag] = val
                states = new
            choices = [val for seen, val in states.items()
                       if p or seen or (s and not total)]
            if choices:
                table[p, s] = min(choices)
        return table
    R = visit(root, -1)
    cost, mask = min(R[0, s] for s in (0, 1) if (0, s) in R)
    return cost, {v for v in G if mask >> v & 1}


def attach(G, v):
    assert G.degree(v) >= 1
    w = max(G) + 1
    G.add_edge(v, w)
    return w


def bridge(G, a, b, split=False):
    if split:
        w = attach(G, a)
        G.add_edge(w, b)
    else:
        G.add_edge(a, b)


def pair(G):
    p = max(G, default=-1) + 1
    q = p+1
    G.add_edge(p, q)
    attach(G, p)
    return p, q


def region(c, t):
    return 2 <= t <= c <= t + 2*(t//2)-2


def base(c, t):
    """Construct a minimum-gamma witness for feasible (c,t)."""
    assert region(c, t)
    k = max((c+4)//3, (t+1)//2)
    assert k <= t
    if k > (t+1)//2:
        G = nx.path_graph(c+2)
        D = [1]
        deficit = 3*k-2-c
        for i in range(k-1):
            D.append(D[-1] + (1 if k==2 and deficit==2 else (2 if i < deficit else 3)))
        assert D[-1] == c
        for p in D:
            if optimum(G, total=True)[0] == t:
                break
            if not any(G.degree(w) == 1 for w in G[p]):
                attach(G, p)
        assert optimum(G, total=True)[0] == t
    elif t == 2*k:
        G = nx.Graph()
        B = [pair(G) for _ in range(k)]
        bridge(G, B[0][1], B[1][1])
        e = c-2*k
        for i in range(1, k-1):
            p, q = B[i]
            bridge(G, p if i <= e else q, B[i+1][1], i <= e)
    elif c <= 3*k-3:
        assert t == 2*k-1
        G = nx.path_graph(3)
        attach(G, 0); attach(G, 2)
        B = [(2, 1)] + [pair(G) for _ in range(k-2)]
        e = c-t
        for i in range(k-2):
            p, q = B[i]
            bridge(G, p if i < e else q, B[i+1][1], i < e)
    else:
        assert t == 2*k-1 and c == 3*k-2 and k >= 3
        G = nx.path_graph(9)
        p = 4
        for _ in range(k-3):
            v, q = pair(G)
            bridge(G, p, q, True)
            p = v
    assert nx.is_tree(G)
    assert sum(G.degree(v)>1 for v in G) == c
    assert optimum(G)[0] == k
    assert optimum(G, total=True)[0] == t
    return G, k


def all_gamma(c, t):
    G, g0 = base(c, t)
    _, S = optimum(G, total=True, core_only=True)
    assert len(S) == t
    found = {g0: G.copy()}
    for p in sorted(S):
        if not any(G.degree(w)==1 for w in G[p]):
            attach(G, p)
        g = optimum(G)[0]
        assert optimum(G, total=True)[0] == t
        assert sum(G.degree(v)>1 for v in G) == c
        assert max(dict(G.degree()).values()) <= 4
        found[g] = G.copy()
    assert set(found) == set(range(g0, t+1))
    return found


def brute(G):
    n = len(G)
    full = (1<<n)-1
    N = [sum(1<<j for j in G[i]) for i in range(n)]
    g=t=c=n
    for s in range(1, full+1):
        size = s.bit_count()
        cov=0
        for i in range(n):
            if s>>i&1: cov |= N[i]
        if cov==full: t=min(t,size)
        if cov|s==full:
            g=min(g,size)
            if size<c and nx.is_connected(G.subgraph(i for i in range(n) if s>>i&1)):
                c=size
    return g,t,c


def main(limit=50):
    triples=0; branches=[0]*4
    for c in range(2,limit+1):
        for t in range(2,c+1):
            if not region(c, t): continue
            g0=max((c+4)//3,(t+1)//2)
            branch=0 if g0>(t+1)//2 else (1 if t==2*g0 else (2 if c<=3*g0-3 else 3))
            branches[branch]+=1
            found=all_gamma(c,t)
            for g,G in found.items():
                assert 2<=g<=t<=2*g and c<=3*g-2
                assert optimum(G)[0]==g
                triples+=1
    print('constructive triples',triples,'branches',branches,'PASS')
    count=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G): continue
        g,t,c=brute(G)
        assert (g,t,c)==(1,2,1) or (2<=g<=t<=2*g and t<=c<=min(3*g-2,t+2*(t//2)-2))
        assert 3*g+c<=2*len(G)
        if nx.is_tree(G):
            assert (g,t)==(optimum(G)[0],optimum(G,total=True)[0])
        count+=1
    print('atlas graphs',count,'PASS')
    count=0; smallest=None; witness=None
    for n in range(2,15):
        for G in nx.nonisomorphic_trees(n):
            G=nx.convert_node_labels_to_integers(G)
            g=optimum(G)[0];t=optimum(G,total=True)[0]
            c=max(1,sum(G.degree(v)>1 for v in G))
            if n<=9:
                assert (g,t,c)==brute(G)
            if 3*g+2*c>6*t and smallest is None:
                smallest=n;witness=(g,t,c,sorted(G.edges()))
            count+=1
    assert smallest==14
    print('unlabelled trees',count,'first failure order',smallest,witness,'PASS')
    G=nx.path_graph(12);attach(G,2);attach(G,9)
    assert (optimum(G)[0],optimum(G,total=True)[0],sum(G.degree(v)>1 for v in G))==(6,6,10)
    print('explicit 14-vertex witness PASS')

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 50)
