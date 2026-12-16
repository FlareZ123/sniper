#!/usr/bin/env python3
"""Independent exact regression for the three WOWII #281 constructions.

Requires networkx. Total domination is solved by exhaustive local subsets
and a two-state articulation DP (not a heuristic or external optimizer).
"""
import itertools
import networkx as nx


def frequency(g, complement=False):
    h = nx.complement(g) if complement else g
    # alpha of h[N_h(v)] equals omega of its complement.
    other = nx.complement(h)
    values = {}
    for v in h:
        sub = other.subgraph(h[v])
        values[v] = max((len(q) for q in nx.find_cliques(sub)), default=0)
    minimum = min(values.values())
    return minimum, sum(x == minimum for x in values.values())


def total_domination_at(g, c):
    """Exhaustive per-component DP conditional on selecting articulation c."""
    h = g.copy()
    h.remove_node(c)
    blocks = [list(b) for b in nx.connected_components(h)]
    answer = len(g) + 1
    for selected_c in (0, 1):
        costs = [selected_c, len(g) + 1]
        for b in blocks:
            index = {v: i for i, v in enumerate(b)}
            nbr = [sum(1 << index[w] for w in g[v] if w != c) for v in b]
            boundary = sum(1 << index[v] for v in b if g.has_edge(c, v))
            full = (1 << len(b)) - 1
            dominated = [0] * (1 << len(b))
            local = [len(g) + 1, len(g) + 1]
            for s in range(1 << len(b)):
                if s:
                    lsb = s & -s
                    dominated[s] = dominated[s-lsb] | nbr[lsb.bit_length()-1]
                if dominated[s] | (boundary if selected_c else 0) == full:
                    flag = int(bool(s & boundary))
                    local[flag] = min(local[flag], s.bit_count())
            nxt = [len(g) + 1, len(g) + 1]
            for a, bflag in itertools.product((0, 1), repeat=2):
                nxt[a | bflag] = min(nxt[a | bflag], costs[a] + local[bflag])
            costs = nxt
        answer = min(answer, costs[1])
    return answer


def core(k):
    h = nx.Graph()
    h.add_node('c')
    for j in (0, 1):
        t = [('T', j, i) for i in range(3)]
        h.add_edges_from(itertools.combinations(t, 2))
        h.add_edges_from(('c', v) for v in t)
    h.add_edges_from(('c', ('L', i)) for i in range(k))
    return h


def corona(h):
    g = nx.Graph(h)
    for v in h:
        g.add_edges_from([(v, ('x', v)), (('x', v), ('y', v))])
    return g


def branches(k):
    g = core(0)
    for i in range(k):
        a, b, d = [('P', i, j) for j in range(3)]
        g.add_edges_from([('c', a), (a, b), (b, d)])
    return g


def both(k):
    g = core(0)
    g.add_edge('a', 'b')
    g.add_edges_from(('a', ('T', 0, j)) for j in range(3))
    g.add_edges_from(('b', ('T', 1, j)) for j in range(3))
    g.add_edge('c', 'q')
    for i in range(k):
        r = ('r', i)
        cyc = [('C', i, j) for j in range(6)]
        g.add_edges_from([('c', r), (r, cyc[0])])
        g.add_edges_from((cyc[j], cyc[(j+1)%6]) for j in range(6))
    return g


def invariants(g):
    return total_domination_at(g, 'c'), len(nx.max_weight_matching(g, maxcardinality=True)), frequency(g, True)


def main():
    for k in range(1, 13):
        g = branches(k)
        assert len(g) == 3*k+7
        assert invariants(g) == (2*k+1, k+3, (2,1)), (k,invariants(g))
    print('three-vertex branches: 12 exact cases')
    for m in range(7, 25):
        g = corona(core(m-7))
        assert len(g) == 3*m
        assert invariants(g) == (2*m,m+3,(2,1)), (m,invariants(g))
    print('2-corona equality family: 18 exact cases')
    for k in range(1, 13):
        g = both(k)
        assert len(g) == 7*k+10
        assert invariants(g) == (4*k+3,3*k+5,(2,1)), (k,invariants(g))
        assert frequency(g) == (1,1)
    print('both readings with unique minima: 12 exact cases')
    count=0
    for h in nx.graph_atlas_g():
        if len(h) < 3 or not nx.is_connected(h):
            continue
        g=corona(h)
        mu=len(nx.max_weight_matching(h,maxcardinality=True))
        f=frequency(g,True)[1]
        assert mu+f>=4, (list(h.edges()),mu,f)
        count+=1
    print('2-corona extremizer bound:',count,'connected atlas bases')

if __name__ == '__main__':
    main()
