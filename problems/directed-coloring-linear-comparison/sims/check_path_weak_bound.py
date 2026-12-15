#!/usr/bin/env python3
"""Finite regression checks for the path-family weak-coloring argument."""
from itertools import permutations, product


def weak_count(order):
    n = len(order)
    rank = [0] * n
    for pos, vertex in enumerate(order):
        rank[vertex] = pos
    counts = []
    for y in range(n):
        reachable = 0
        for x in range(n):
            lo, hi = sorted((x, y))
            if rank[x] == min(rank[lo:hi + 1]):
                reachable += 1
        counts.append(reachable)
    return max(counts)


def expected(n):
    m, power = 0, 1
    while power < n + 1:
        m += 1
        power *= 2
    return m


def balanced_order(vertices):
    if not vertices:
        return []
    middle = len(vertices) // 2
    return ([vertices[middle]]
            + balanced_order(vertices[:middle])
            + balanced_order(vertices[middle + 1:]))


def topological_order(n, directions):
    outgoing = [[] for _ in range(n)]
    indegree = [0] * n
    for i, direction in enumerate(directions):
        u, v = (i, i + 1) if direction == 0 else (i + 1, i)
        outgoing[u].append(v)
        indegree[v] += 1
    queue = [v for v in range(n) if indegree[v] == 0]
    order = []
    while queue:
        u = queue.pop()
        order.append(u)
        for v in outgoing[u]:
            indegree[v] -= 1
            if indegree[v] == 0:
                queue.append(v)
    assert len(order) == n
    rank = [0] * n
    for i, v in enumerate(order):
        rank[v] = i
    assert all(rank[u] < rank[v] for u in range(n) for v in outgoing[u])
    return rank, outgoing


def main():
    for n in range(1, 9):
        optimum = min(weak_count(order) for order in permutations(range(n)))
        assert optimum == expected(n), (n, optimum, expected(n))

    for n in range(1, 129):
        constructed = weak_count(balanced_order(list(range(n))))
        assert constructed == expected(n), (n, constructed, expected(n))

    for n in range(2, 8):
        for directions in product((0, 1), repeat=n - 1):
            rank, outgoing = topological_order(n, directions)
            plus_sizes = []
            for y in range(n):
                seen, stack = {y}, [y]
                while stack:
                    u = stack.pop()
                    for v in outgoing[u]:
                        if v not in seen:
                            seen.add(v)
                            stack.append(v)
                plus_sizes.append(sum(rank[x] <= rank[y] for x in seen))
            assert max(plus_sizes) == 1

    print("PASS: exact weak coloring numbers of P_n for 1 <= n <= 8")
    print("PASS: balanced median orders attain the bound through P_128")
    print("PASS: all 126 orientations of P_n, 2 <= n <= 7, are acyclic")
    print("PASS: topological order forces one-sided weak parameter 1")


if __name__ == "__main__":
    main()
