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


if __name__ == "__main__":
    main()
