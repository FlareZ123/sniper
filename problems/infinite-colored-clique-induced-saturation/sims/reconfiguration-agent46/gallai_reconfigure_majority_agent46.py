#!/usr/bin/env python3
"""Majority-group Gallai recolouring, with exact checks of every actual move.

This new diagnostic preserves gallai_reconfigure_agent46.py unchanged.  The
construction has length at most floor((n-1)(3n-2)/4), n >= 1.  Its structural
partition finder is imported from that earlier diagnostic; local legality is
checked directly against every third vertex before every actual edge change.
The exhaustive ternary generator is independent of the partition finder.
"""

from collections import Counter
from itertools import combinations, product
import json
import random
import time

from gallai_reconfigure_agent46 import gallai, gallai_partition, nested_random, prime_blowup


def bound(n):
    return (n - 1) * (3 * n - 2) // 4 if n else 0


def cograph_cotree(quotient, alpha):
    """Return a nested list of quotient vertices, asserting union/join splits."""
    def components(vertices, want_edge):
        unseen = set(vertices)
        result = []
        while unseen:
            v = min(unseen)
            unseen.remove(v)
            component, stack = [v], [v]
            while stack:
                v = stack.pop()
                adjacent = [w for w in sorted(unseen)
                            if (quotient[v][w] == alpha) == want_edge]
                for w in adjacent:
                    unseen.remove(w)
                    component.append(w)
                    stack.append(w)
            result.append(component)
        return result

    def build(vertices):
        if len(vertices) == 1:
            return vertices[0]
        parts = components(vertices, True)
        if len(parts) == 1:
            parts = components(vertices, False)
        assert len(parts) >= 2, ("quotient is not a cograph", vertices)
        return [build(part) for part in parts]

    return build(list(range(len(quotient))))


def checked_editor(initial):
    matrix = [row[:] for row in initial]
    n = len(matrix)
    assert gallai(matrix)
    moves, counts = [], Counter()

    def set_edge(u, v, color):
        old = matrix[u][v]
        if old == color:
            return
        assert all(w in (u, v) or len({color, matrix[u][w], matrix[v][w]}) <= 2
                   for w in range(n)), (u, v, old, color)
        matrix[u][v] = matrix[v][u] = color
        counts[tuple(sorted((u, v)))] += 1
        moves.append((u, v, old, color))

    return matrix, moves, counts, set_edge


def erase_cotree(tree, blocks, goal, set_edge):
    if isinstance(tree, int):
        return blocks[tree][:]
    children = [erase_cotree(child, blocks, goal, set_edge) for child in tree]
    for first, second in combinations(children, 2):
        for u in first:
            for v in second:
                set_edge(u, v, goal)
    return [v for child in children for v in child]


def reconfigure_majority(initial, target):
    matrix, moves, counts, set_edge = checked_editor(initial)
    n = len(matrix)
    node_records = []

    def monochromatize(vertices, goal):
        size = len(vertices)
        if size < 2:
            return
        start = len(moves)
        local = [[matrix[u][v] for v in vertices] for u in vertices]
        parts = [[vertices[i] for i in part] for part in gallai_partition(local)]
        parts.sort(key=lambda part: (-len(part), min(part)))
        largest, *small = parts
        alpha = matrix[largest[0]][small[0][0]]
        colors_to_largest = [matrix[largest[0]][part[0]] for part in small]
        cross_palette = {matrix[first[0]][second[0]]
                         for first, second in combinations(parts, 2)}
        assert len(cross_palette) <= 2

        monochromatize(largest, goal)
        for part in small:
            monochromatize(part, alpha)

        # A category consists of block pairs within one d_i group, or across
        # the two d_i groups.  Majority is weighted by individual vertex pairs.
        categories = {}
        for i, j in combinations(range(len(small)), 2):
            key = tuple(sorted((colors_to_largest[i], colors_to_largest[j])))
            categories.setdefault(key, []).append((i, j))
        edit_start = len(moves)
        q = sum(len(first) * len(second) for first, second in combinations(small, 2))
        for pairs in categories.values():
            weights = Counter()
            for i, j in pairs:
                color = matrix[small[i][0]][small[j][0]]
                weights[color] += len(small[i]) * len(small[j])
            majority = min(weights, key=lambda color: (-weights[color], color))
            for i, j in pairs:
                for u in small[i]:
                    for v in small[j]:
                        set_edge(u, v, majority)
        assert 2 * (len(moves) - edit_start) <= q

        # Snapshot the cograph quotient before any target-colour erasures.
        quotient = [[-1] * len(parts) for _ in parts]
        for i, j in combinations(range(len(parts)), 2):
            crossing = {matrix[u][v] for u in parts[i] for v in parts[j]}
            assert len(crossing) == 1
            quotient[i][j] = quotient[j][i] = next(iter(crossing))
        tree = cograph_cotree(quotient, alpha)

        for part in small:
            for u, v in combinations(part, 2):
                set_edge(u, v, goal)
        erase_cotree(tree, parts, goal, set_edge)
        actual = len(moves) - start
        assert actual <= bound(size), (size, actual, bound(size))
        assert all(matrix[u][v] == goal for u, v in combinations(vertices, 2))
        node_records.append({"n": size, "block_sizes": list(map(len, parts)),
                             "moves": actual, "bound": bound(size)})

    monochromatize(list(range(n)), target)
    assert all(matrix[u][v] == target for u, v in combinations(range(n), 2))
    assert len(moves) <= bound(n)
    return moves, counts, node_records


def validate_path(initial, target, moves):
    """Separate replay: verify claimed old values and all affected triangles."""
    matrix = [row[:] for row in initial]
    n = len(matrix)
    assert gallai(matrix)
    for u, v, old, new in moves:
        assert 0 <= u < n and 0 <= v < n and u != v
        assert old != new and matrix[u][v] == matrix[v][u] == old
        matrix[u][v] = matrix[v][u] = new
        for w in range(n):
            if w not in (u, v):
                assert len({matrix[u][v], matrix[u][w], matrix[v][w]}) <= 2
    assert all(matrix[u][v] == target for u, v in combinations(range(n), 2))


def witness_32():
    initial = prime_blowup([2, 2, 2, 2], internal_color=2)
    matrix, moves, _, set_edge = checked_editor(initial)
    set_edge(0, 1, 1)
    set_edge(2, 3, 1)
    for u in (0, 1):
        for v in (2, 3):
            set_edge(u, v, 1)
    completion = [[1 if color == 2 else color for color in row] for row in matrix]
    tree = cograph_cotree(completion, 0)
    erase_cotree(tree, [[i] for i in range(8)], 2, set_edge)
    assert len(moves) == 32
    validate_path(initial, 2, moves)
    return moves


def exhaustive_ternary(n):
    """Independent full edge-assignment generator, rejecting rainbow triples."""
    edges = list(combinations(range(n), 2))
    for assignment in product(range(3), repeat=len(edges)):
        matrix = [[-1] * n for _ in range(n)]
        for (u, v), color in zip(edges, assignment):
            matrix[u][v] = matrix[v][u] = color
        if gallai(matrix):
            yield matrix


def main():
    started = time.monotonic()
    cases, total_moves, maximum_moves, maximum_edge_changes = 0, 0, 0, 0
    exhaustive_counts, special_cases = [], []

    def check(matrix, target):
        nonlocal cases, total_moves, maximum_moves, maximum_edge_changes
        moves, counts, _ = reconfigure_majority(matrix, target)
        validate_path(matrix, target, moves)
        cases += 1
        total_moves += len(moves)
        maximum_moves = max(maximum_moves, len(moves))
        maximum_edge_changes = max(maximum_edge_changes, max(counts.values(), default=0))
        return len(moves)

    for n in range(6):
        colorings = 0
        for matrix in exhaustive_ternary(n):
            colorings += 1
            for target in range(4):
                check(matrix, target)
        exhaustive_counts.append({"n": n, "ternary_gallai_colorings": colorings,
                                  "targets_per_coloring": 4})

    rng = random.Random(4603156)
    for n in (2, 3, 4, 5, 6, 8, 12, 16, 24, 32, 48, 64):
        for palette in (3, 4, 7):
            for _ in range(10):
                matrix = nested_random(n, palette, rng)
                check(matrix, rng.randrange(palette + 1))
    for sizes in ([2, 2, 2, 2], [1, 2, 2, 2], [2, 2, 2, 2, 2],
                  [1, 2, 2, 2, 2], [41, 1, 1, 1], [51, 1, 1, 1, 1]):
        matrix = prime_blowup(sizes)
        for target in range(4):
            actual = check(matrix, target)
            special_cases.append({"sizes": sizes, "target": target, "moves": actual,
                                  "bound": bound(sum(sizes))})
    exact_witness = witness_32()
    print(json.dumps({"seed": 4603156, "cases": cases,
                      "exact_checked_moves": total_moves,
                      "independently_replayed_moves": total_moves,
                      "maximum_moves": maximum_moves,
                      "maximum_changes_per_edge": maximum_edge_changes,
                      "exhaustive_counts": exhaustive_counts,
                      "special_cases": special_cases,
                      "n8_exact_32_witness": exact_witness,
                      "seconds": time.monotonic() - started,
                      "result": "PASS"}, indent=2))


if __name__ == "__main__":
    main()
