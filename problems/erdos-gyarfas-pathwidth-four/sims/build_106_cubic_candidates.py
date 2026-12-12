#!/usr/bin/env python3
"""Reproduce cubic 106-vertex candidates from the 105-vertex width-four core.

Source data: Cameron-Lyons/formal-math-lab, commit
38106d72c9812c4edcfb8de714539c71d40d2506,
erdos/64-power-of-two-cycles/scripts/treewidth_four_example.py.

The recipe is data; this implementation independently reconstructs the
recursive triangle-gluing, closes the two degree-two terminals, then splits
the unique degree-four vertex in each of its three pair partitions.
It checks cubicity, connectivity, simplicity, and reports which of 4-, 8-,
and 16-cycles occur by exhaustive simple-cycle enumeration. Only split 0
avoids all three lengths. See exact_pw6_agent38.py for exact pathwidth six.
"""
from collections import Counter, deque
from itertools import combinations, permutations

RECIPE = [
    (7, (0, 0), (0, 0), (0, 0)),
    (3, (0, 0), (0, 0), (1, 0)),
    (0, (0, 0), (2, 2), (2, 1)),
    (1, (0, 0), (0, 0), (3, 3)),
    (0, (0, 0), (3, 5), (4, 4)),
    (1, (0, 0), (0, 0), (3, 0)),
    (0, (0, 0), (6, 1), (4, 4)),
    (1, (0, 0), (0, 0), (7, 0)),
    (1, (0, 0), (0, 0), (7, 1)),
    (1, (0, 0), (0, 0), (8, 0)),
    (3, (0, 0), (0, 0), (0, 0)),
    (2, (0, 0), (11, 1), (1, 0)),
    (0, (0, 0), (2, 2), (12, 1)),
    (0, (0, 0), (3, 4), (13, 5)),
    (0, (0, 0), (0, 0), (14, 0)),
    (0, (0, 0), (15, 2), (7, 1)),
    (0, (0, 0), (8, 0), (16, 4)),
    (0, (0, 0), (0, 0), (17, 0)),
    (0, (0, 0), (10, 1), (18, 2)),
    (0, (0, 0), (9, 0), (19, 0)),
    (0, (0, 0), (8, 0), (20, 1)),
    (0, (0, 0), (5, 4), (21, 4)),
]
FACES = ((0, 1, 3), (0, 2, 3), (1, 2, 3))
ORDERS = tuple(permutations(range(3)))


def construct_core():
    """Build the 105-vertex recursive partial-3-tree core."""
    pieces = [[set(), set(), set()]]
    for mask, *children in RECIPE:
        current = [set() for _ in range(4)]
        for coordinate in range(3):
            if mask & (1 << coordinate):
                current[coordinate].add(3)
                current[3].add(coordinate)
        for (child_index, orientation), face in zip(children, FACES, strict=True):
            source = pieces[child_index]
            boundary_map = [
                face[ORDERS[orientation].index(i)] for i in range(3)
            ]
            internal_map = list(
                range(len(current), len(current) + len(source) - 3)
            )
            mapping = boundary_map + internal_map
            current.extend(set() for _ in source[3:])
            for old_vertex, old_neighbors in enumerate(source):
                current[mapping[old_vertex]].update(
                    mapping[neighbor] for neighbor in old_neighbors
                )
        pieces.append(current)
    return pieces[-1]


def close_terminals():
    graph = construct_core()
    assert len(graph) == 105
    assert Counter(map(len, graph)) == Counter({2: 2, 3: 102, 4: 1})
    terminals = [v for v, neighbors in enumerate(graph) if len(neighbors) == 2]
    assert len(terminals) == 2
    x, y = terminals
    graph[x].add(y)
    graph[y].add(x)
    assert Counter(map(len, graph)) == Counter({3: 104, 4: 1})
    return graph


def split_degree_four(graph, vertex, side):
    """Replace vertex by adjacent v_left,v_right, assigning two neighbors each."""
    n = len(graph)
    side = set(side)
    other_side = set(graph[vertex]) - side
    assert len(side) == len(other_side) == 2
    left, right = vertex, n
    result = [set() for _ in range(n + 1)]

    for u, neighbors in enumerate(graph):
        if u == vertex:
            continue
        for w in neighbors:
            if w == vertex:
                result[u].add(left if u in side else right)
            elif u < w:
                result[u].add(w)
                result[w].add(u)

    result[left].add(right)
    result[right].add(left)
    for u in side:
        result[left].add(u)
        result[u].add(left)
    for u in other_side:
        result[right].add(u)
        result[u].add(right)
    return result


def connected(graph):
    seen = {0}
    queue = deque([0])
    while queue:
        v = queue.popleft()
        for w in graph[v] - seen:
            seen.add(w)
            queue.append(w)
    return len(seen) == len(graph)


def has_cycle_length(graph, target):
    """Exact DFS; start is the least-labelled vertex of each counted cycle."""
    n = len(graph)
    for start in range(n):
        def extend(v, depth, used):
            if depth == target - 1:
                return start in graph[v]
            for w in graph[v]:
                if w > start and w not in used:
                    if extend(w, depth + 1, used | {w}):
                        return True
            return False
        if extend(start, 0, {start}):
            return True
    return False


def graph6(graph):
    """Encode a simple undirected graph in graph6 format."""
    n = len(graph)
    if n <= 62:
        prefix = [n + 63]
    elif n <= 258047:
        prefix = [ord("~"), ((n >> 12) & 63) + 63,
                  ((n >> 6) & 63) + 63, (n & 63) + 63]
    else:
        raise ValueError("graph6 order exceeds supported range")
    bits = []
    for i in range(n):
        for j in range(i + 1, n):
            bits.append(1 if j in graph[i] else 0)
    for start in range(0, len(bits), 6):
        chunk = bits[start:start + 6]
        chunk += [0] * (6 - len(chunk))
        value = 0
        for bit in chunk:
            value = (value << 1) | bit
        prefix.append(value + 63)
    return bytes(prefix).decode("ascii")


def validate(graph):
    n = len(graph)
    assert n == 106
    assert all(v not in graph[v] for v in range(n))
    assert all(v in graph[w] for v in range(n) for w in graph[v])
    assert all(len(graph[v]) == 3 for v in range(n))
    assert connected(graph)
    forbidden = [length for length in (4, 8, 16)
                 if has_cycle_length(graph, length)]
    return {
        "vertices": n,
        "edges": sum(map(len, graph)) // 2,
        "degree_sequence": dict(Counter(map(len, graph))),
        "connected": True,
        "cycles_4_8_16": bool(forbidden),
        "forbidden_cycle_lengths_present": forbidden,
        "graph6": graph6(graph),
    }


def main():
    core = close_terminals()
    assert connected(core)
    assert all(v not in core[v] for v in range(len(core)))
    assert all(v in core[w] for v in range(len(core)) for w in core[v])
    assert all(not has_cycle_length(core, length) for length in (4, 8, 16))
    degree_four = [v for v, row in enumerate(core) if len(row) == 4]
    assert len(degree_four) == 1
    v = degree_four[0]
    neighbors = sorted(core[v])
    outputs = []
    # One representative of each unordered 2+2 partition.
    for side in combinations(neighbors, 2):
        if min(neighbors) not in side:
            continue
        candidate = split_degree_four(core, v, side)
        record = validate(candidate)
        record["split_vertex"] = v
        record["split_neighbors_left"] = list(side)
        record["split_neighbors_right"] = sorted(set(neighbors) - set(side))
        outputs.append(record)
    assert len(outputs) == 3
    for i, record in enumerate(outputs):
        print(f"candidate_{i}: {record}")
    assert [r["forbidden_cycle_lengths_present"] for r in outputs] == [[], [8, 16], [8, 16]]
    print("All three are connected cubic graphs; only candidate_0 avoids 4-, 8-, and 16-cycles.")
    print("See exact_pw6_agent38.py for the common width-six ordering and exact lower bound.")


if __name__ == "__main__":
    main()
