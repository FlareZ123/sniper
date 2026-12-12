#!/usr/bin/env python3
"""Construct square p^2-1 margin matrices from feasible carry profiles."""
from collections import deque


class Edge:
    __slots__ = ("to", "rev", "cap", "initial")

    def __init__(self, to, rev, cap):
        self.to = to
        self.rev = rev
        self.cap = cap
        self.initial = cap


def add_edge(graph, source, target, capacity):
    forward = Edge(target, len(graph[target]), capacity)
    backward = Edge(source, len(graph[source]), 0)
    graph[source].append(forward)
    graph[target].append(backward)
    return forward


def max_flow(graph, source, sink):
    total = 0
    size = len(graph)
    while True:
        level = [-1] * size
        level[source] = 0
        queue = deque([source])
        while queue:
            vertex = queue.popleft()
            for edge in graph[vertex]:
                if edge.cap and level[edge.to] < 0:
                    level[edge.to] = level[vertex] + 1
                    queue.append(edge.to)
        if level[sink] < 0:
            return total
        cursor = [0] * size

        def send(vertex, amount):
            if vertex == sink:
                return amount
            while cursor[vertex] < len(graph[vertex]):
                edge = graph[vertex][cursor[vertex]]
                if edge.cap and level[edge.to] == level[vertex] + 1:
                    pushed = send(edge.to, min(amount, edge.cap))
                    if pushed:
                        edge.cap -= pushed
                        graph[edge.to][edge.rev].cap += pushed
                        return pushed
                cursor[vertex] += 1
            return 0

        while True:
            pushed = send(source, 10**30)
            if not pushed:
                break
            total += pushed


def profile_criterion(p, t, u):
    r = len(t)
    if len(u) != r or p < 2:
        return False
    cap = ((r - 1) * (p - 1)) // p
    if any(not isinstance(x, int) or x < 0 or x > cap for x in t + u):
        return False
    if sum(t) != sum(u):
        return False
    descending_t = sorted(t, reverse=True)
    for k in range(1, r + 1):
        lhs = p * sum(descending_t[:k])
        rhs = (r - k) * (p - 1) + sum(
            min(p * value, (k - 1) * (p - 1)) for value in u
        )
        if lhs > rhs:
            return False
    return True


def realize(p, t, u):
    """Return A or None, where A has the requested margins and carry profiles."""
    if not profile_criterion(p, t, u):
        return None
    r = len(t)
    capacity = p - 1
    row_y = [capacity + p * value for value in t]
    col_y = [capacity + p * value for value in u]
    source, sink = 0, 2 * r + 1
    graph = [[] for _ in range(2 * r + 2)]
    for i, margin in enumerate(row_y):
        add_edge(graph, source, 1 + i, margin)
    cell_edges = [[None] * r for _ in range(r)]
    for i in range(r):
        for j in range(r):
            cell_edges[i][j] = add_edge(graph, 1 + i, 1 + r + j, capacity)
    for j, margin in enumerate(col_y):
        add_edge(graph, 1 + r + j, sink, margin)
    target = sum(row_y)
    if max_flow(graph, source, sink) != target:
        raise AssertionError("criterion and max-flow result disagree")
    y = [[edge.initial - edge.cap for edge in row] for row in cell_edges]

    row_x = [capacity - value for value in t]
    col_x = [capacity - value for value in u]
    x = [[0] * r for _ in range(r)]
    i = j = 0
    while i < r and j < r:
        amount = min(row_x[i], col_x[j])
        x[i][j] += amount
        row_x[i] -= amount
        col_x[j] -= amount
        if row_x[i] == 0:
            i += 1
        if col_x[j] == 0:
            j += 1
    if any(row_x) or any(col_x):
        raise AssertionError("unbounded transportation construction failed")

    matrix = [[p * x[i][j] + y[i][j] for j in range(r)] for i in range(r)]
    target_margin = p * p - 1
    assert all(sum(row) == target_margin for row in matrix)
    assert all(sum(matrix[i][j] for i in range(r)) == target_margin for j in range(r))
    assert [((sum(a % p for a in row) - (p - 1)) // p) for row in matrix] == list(t)
    assert [((sum(matrix[i][j] % p for i in range(r)) - (p - 1)) // p) for j in range(r)] == list(u)
    return matrix


def main():
    feasible = realize(5, [2, 0, 2, 0], [1, 1, 1, 1])
    assert feasible is not None
    assert not profile_criterion(5, [2, 2, 0, 0], [2, 2, 0, 0])
    assert realize(5, [2, 2, 0, 0], [2, 2, 0, 0]) is None
    assert realize(5, [2, 2, 0, 0], [2, 1, 1, 0]) is not None

    # Cross-check the closed cut criterion against max-flow for all bounded
    # equal-sum profiles in several small dimensions.
    for p, r in ((2, 2), (2, 3), (3, 2), (3, 3), (5, 3)):
        cap = ((r - 1) * (p - 1)) // p
        for total in range(r * cap + 1):
            profiles = []

            def build(prefix, left):
                if len(prefix) == r:
                    if left == 0:
                        profiles.append(tuple(prefix))
                    return
                for value in range(min(cap, left) + 1):
                    build(prefix + [value], left - value)

            build([], total)
            for t in profiles:
                for u in profiles:
                    criterion = profile_criterion(p, list(t), list(u))
                    row_margins = [p - 1 + p * z for z in t]
                    col_margins = [p - 1 + p * z for z in u]
                    source, sink = 0, 2 * r + 1
                    graph = [[] for _ in range(2 * r + 2)]
                    for i, margin in enumerate(row_margins):
                        add_edge(graph, source, 1 + i, margin)
                    for i in range(r):
                        for j in range(r):
                            add_edge(graph, 1 + i, 1 + r + j, p - 1)
                    for j, margin in enumerate(col_margins):
                        add_edge(graph, 1 + r + j, sink, margin)
                    feasible_by_flow = max_flow(graph, source, sink) == sum(row_margins)
                    assert criterion == feasible_by_flow, (p, r, t, u)
    print("matrix profile criterion and constructive example passed")
    print("feasible example:", feasible)


if __name__ == "__main__":
    main()
