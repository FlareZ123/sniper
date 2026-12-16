#!/usr/bin/env python3
"""Independent exact spectrum enumeration for diameter excess r=2.

Only Python's standard library is used. Vertices 0,...,D form a fixed
geodesic path; vertices D+1,D+2 are the two off-path vertices. The
attachment generator lists every subset of path vertices of index-span at
most two. The sole possible off-path edge is toggled independently.
"""
from collections import deque
from itertools import product


def attachment_sets(diameter):
    out = {()}
    for i in range(diameter + 1):
        out.add((i,))
    for i in range(diameter):
        out.add((i, i + 1))
    for i in range(diameter - 1):
        out.add((i, i + 2))
        out.add((i, i + 1, i + 2))
    return sorted(out)


def bfs(adjacency, source):
    distances = [-1] * len(adjacency)
    distances[source] = 0
    queue = deque([source])
    while queue:
        vertex = queue.popleft()
        for neighbor in adjacency[vertex]:
            if distances[neighbor] == -1:
                distances[neighbor] = distances[vertex] + 1
                queue.append(neighbor)
    return distances


def exact_spectrum(diameter):
    n = diameter + 3
    off = (diameter + 1, diameter + 2)
    path_edges = [(i, i + 1) for i in range(diameter)]
    patterns = attachment_sets(diameter)
    vectors = {}
    accepted = 0
    presentations = 2 * len(patterns) ** 2
    for off_edge, left_set, right_set in product((0, 1), patterns, patterns):
        edges = list(path_edges)
        if off_edge:
            edges.append(off)
        edges.extend((off[0], i) for i in left_set)
        edges.extend((off[1], i) for i in right_set)
        adjacency = [set() for _ in range(n)]
        for u, v in edges:
            adjacency[u].add(v)
            adjacency[v].add(u)
        degree = [len(neighbors) for neighbors in adjacency]
        if max(degree) > 4:
            raise AssertionError("degree cap violated")
        all_distances = [bfs(adjacency, v) for v in range(n)]
        if any(-1 in row for row in all_distances):
            continue
        if all_distances[0][diameter] != diameter:
            continue
        if max(max(row) for row in all_distances) != diameter:
            continue
        accepted += 1
        vector = [0, 0, 0]
        for u, v in edges:
            low, high = sorted((degree[u], degree[v]))
            for threshold in range(low + 1, high + 1):
                vector[threshold - 2] += 1
        vectors.setdefault(tuple(vector), (off_edge, left_set, right_set))
    return presentations, accepted, vectors


def pareto(vectors, maximize):
    result = []
    for vector in vectors:
        dominated = False
        for other in vectors:
            if other == vector:
                continue
            if maximize:
                dominates = all(a >= b for a, b in zip(other, vector))
            else:
                dominates = all(a <= b for a, b in zip(other, vector))
            if dominates:
                dominated = True
                break
        if not dominated:
            result.append(vector)
    return sorted(result)


EXPECTED = {
    2: ([(0, 6, 6), (1, 5, 4), (4, 4, 4)], [(0, 0, 0)]),
    3: ([(1, 7, 4), (2, 6, 6), (3, 5, 4), (4, 4, 4)], [(0, 0, 0)]),
    4: ([(2, 8, 8), (3, 7, 4), (4, 4, 4), (4, 6, 0)], [(0, 4, 0), (1, 1, 0)]),
    5: ([(2, 8, 8), (3, 7, 4), (4, 4, 4), (4, 6, 0)], [(0, 4, 0), (1, 1, 0)]),
    6: ([(2, 8, 8), (2, 10, 4), (3, 7, 4), (3, 9, 0), (4, 4, 4), (4, 6, 0)], [(0, 6, 0), (1, 1, 0)]),
    7: ([(2, 8, 8), (2, 10, 4), (3, 7, 4), (3, 9, 0), (4, 4, 4), (4, 6, 0)], [(0, 6, 0), (1, 1, 0)]),
    8: ([(2, 8, 8), (2, 10, 4), (2, 12, 0), (3, 7, 4), (3, 9, 0), (4, 4, 4), (4, 6, 0)], [(0, 6, 0), (1, 1, 0)]),
}
EXPECTED_COUNTS = {2: 13, 3: 22, 4: 34, 5: 36, 6: 39, 7: 40, 8: 41}


def main():
    spectra = {}
    for diameter in range(2, 14):
        presentations, accepted, vectors = exact_spectrum(diameter)
        spectra[diameter] = set(vectors)
        maxima = pareto(vectors, True)
        minima = pareto(vectors, False)
        key = min(diameter, 8)
        if len(vectors) != EXPECTED_COUNTS[key]:
            raise AssertionError((diameter, len(vectors), EXPECTED_COUNTS[key]))
        if (maxima, minima) != EXPECTED[key]:
            raise AssertionError((diameter, maxima, minima, EXPECTED[key]))
        print(f"D={diameter}: presentations={presentations}, admissible={accepted}, vectors={len(vectors)}")
        print(f"  max={maxima}")
        print(f"  min={minima}")
        if diameter <= 8:
            for vector in maxima + minima:
                print(f"  witness {vector}: {vectors[vector]}")
    for diameter in range(9, 14):
        if spectra[diameter] != spectra[8]:
            raise AssertionError(f"spectrum differs at D={diameter}")
    print("PASS: exact spectra agree for D=8,...,13; the central-bridge theorem extends this to all D>=13.")


if __name__ == "__main__":
    main()
