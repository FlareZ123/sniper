"""Independent exact regression for Hall-pruned v-number capacities.
Run with Python 3 and NetworkX 3.6.1; no random approximation to v.
Finite tests are diagnostic, not a proof of the graph inequalities.
"""
import itertools
import random
import networkx as nx


def exact_v_alpha(g):
    n = len(g)
    adj = [sum(1 << j for j in g[i]) for i in range(n)]
    v, alpha = n, 0
    max_a = 0
    for s in range(1 << n):
        x, neigh = s, 0
        while x:
            bit = x & -x
            x -= bit
            j = bit.bit_length() - 1
            if adj[j] & s:
                break
            neigh |= adj[j]
        else:
            size = s.bit_count()
            if size > alpha:
                alpha, max_a = size, s
            if all((neigh >> i) & 1 or (neigh >> j) & 1 for i, j in g.edges):
                v = min(v, size)
    return v, alpha, {i for i in range(n) if (max_a >> i) & 1}


def capacities(g, v, alpha, A):
    n = len(g)
    assert nx.is_connected(g) and n >= 3
    left = set(g)
    blocks = []
    while True:
        x = max(left, key=lambda a: (len(set(g[a]) & left), -a)) if left else None
        if x is None:
            break
        K = set(g[x]) & left
        if len(K) < 2:
            break
        blocks.append(K)
        left -= K | {x}
    K = set().union(*blocks)
    E = list(g.subgraph(left).edges)
    m = len(E)
    D = sum(len(B) - 1 for B in blocks)
    d, k = n - 2*v, n-alpha-v
    assert d >= D >= 1 and k >= 0
    neighbors = {e: (set(g[e[0]]) | set(g[e[1]])) & K for e in E}
    assert all(neighbors.values())
    # Iteratively remove a Hall-deficient subset found by maximum matching
    # and its alternating reachability. This implements the analytic pruning
    # without enumerating all subsets.
    P = K.copy()
    good = set(E)
    while P:
        b = nx.Graph()
        a_side = [('v', x) for x in sorted(P)]
        b.add_nodes_from(a_side, bipartite=0)
        b.add_nodes_from([('e', e) for e in good], bipartite=1)
        b.add_edges_from((('v', x), ('e', e)) for e in good for x in neighbors[e] & P)
        match = nx.algorithms.bipartite.maximum_matching(b, top_nodes=a_side)
        free = [x for x in a_side if x not in match]
        if not free:
            break
        reached, todo = set(free), list(free)
        while todo:
            x = todo.pop()
            for e in b[x]:
                if e in match and match[e] not in reached:
                    reached.add(match[e]); todo.append(match[e])
        U = {x[1] for x in reached}
        doomed = {e for e in good if neighbors[e] & U}
        assert len(doomed) < len(U)
        P -= U
        good -= doomed
    assert m - len(good) <= len(K)
    assert all(neighbors[e] <= P for e in good)
    w = dict.fromkeys(P, 0)
    if P:
        for x in P:
            e = match[('v', x)][1]
            w[x] += 1
        matched = {match[('v', x)][1] for x in P}
        for e in good - matched:
            w[min(neighbors[e])] += 1
    else:
        assert not good
    m1 = len(good)
    assert sum(w.values()) == m1
    assert all(1 <= w[x] <= len(B)-1 for B in blocks for x in B & P)
    h = sum(B <= P for B in blocks)
    q = len(P)-h
    C = set(g)-A
    hC = sum(B <= P & C for B in blocks)
    qC = len(P & C)-hC
    assert 0 <= qC <= q
    for x in P:
        assert 2*(w[x]-1) <= d-q
        assert w[x]-1 <= k-qC
    assert 2*sum(w[x]-1 for x in P & A) <= d-q
    assert 2*m1 <= q*(d-q+2)+2*D
    assert n <= q*(d-q+2)+9*d
    assert 4*n <= (d+20)**2-396
    assert n-14*d <= qC*(d-qC+2)
    assert n-14*d <= 2*qC*(k-qC+1)
    for L, T in [(2,1),(3,2),(11,3),(100,99)]:
        f = (L-T)*d+2*T*k
        assert 4*L*(L+T)*(n-14*d) <= (f+2*L)**2
    return (len(P), qC)


def pendant(core, rs):
    p = len(core)
    g = core.copy()
    R = sum(rs)
    A = max((set(S) for j in range(p+1) for S in itertools.combinations(range(p), j)
             if all(not core.has_edge(x,y) for x,y in itertools.combinations(S,2))), key=len)
    B = max(sum(rs[x]-1 for x in S) for j in range(p+1) for S in itertools.combinations(range(p), j)
            if all(not core.has_edge(x,y) for x,y in itertools.combinations(S,2)))
    for x,r in enumerate(rs):
        for _ in range(r):
            a = len(g); b = a+1
            g.add_edges_from([(x,a),(a,b)])
            A.add(b)
    return g,R-B,len(A),A


def main():
    count = 0
    for g in nx.graph_atlas_g():
        if len(g)>=3 and nx.is_connected(g):
            capacities(g,*exact_v_alpha(g)); count+=1
    print('atlas connected orders 3..7:', count)
    rng=random.Random(822026)
    count=0
    for n in range(8,15):
        for j in range(45):
            g=nx.gnp_random_graph(n, rng.uniform(.12,.85),seed=rng.randrange(2**32))
            if nx.is_connected(g):
                capacities(g,*exact_v_alpha(g));count+=1
    print('seeded connected random orders 8..14:',count)
    count=0
    for p in range(1,10):
        for _ in range(15):
            g=nx.gnp_random_graph(p,rng.uniform(.1,.9),seed=rng.randrange(2**32))
            for c1,c2 in zip(list(nx.connected_components(g)),list(nx.connected_components(g))[1:]):
                g.add_edge(min(c1),min(c2))
            x=pendant(g,[rng.randrange(1,25) for _ in range(p)])
            capacities(*x);count+=1
    print('unequal-arm connected families:',count)
    print('PASS')

if __name__=='__main__':
    main()
