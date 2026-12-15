#!/usr/bin/env python3
"""Independent exact reconstruction of the anchorless 116-state parent graph."""
from collections import deque
from itertools import combinations
import hashlib

QUOTIENT = (2, 4, 1)  # 0 -> 1 -> 2 -> 0
TRANSITIVE3 = (6, 4, 0)
ANCHORLESS5 = (24, 1, 3, 6, 14)
EXPECTED_MASKS = (62, 60, 56, 2032, 2016, 1984, 1543, 71, 199, 391, 903)
EXPECTED_CYCLIC_TRIPLES = (
    73, 137, 265, 521, 1033, 81, 145, 273, 529, 1041, 97, 161, 289, 545,
    1057, 74, 138, 266, 522, 1034, 82, 146, 274, 530, 1042, 98, 162, 290,
    546, 1058, 76, 140, 268, 524, 1036, 84, 148, 276, 532, 1044, 100, 164,
    292, 548, 1060, 704, 1216, 832, 1344,
)
EXPECTED_STATES = (
    7, 11, 13, 14, 19, 21, 22, 25, 26, 28, 35, 37, 38, 41, 42, 44, 49, 50,
    52, 56, 67, 69, 70, 88, 104, 112, 131, 133, 134, 152, 168, 176, 193,
    194, 196, 200, 208, 224, 259, 261, 262, 280, 296, 304, 321, 322, 324,
    328, 336, 352, 385, 386, 388, 392, 400, 416, 448, 515, 517, 518, 536,
    552, 560, 577, 578, 580, 584, 592, 608, 641, 642, 644, 648, 656, 672,
    769, 770, 772, 776, 784, 800, 896, 1027, 1029, 1030, 1048, 1064, 1072,
    1089, 1090, 1092, 1096, 1104, 1120, 1153, 1154, 1156, 1160, 1168, 1184,
    1281, 1282, 1284, 1288, 1296, 1312, 1408, 1537, 1538, 1540, 1544, 1552,
    1568, 1600, 1664, 1792,
)


def substitute(quotient, children):
    offsets = []
    total = 0
    for child in children:
        offsets.append(total)
        total += len(child)
    out = [0] * total
    for i, child in enumerate(children):
        for x, mask in enumerate(child):
            for y in range(len(child)):
                if (mask >> y) & 1:
                    out[offsets[i] + x] |= 1 << (offsets[i] + y)
        for j, other in enumerate(children):
            if i != j and ((quotient[i] >> j) & 1):
                for x in range(len(child)):
                    out[offsets[i] + x] |= ((1 << len(other)) - 1) << offsets[j]
    return tuple(out)


def acyclic(tournament, state):
    vertices = [i for i in range(len(tournament)) if (state >> i) & 1]
    for i, j, k in combinations(vertices, 3):
        forward = ((tournament[i] >> j) & 1 and
                   (tournament[j] >> k) & 1 and
                   (tournament[k] >> i) & 1)
        backward = ((tournament[i] >> k) & 1 and
                    (tournament[k] >> j) & 1 and
                    (tournament[j] >> i) & 1)
        if forward or backward:
            return False
    return True


def slide(tournament, source, target):
    if source.bit_count() != 3 or target.bit_count() != 3:
        return False
    if not acyclic(tournament, source) or not acyclic(tournament, target):
        return False
    removed = source & ~target
    added = target & ~source
    if removed.bit_count() != 1 or added.bit_count() != 1:
        return False
    x = removed.bit_length() - 1
    y = added.bit_length() - 1
    return bool((tournament[x] >> y) & 1)


def bfs(graph, start):
    paths = {start: [start]}
    queue = deque([start])
    while queue:
        x = queue.popleft()
        for y in graph[x]:
            if y not in paths:
                paths[y] = paths[x] + [y]
                queue.append(y)
    return paths


def main():
    tournament = substitute(QUOTIENT, [TRANSITIVE3, TRANSITIVE3, ANCHORLESS5])
    assert tournament == EXPECTED_MASKS
    cycles = []
    for i, j, k in combinations(range(11), 3):
        if (((tournament[i] >> j) & 1 and (tournament[j] >> k) & 1 and
             (tournament[k] >> i) & 1) or
            ((tournament[i] >> k) & 1 and (tournament[k] >> j) & 1 and
             (tournament[j] >> i) & 1)):
            cycles.append((1 << i) | (1 << j) | (1 << k))
    assert tuple(cycles) == EXPECTED_CYCLIC_TRIPLES

    states = [s for s in range(1 << 11)
              if s.bit_count() == 3 and acyclic(tournament, s)]
    assert tuple(states) == EXPECTED_STATES
    assert len(states) == 116
    state_set = set(states)
    graph = {s: [t for t in states if slide(tournament, s, t)] for s in states}
    edge_count = sum(map(len, graph.values()))
    assert edge_count == 988

    reverse = {s: [] for s in states}
    for s, neighbors in graph.items():
        for t in neighbors:
            reverse[t].append(s)
    root = 7
    forward_paths = bfs(graph, root)
    to_root_paths = {s: list(reversed(p)) for s, p in bfs(reverse, root).items()}
    assert set(forward_paths) == state_set
    assert set(to_root_paths) == state_set
    assert max(map(len, forward_paths.values())) == 8
    assert max(map(len, to_root_paths.values())) == 8

    # Check every edge in both rooted path certificates against the literal
    # slide predicate, not merely against the generated adjacency lists.
    for paths in (forward_paths, to_root_paths):
        for path in paths.values():
            assert all(slide(tournament, x, y) for x, y in zip(path, path[1:]))

    canonical = "\n".join(f"{s}:{','.join(map(str, graph[s]))}" for s in states)
    digest = hashlib.sha256(canonical.encode()).hexdigest()
    print("PASS: quotient substitution masks and 49 directed 3-cycle masks")
    print(f"PASS: {len(states)} exact acyclic 3-subsets; {edge_count} directed slides")
    print("PASS: root 7 reaches every state and every state reaches root 7")
    print(f"PASS: maximum rooted witness length 7; adjacency SHA256 {digest}")


if __name__ == "__main__":
    main()
