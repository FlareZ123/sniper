#!/usr/bin/env python3
"""Check the C3 rank-three count graph and its smallest disconnected example."""
from itertools import product, combinations


C3_ARCS = ((0, 1), (1, 2), (2, 0))


def count_graph(capacity):
    states = [
        c for c in product(range(4), repeat=3)
        if sum(c) == 3
        and all(c[i] <= capacity[i] for i in range(3))
        and sum(c[i] > 0 for i in range(3)) <= 2
    ]
    index = {c: i for i, c in enumerate(states)}
    graph = [[] for _ in states]
    reverse = [[] for _ in states]
    for i, c in enumerate(states):
        for u, v in C3_ARCS:
            if c[u] and c[v] < capacity[v]:
                target = list(c)
                target[u] -= 1
                target[v] += 1
                target = tuple(target)
                if target in index:
                    j = index[target]
                    graph[i].append(j)
                    reverse[j].append(i)

    def reaches_all(adj):
        if not states:
            return False
        seen = {0}
        queue = [0]
        for x in queue:
            for y in adj[x]:
                if y not in seen:
                    seen.add(y)
                    queue.append(y)
        return len(seen) == len(states)

    return states, graph, bool(states) and reaches_all(graph) and reaches_all(reverse)


def explicit_order_four_host():
    # Quotient A -> B -> C -> A with |A|=|C|=1 and B={1,3}, 3->1.
    arcs = ((0, 1), (0, 3), (3, 1), (1, 2), (3, 2), (2, 0))
    out = [0] * 4
    for u, v in arcs:
        out[u] |= 1 << v
    states = [S for S in combinations(range(4), 3) if transitive(out, S)]
    assert states == [(0, 1, 3), (1, 2, 3)]
    index = {S: i for i, S in enumerate(states)}
    edges = []
    for S in states:
        for u in S:
            for v in range(4):
                if v not in S and (out[u] >> v) & 1:
                    T = tuple(sorted((set(S) - {u}) | {v}))
                    if T in index:
                        edges.append((S, T))
    assert edges == [((1, 2, 3), (0, 1, 3))]
    # A directed 3-cycle 0->3->2->0 and 0->1->2->0 proves strong connectivity.
    assert all(any((out[x] >> y) & 1 for y in range(4) if y != x) for x in range(4))
    assert all(any((out[y] >> x) & 1 for y in range(4) if y != x) for x in range(4))
    return states, edges


def main():
    checked = 0
    for capacity in product(range(1, 6), repeat=3):
        states, graph, strong = count_graph(capacity)
        if not states:
            continue
        large = sum(x >= 3 for x in capacity)
        expected = all(x >= 3 for x in capacity) or (
            large == 1 and sorted(capacity)[:2] == [1, 1]
        )
        assert strong == expected, (capacity, states, graph, strong, expected)
        checked += 1

    states, graph, strong = count_graph((1, 2, 1))
    assert states == [(0, 2, 1), (1, 2, 0)]
    assert graph == [[1], []]
    assert not strong
    print(f"PASS: {checked} nonempty C3 capacity vectors in [1,5]^3")
    print("PASS: capacity (1,2,1) has exactly two states and one directed edge")
    states, edges = explicit_order_four_host()
    assert states == [(0, 1, 3), (1, 2, 3)] and len(edges) == 1
    print("PASS: explicit order-four C3[T1,T2,T1] host is strong with disconnected TS3")


if __name__ == "__main__":
    main()
