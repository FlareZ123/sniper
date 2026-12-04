#!/usr/bin/env python3
"""Exact diagnostics for the largest-block Gallai recolouring construction.

No external libraries. Every executed edge move is checked directly against
every possible third vertex, independently of the decomposition invariant.
The structural partition finder follows the disconnected-colour proof of
Gallai's substitution theorem. Its intermediate uniformity claims are asserted.
"""

from collections import Counter
from itertools import combinations
import json
import random
import time


def gallai(matrix):
    n = len(matrix)
    return all(len({matrix[i][j], matrix[i][k], matrix[j][k]}) <= 2
               for i, j, k in combinations(range(n), 3))


def gallai_partition(matrix):
    """Return a nontrivial homogeneous partition with <=2 cross colours."""
    n = len(matrix)
    assert n >= 2
    colors = {matrix[i][j] for i, j in combinations(range(n), 2)}
    if len(colors) <= 2:
        return [[i] for i in range(n)]

    for color in sorted(colors):
        unseen = set(range(n))
        components = []
        while unseen:
            seed = min(unseen)
            unseen.remove(seed)
            component = [seed]
            stack = [seed]
            while stack:
                vertex = stack.pop()
                adjacent = [w for w in sorted(unseen) if matrix[vertex][w] == color]
                for w in adjacent:
                    unseen.remove(w)
                    component.append(w)
                    stack.append(w)
            components.append(component)
        if len(components) == 1:
            continue
        assert 2 <= len(components) < n
        k = len(components)
        quotient = [[-1] * k for _ in range(k)]
        for i, j in combinations(range(k), 2):
            cross = {matrix[u][v] for u in components[i] for v in components[j]}
            assert len(cross) == 1 and color not in cross
            quotient[i][j] = quotient[j][i] = next(iter(cross))
        assert gallai(quotient)
        qparts = gallai_partition(quotient)
        parts = [[v for q in part for v in components[q]] for part in qparts]
        cross_colors = set()
        for first, second in combinations(parts, 2):
            cross = {matrix[u][v] for u in first for v in second}
            assert len(cross) == 1
            cross_colors.update(cross)
        assert len(cross_colors) <= 2
        return parts
    raise AssertionError("Gallai disconnected-colour lemma failed")


def reconfigure(initial, target):
    matrix = [row[:] for row in initial]
    n = len(matrix)
    assert gallai(matrix)
    moves = []
    counts = Counter()

    def set_edge(u, v, color):
        old = matrix[u][v]
        if old == color:
            return
        assert all(w in (u, v) or len({color, matrix[u][w], matrix[v][w]}) <= 2
                   for w in range(n)), (u, v, old, color)
        matrix[u][v] = matrix[v][u] = color
        edge = tuple(sorted((u, v)))
        counts[edge] += 1
        moves.append((u, v, old, color))

    def monochromatize(vertices, goal):
        if len(vertices) < 2:
            return
        local = [[matrix[u][v] for v in vertices] for u in vertices]
        parts = [[vertices[i] for i in part] for part in gallai_partition(local)]
        parts.sort(key=lambda part: (-len(part), min(part)))
        largest, *small = parts
        alpha = matrix[largest[0]][small[0][0]]
        colors_to_largest = [matrix[largest[0]][part[0]] for part in small]

        monochromatize(largest, goal)
        for part in small:
            monochromatize(part, alpha)

        for i, first in enumerate(small):
            for j in range(i + 1, len(small)):
                for u in first:
                    for v in small[j]:
                        set_edge(u, v, colors_to_largest[j])

        absorbed = largest[:]
        for part in small:
            for u, v in combinations(part, 2):
                set_edge(u, v, goal)
            for u in part:
                for v in absorbed:
                    set_edge(u, v, goal)
            absorbed.extend(part)
        assert all(matrix[u][v] == goal for u, v in combinations(vertices, 2))

    monochromatize(list(range(n)), target)
    assert all(matrix[u][v] == target for u, v in combinations(range(n), 2))
    assert len(moves) <= (n - 1) ** 2 if n else not moves
    if n >= 2:
        # An edge changes at its lowest partition at most twice and then only
        # upon membership in a nonlargest ancestor block (size doubles each).
        assert max(counts.values(), default=0) <= n.bit_length()
    return moves, counts


def nested_random(n, palette, rng):
    matrix = [[-1] * n for _ in range(n)]

    def fill(vertices):
        if len(vertices) < 2:
            return
        k = rng.randint(2, min(len(vertices), 7))
        shuffled = vertices[:]
        rng.shuffle(shuffled)
        parts = [[shuffled[i]] for i in range(k)]
        for v in shuffled[k:]:
            parts[rng.randrange(k)].append(v)
        a, b = rng.sample(range(palette), 2)
        for first, second in combinations(parts, 2):
            c = rng.choice((a, b))
            for u in first:
                for v in second:
                    matrix[u][v] = matrix[v][u] = c
        for part in parts:
            fill(part)

    fill(list(range(n)))
    return matrix


def prime_blowup(sizes, internal_color=2):
    """A red P4 (four blocks), or red C5 (five), and blue complement."""
    assert len(sizes) in (4, 5)
    parts = []
    offset = 0
    for size in sizes:
        parts.append(list(range(offset, offset + size)))
        offset += size
    matrix = [[-1] * offset for _ in range(offset)]
    for part in parts:
        for u, v in combinations(part, 2):
            matrix[u][v] = matrix[v][u] = internal_color
    red = {tuple(sorted((i, i + 1))) for i in range(len(sizes) - 1)}
    if len(sizes) == 5:
        red.add((0, 4))
    for i, j in combinations(range(len(parts)), 2):
        color = 0 if (i, j) in red else 1
        for u in parts[i]:
            for v in parts[j]:
                matrix[u][v] = matrix[v][u] = color
    return matrix


def main():
    started = time.monotonic()
    rng = random.Random(4603155)
    cases = 0
    total_moves = 0
    maximum_moves = 0
    maximum_edge_changes = 0
    examples = []
    for n in (2, 3, 4, 5, 6, 8, 12, 16, 24, 32, 48, 64):
        for palette in (3, 4, 7):
            for _ in range(10):
                matrix = nested_random(n, palette, rng)
                moves, counts = reconfigure(matrix, rng.randrange(palette))
                cases += 1
                total_moves += len(moves)
                maximum_moves = max(maximum_moves, len(moves))
                maximum_edge_changes = max(maximum_edge_changes, max(counts.values(), default=0))
    for sizes in ([2, 2, 2, 2], [1, 2, 2, 2], [2, 2, 2, 2, 2],
                  [1, 2, 2, 2, 2], [41, 1, 1, 1], [51, 1, 1, 1, 1]):
        matrix = prime_blowup(sizes)
        for target in range(4):
            moves, counts = reconfigure(matrix, target)
            cases += 1
            total_moves += len(moves)
            maximum_moves = max(maximum_moves, len(moves))
            maximum_edge_changes = max(maximum_edge_changes, max(counts.values(), default=0))
            examples.append({"sizes": sizes, "target": target, "moves": len(moves),
                             "bound": (sum(sizes) - 1) ** 2})
    print(json.dumps({"seed": 4603155, "cases": cases,
                      "exact_checked_moves": total_moves,
                      "maximum_moves": maximum_moves,
                      "maximum_changes_per_edge": maximum_edge_changes,
                      "special_cases": examples,
                      "seconds": time.monotonic() - started,
                      "result": "PASS"}, indent=2))


if __name__ == "__main__":
    main()
