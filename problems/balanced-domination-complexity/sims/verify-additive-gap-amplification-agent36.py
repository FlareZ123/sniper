#!/usr/bin/env python3
"""Exact local certificate for Agent 36's connected additive-gap amplification.

Standard library only. The companion proof establishes the arbitrary-size
bijection and complexity theorem. This checker verifies the leaf response,
all ternary boundary cases of the connector, and concrete product extensions.
"""
from collections import deque
from fractions import Fraction
from itertools import product
import json

B = [
    [1, 1, 0, 0, 0, 0],
    [1, 0, 1, 0, 0, 0],
    [0, 0, 1, 1, 0, 0],
    [0, 0, 0, 1, 1, 0],
    [1, 0, 0, 1, 0, 1],
    [0, 1, 0, 0, 1, 1],
]
H_EDGES = [(i, 6+j) for i in range(6) for j in range(6) if B[i][j]]
H_RESPONSE = [-1, 1, 0, -1, 0, 1, 0, 0, -1, 1, 0, -1]


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def sums(values, edges):
    answer = list(values)
    for a, b in edges:
        answer[a] += values[b]
        answer[b] += values[a]
    return answer


def determinant(matrix):
    a = [[Fraction(x) for x in row] for row in matrix]
    answer = Fraction(1)
    for j in range(len(a)):
        pivot = next((i for i in range(j, len(a)) if a[i][j]), None)
        if pivot is None:
            return Fraction(0)
        if pivot != j:
            a[j], a[pivot] = a[pivot], a[j]
            answer = -answer
        p = a[j][j]
        answer *= p
        for i in range(j+1, len(a)):
            t = a[i][j] / p
            for k in range(j+1, len(a)):
                a[i][k] -= t * a[j][k]
            a[i][j] = 0
    return answer


def shape(n, edges):
    require(len(edges) == len(set(tuple(sorted(e)) for e in edges)), "parallel edge")
    adjacency = [[] for _ in range(n)]
    for a, b in edges:
        require(0 <= a < n and 0 <= b < n and a != b, "bad edge")
        adjacency[a].append(b)
        adjacency[b].append(a)
    require(all(len(row) in (2, 3) for row in adjacency), "wrong degree")
    color = [-1] * n
    color[0] = 0
    queue = deque([0])
    while queue:
        v = queue.popleft()
        for w in adjacency[v]:
            if color[w] == -1:
                color[w] = 1 - color[v]
                queue.append(w)
            require(color[w] != color[v], "not bipartite")
    require(-1 not in color, "not connected")
    girth = n + 1
    for root in range(n):
        dist = [-1] * n
        parent = [-1] * n
        dist[root] = 0
        queue = deque([root])
        while queue:
            v = queue.popleft()
            for w in adjacency[v]:
                if dist[w] == -1:
                    dist[w], parent[w] = dist[v] + 1, v
                    queue.append(w)
                elif parent[v] != w:
                    girth = min(girth, dist[v] + dist[w] + 1)
    return color, girth


def leaf_gadget(length):
    require(length >= 1 and length % 6 == 1, "unsafe stretch length")
    values = list(H_RESPONSE)
    edges = []
    for a, b in H_EDGES:
        pattern = [H_RESPONSE[a], H_RESPONSE[b], -H_RESPONSE[a]-H_RESPONSE[b]]
        path = [a]
        for i in range(1, length):
            path.append(len(values))
            values.append(pattern[i % 3])
        path.append(b)
        edges.extend(zip(path, path[1:]))
    require(len(values) == 14*length-2, "leaf order")
    require(len(edges) == 14*length, "leaf edge count")
    require(values[0] == sum(values) == -1, "leaf response weight/root")
    require(set(values) <= {-1, 0, 1}, "nonternary response")
    require(sums(values, edges) == [-1]+[0]*(len(values)-1), "leaf equations")
    require(shape(len(values), edges)[1] == 6*length, "leaf girth")
    return values, edges


def connector_cases(leaf_values, leaf_edges):
    m = len(leaf_values)
    edges = [(0, 1), (1, 2)] + [(2+a, 2+b) for a, b in leaf_edges]
    accepted = []
    for a, b, h, u in product((-1, 0, 1), repeat=4):
        values = [h, u] + [u*x for x in leaf_values]
        residual = sums(values, edges)
        residual[0] += a+b
        if not any(residual):
            require(h == 0 and u == -a-b, "connector forcing")
            require(sum(values) == 0, "connector weight")
            accepted.append((a, b, h, u))
    expected = [(a, b, 0, -a-b) for a, b in product((-1, 0, 1), repeat=2)
                if abs(a+b) <= 1]
    require(sorted(accepted) == sorted(expected), "connector boundary relation")
    require([x for x in accepted if x[:2] == (0, 0)] == [(0, 0, 0, 0)],
            "zero ports do not force zero connector")
    require(m+2 == 14*((m+2)//14), "connector order")
    return edges


def small_source(leaf_values, leaf_edges):
    # The incidence system r+t=0, t+s=0, with a special double-star at r.
    old_edges = [(0,3),(1,3),(1,4),(2,4),(1,5),(2,6),
                 (0,7),(7,8),(7,9),(8,10),(8,11)]
    old_values = [1,-1,1,0,0,1,-1,-1,-1,1,1,1]
    leaves = {5,6,9,10,11}
    retained = [v for v in range(12) if v not in leaves]
    rename = {v: i for i, v in enumerate(retained)}
    values = [old_values[v] for v in retained]
    edges = [(rename[a], rename[b]) for a, b in old_edges
             if a not in leaves and b not in leaves]
    for leaf in sorted(leaves):
        parent = next(b if a == leaf else a for a, b in old_edges
                      if leaf in (a, b))
        offset = len(values)
        values.extend(old_values[parent]*x for x in leaf_values)
        edges.extend((offset+a, offset+b) for a, b in leaf_edges)
        edges.append((rename[parent], offset))
    require(sum(values) == 2 and not any(sums(values, edges)), "source witness")
    ports = (rename[3], rename[4])
    colors, girth = shape(len(values), edges)
    require(colors[ports[0]] == colors[ports[1]], "port colors")
    require(all(values[p] == 0 for p in ports), "port values")
    return values, edges, ports, girth


def verify():
    matrix = [[int(i == j) for j in range(12)] for i in range(12)]
    for a, b in H_EDGES:
        matrix[a][b] = matrix[b][a] = 1
    require(determinant(matrix) == 1, "leaf matrix not nonsingular")
    require(all(abs(H_RESPONSE[a]+H_RESPONSE[b]) <= 1 for a, b in H_EDGES),
            "unsafe leaf edge")

    results = []
    for length in (1, 7):
        leaf_values, leaf_edges = leaf_gadget(length)
        connector_edges = connector_cases(leaf_values, leaf_edges)
        source_values, source_edges, ports, girth = small_source(leaf_values, leaf_edges)
        n, c = len(source_values), len(leaf_values)+2
        for copies in (1, 2, 3):
            edges = [(j*n+a, j*n+b) for j in range(copies) for a, b in source_edges]
            for j in range(copies-1):
                offset = copies*n + j*c
                edges.extend((offset+a, offset+b) for a, b in connector_edges)
                edges.extend([(j*n+ports[1], offset), ((j+1)*n+ports[0], offset)])
            order = copies*n + (copies-1)*c
            require(order == copies*n + 14*length*(copies-1), "chain order")
            require(shape(order, edges)[1] == 6*length, "chain structure/girth")
            count = 0
            for choice in product((-1, 0, 1), repeat=copies):
                values = [x*v for x in choice for v in source_values]+[0]*((copies-1)*c)
                require(not any(sums(values, edges)), "product extension fails")
                require(sum(values) == 2*sum(choice), "weight not additive")
                count += 1
            results.append(dict(length=length, copies=copies, order=order,
                                girth=girth, product_extensions=count))
    print(json.dumps({"status": "PASS", "connector_ternary_boundary_pairs": 7,
                      "leaf_determinant": 1, "examples": results}, indent=2))


if __name__ == "__main__":
    verify()
