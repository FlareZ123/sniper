"""Finite regression for (k,d)-special dichotomy; Python 3 + networkx."""
from functools import lru_cache
from itertools import combinations
from random import Random
import networkx as nx


def reduction(H, k, d):
    assert k >= 3 and 2 <= d <= 2*k-3 and len(H) % k == 0
    G = nx.Graph()
    G.add_nodes_from(H)
    next_id = len(H)
    def add(parent):
        nonlocal next_id
        u = next_id
        next_id += 1
        G.add_edge(parent, u)
        return u
    inner = []
    e = 2*(d//2)
    for u, v in H.edges:
        for _ in range(e-1):
            u = add(u)
            inner.append(u)
        G.add_edge(u, v)
    gadgets = []
    s, t = (d-1)//2, d//2
    cap = k-1-t
    for v in inner:
        stem = [v]
        for _ in range(s):
            stem.append(add(stem[-1]))
        groups, pools = [], []
        for j in range(0, len(stem), cap):
            part = stem[j:j+cap]
            u = stem[-1]
            arm = []
            for _ in range(t):
                u = add(u)
                arm.append(u)
            leaves = [add(u) for _ in range(k-len(part)-t)]
            groups.append(part + arm + leaves)
            pools.append(leaves)
        gadgets.append((groups, pools))
    return G, gadgets


def power_neighborhood(G, d):
    return {u: set(vs)-{u} for u, vs in nx.all_pairs_shortest_path_length(G, cutoff=d)}


def factor(G, k, d):
    if len(G) % k:
        return False
    adj = power_neighborhood(G, d)
    @lru_cache(None)
    def solve(left):
        if not left:
            return True
        u = min(left, key=lambda x: (len(adj[x] & left), x))
        for rest in combinations(sorted(adj[u] & left), k-1):
            if all(y in adj[x] for x, y in combinations(rest, 2)):
                if solve(left.difference((u, *rest))):
                    return True
        return False
    return solve(frozenset(G))


def check_reduction(H, k, d, exact=False):
    H = nx.convert_node_labels_to_integers(H)
    G, gadgets = reduction(H, k, d)
    adj = power_neighborhood(G, d)
    assert nx.is_bipartite(G)
    assert all((v in adj[u]) == H.has_edge(u,v) for u,v in combinations(H,2))
    seen = set(H)
    for groups, pools in gadgets:
        whole = set().union(*map(set, groups))
        assert len(whole) == k*len(groups) and not (whole & seen)
        seen |= whole
        for group in groups:
            assert len(group) == k and all(v in adj[u] for u,v in combinations(group,2))
        for i,pool in enumerate(pools):
            assert pool and all(adj[u] <= whole for u in pool)
            assert all(v not in adj[u] for u in pool for other in pools[i+1:] for v in other)
    assert seen == set(G)
    if exact:
        assert factor(H,k,1) == factor(G,k,d)


def tree_partition(T,k):
    root = next(iter(T))
    parent = {root: None}
    order = [root]
    for u in order:
        for v in T[u]:
            if v not in parent:
                parent[v] = u
                order.append(v)
    residual, groups = {}, []
    for u in reversed(order):
        block = [u]
        for v in T[u]:
            if parent[v] == u:
                block += residual.pop(v)
        while len(block) >= k:
            groups.append(block[-k:])
            del block[-k:]
        residual[u] = block
    if residual[root]:
        groups.append(residual[root])
    return groups


def main():
    rng = Random(51)
    structural = exact = trees = 0
    for k in range(3, 11):
        H = nx.path_graph(k)
        for d in range(2, 2*k-2):
            check_reduction(H,k,d)
            structural += 1
    for H in nx.graph_atlas_g():
        if len(H) not in (3,4,6) or (len(H)==6 and H.number_of_edges()>5):
            continue
        for k in (3,4):
            if len(H) % k:
                continue
            for d in range(2,2*k-2):
                check_reduction(H,k,d,True)
                exact += 1
    for n in range(2, 31):
        for _ in range(4):
            T = nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
            for k in range(2, min(n+2,12)):
                groups = tree_partition(T,k)
                assert sorted(sum(groups,[])) == sorted(T)
                assert all(len(group)==k for group in groups[:-1])
                assert 1 <= len(groups[-1]) <= k
                adj = power_neighborhood(T, 2*k-2)
                assert all(v in adj[u] for group in groups for u,v in combinations(group,2))
                trees += 1
    print(f'{structural} structural reduction cases; {exact} exact atlas equivalences; {trees} tree partitions passed')


if __name__ == '__main__':
    main()
