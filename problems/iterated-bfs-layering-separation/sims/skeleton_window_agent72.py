"""Finite diagnostics for the cut-skeleton BFS-window proof (NetworkX 3.x)."""
import random
from functools import lru_cache
import networkx as nx


def rank(G, starred):
    n = len(G)
    if n == 0:
        return 0
    assert n <= 20
    order = list(G)
    ind = {v: i for i, v in enumerate(order)}
    adj = [sum(1 << ind[w] for w in G[v]) for v in order]

    @lru_cache(None)
    def f(mask):
        if not mask:
            return 0
        seen = mask & -mask
        frontier = seen
        while frontier:
            nxt = 0
            while frontier:
                x = frontier & -frontier
                frontier -= x
                nxt |= adj[x.bit_length()-1]
            frontier = nxt & mask & ~seen
            seen |= frontier
        if seen != mask:
            return max(f(seen), f(mask ^ seen))
        if starred and all((adj[i] & mask).bit_count() == mask.bit_count()-1
                           for i in range(n) if mask >> i & 1):
            return 0
        return 1 + min(f(mask ^ (1 << i)) for i in range(n) if mask >> i & 1)

    return f((1 << n)-1)


def make_graph(rng, library):
    G = nx.Graph()
    G.add_node(0)
    labels = {0: 0}
    for _ in range(rng.randint(2, 5)):
        B = rng.choice(library)
        port = rng.choice(list(B))
        cut = rng.choice(list(G))
        relabel = {port: cut}
        nxt = len(G)
        for v in B:
            if v != port:
                relabel[v] = nxt
                nxt += 1
        source = rng.choice(list(B))
        d = nx.single_source_shortest_path_length(B, source)
        scale = rng.choice([-1, 0, 1])
        for v in B:
            labels[relabel[v]] = labels[cut] + scale * (d[v] - d[port])
        G.add_edges_from((relabel[u], relabel[v]) for u, v in B.edges)
    assert all(abs(labels[u]-labels[v]) <= 1 for u,v in G.edges)
    return G, labels


def check(G, labels, z, m, stats):
    orig = [frozenset(B) for B in nx.biconnected_components(G)]
    d = nx.single_source_shortest_path_length(G, z)
    # The unique nearest vertex to z in every block not containing z is its entrance.
    entrance = {}
    for i, B in enumerate(orig):
        low = min(d[v] for v in B)
        near = [v for v in B if d[v] == low]
        assert len(near) == 1
        entrance[i] = near[0]
    for a in range(max(d.values())+1):
        W = G.subgraph([v for v in G if a <= d[v] < a+m])
        for C0 in nx.connected_components(W):
            C = G.subgraph(C0)
            if len(C) == 1:
                continue
            bags = []
            ids = []
            for i, B in enumerate(orig):
                for P in nx.connected_components(C.subgraph(B)):
                    if len(P) > 1:
                        bags.append(frozenset(P))
                        ids.append(i)
            T = nx.Graph()
            T.add_nodes_from(range(len(bags)))
            where = {v: [i for i,B in enumerate(bags) if v in B] for v in C}
            assert all(where.values())
            for v, I in where.items():
                if len(I) > 1:
                    T.add_node(('cut', v))
                    T.add_edges_from((i, ('cut', v)) for i in I)
            assert nx.is_tree(T)
            # Select an orientation inherited from original rooted block tree:
            # only bags missing their entrance can be topmost; otherwise choose
            # the cut or bag containing the nearest vertex of C.
            notentered = [i for i,B in enumerate(bags) if entrance[ids[i]] not in B]
            assert len(notentered) <= 1
            if notentered:
                top = notentered[0]
            else:
                near = min(C, key=lambda v: d[v])
                top = ('cut', near) if len(where[near]) > 1 else where[near][0]
            rooted = nx.bfs_tree(T, top)
            parent = {}
            for i,B in enumerate(bags):
                if i == top:
                    continue
                q = next(rooted.predecessors(i))
                assert isinstance(q, tuple)
                p = q[1]
                assert p == entrance[ids[i]]
                assert a <= d[p] <= a+m-2
                parent[i] = next(rooted.predecessors(q), None)
                if parent[i] is not None and parent[i] != top:
                    assert d[entrance[ids[parent[i]]]] < d[p]
            # Chunk all non-top bags into two entrance-depth bands.
            t = (m+1)//2
            Q = nx.Graph()
            Q.add_nodes_from(parent)
            band = {i: (d[entrance[ids[i]]]-a)//t for i in parent}
            for i,j in parent.items():
                if j in parent and band[i] == band[j]:
                    Q.add_edge(i,j)
            chunks = []
            if isinstance(top, int):
                chunks.append({top})
            for I in nx.connected_components(Q):
                I = set(I)
                roots = [i for i in I if parent[i] not in I]
                assert len(roots) == 1
                head = roots[0]
                p = entrance[ids[head]]
                skeleton = set()
                for i in I:
                    b = entrance[ids[i]]
                    skeleton.add(b)
                    for j in I:
                        if parent[j] == i:
                            c = entrance[ids[j]]
                            path = nx.shortest_path(C.subgraph(bags[i]), b, c)
                            assert len(path)-1 == d[c]-d[b]
                            skeleton.update(path)
                H = G.subgraph(skeleton)
                assert nx.is_connected(H)
                assert all(nx.is_connected(H.subgraph(bags[i] & skeleton)) for i in I)
                for v in C:
                    if sum(v in bags[i] for i in I) >= 2:
                        assert v in skeleton
                assert all(nx.shortest_path_length(G,p,v) <= t-1 for v in skeleton)
                assert max(labels[v] for v in skeleton)-min(labels[v] for v in skeleton) <= m-1
                X = G.subgraph(set().union(*(bags[i] for i in I)))
                rD = max(rank(G.subgraph(bags[i]),False) for i in I)
                hD = rank(H,False)
                assert rank(X,False) <= (rD+1)*hD
                # The local corona hypothesis follows from max starred rank
                # of the arbitrary m-windows for m>=4.
                if m >= 4:
                    rS = max(rank(G.subgraph([v for v in G if b <= labels[v] < b+m]),True)
                             for b in range(min(labels.values()),max(labels.values())+1))
                    assert all(rank(G.subgraph(bags[i]),True) <= rS for i in I)
                    hS = rank(H,True)
                    assert hS <= rS
                    assert rank(X,True) <= (2*rS+2)*hS+2*rS+1
                stats['chunks'] += 1
                chunks.append(I)
            # Every downward branch meets at most top plus two bands.
            for i in parent:
                visited = {band[i]}
                j = parent[i]
                while j in parent:
                    visited.add(band[j])
                    j = parent[j]
                assert len(visited) <= 2
            stats['window_components'] += 1


def main():
    rng = random.Random(72)
    library = [G for G in nx.graph_atlas_g() if 2 <= len(G) <= 4 and nx.is_biconnected(G)]
    stats = {'graphs': 0, 'window_components': 0, 'chunks': 0}
    for _ in range(90):
        G, labels = make_graph(rng, library)
        assert len(G) <= 16
        for m in (3,4,5,6):
            for z in rng.sample(list(G), min(len(G),3)):
                check(G,labels,z,m,stats)
        stats['graphs'] += 1
    print('PASS', stats)

if __name__ == '__main__':
    main()
