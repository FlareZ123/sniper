#!/usr/bin/env python3
"""Independent set/poset reconstruction of the pinned 11-vertex substitution."""
from collections import deque
from itertools import combinations

Q = ((0, 1), (1, 2), (2, 0))
CHILD = ((6, 4, 0), (6, 4, 0), (24, 1, 3, 6, 14))
OFF = (0, 3, 6)
BLOCKS = (3, 3, 5)
N = sum(BLOCKS)

# Build the tournament as a relation on vertex pairs, not via the source's
# global bit-mask, candidate-enumeration, or slide implementation.
arc = set()
for b, size in enumerate(BLOCKS):
    for x in range(size):
        for y in range(size):
            if (CHILD[b][x] >> y) & 1:
                arc.add((OFF[b] + x, OFF[b] + y))
for b in range(3):
    for c in range(3):
        if (b, c) in Q:
            for x in range(BLOCKS[b]):
                for y in range(BLOCKS[c]):
                    arc.add((OFF[b] + x, OFF[c] + y))

assert all(((i, j) in arc) ^ ((j, i) in arc)
           for i in range(N) for j in range(i + 1, N))
assert not any((i, i) in arc for i in range(N))
masks = tuple(sum(1 << j for j in range(N) if (i, j) in arc)
              for i in range(N))
assert masks == (62, 60, 56, 2032, 2016, 1984, 1543, 71, 199, 391, 903)

def transitive(vertices):
    # A tournament is transitive iff it has a unique source; recurse.
    vertices = tuple(vertices)
    if len(vertices) < 2:
        return True
    sources = [v for v in vertices
               if all((v, w) in arc for w in vertices if w != v)]
    return len(sources) == 1 and transitive(
        w for w in vertices if w != sources[0])

triples = list(combinations(range(N), 3))
states = [s for s in triples if transitive(s)]
cyclic = [s for s in triples if not transitive(s)]
assert (len(triples), len(cyclic), len(states)) == (165, 49, 116)
assert states[0] == (0, 1, 2)
state_set = set(states)

def is_slide(source, target):
    removed = set(source) - set(target)
    added = set(target) - set(source)
    if len(removed) != 1 or len(added) != 1:
        return False
    x, y = next(iter(removed)), next(iter(added))
    return (x, y) in arc and target in state_set

graph = {s: [] for s in states}
reverse = {s: [] for s in states}
for source in states:
    for x in source:
        for y in range(N):
            if y not in source:
                target = tuple(sorted((set(source) - {x}) | {y}))
                if (x, y) in arc and target in state_set:
                    graph[source].append(target)
                    reverse[target].append(source)
assert sum(map(len, graph.values())) == 988

def bfs(adjacency, root):
    parent = {root: None}
    queue = deque([root])
    while queue:
        current = queue.popleft()
        for nxt in adjacency[current]:
            if nxt not in parent:
                parent[nxt] = current
                queue.append(nxt)
    assert len(parent) == len(adjacency)
    paths = {}
    for vertex in adjacency:
        path, current = [], vertex
        while current is not None:
            path.append(current)
            current = parent[current]
        paths[vertex] = tuple(reversed(path))
    return paths

root = states[0]
forward = bfs(graph, root)
backward_reversed = bfs(reverse, root)
for state, path in forward.items():
    assert path[0] == root and path[-1] == state
    assert all(is_slide(a, b) for a, b in zip(path, path[1:]))
for state, path in backward_reversed.items():
    reverse_path = tuple(reversed(path))
    assert reverse_path[0] == state and reverse_path[-1] == root
    assert all(is_slide(a, b) for a, b in zip(reverse_path, reverse_path[1:]))
assert max(len(p) - 1 for p in forward.values()) == 7
assert max(len(p) - 1 for p in backward_reversed.values()) == 7

# Independently verify the anchorless child feature used by the witness.
child_arc = {(i, j) for i in range(5) for j in range(5)
             if (CHILD[2][i] >> j) & 1}
def child_transitive(vertices):
    vertices = tuple(vertices)
    if len(vertices) < 2:
        return True
    sources = [v for v in vertices
               if all((v, w) in child_arc for w in vertices if w != v)]
    return len(sources) == 1 and child_transitive(
        w for w in vertices if w != sources[0])

child_four_sets = [s for s in combinations(range(5), 4)
                   if child_transitive(s)]
assert child_four_sets == [(1, 2, 3, 4)]
assert sum(1 << v for v in child_four_sets[0]) == 30
assert child_transitive((0, 1, 2)) and (7 & 30) != 7
incoming = []
for source in combinations(range(5), 3):
    if not child_transitive(source) or source == (0, 1, 2):
        continue
    for x in source:
        for y in range(5):
            if y not in source and (x, y) in child_arc:
                target = tuple(sorted((set(source) - {x}) | {y}))
                if target == (0, 1, 2):
                    incoming.append((source, x, y))
assert incoming == []

print("PASS: independent relation/poset reconstruction")
print("165 triples = 49 cyclic + 116 transitive; 988 directed slides")
print("BFS: every state reaches root and is reachable from root")
print("maximum path length: 7 edges in each direction")
print("child: unique transitive 4-set mask 30; triple mask 7 has no incoming slide")

# Extra scope check: enumerate every 5-subset against the dossier's U5 model.
from itertools import permutations

def u5_arc(i, j):
    if {i, j} == {0, 1}:
        return (i, j) == (1, 0)
    return (j - i) % 5 in (1, 2)

u5 = {(i, j) for i in range(5) for j in range(5)
      if i != j and u5_arc(i, j)}

def is_u5_copy(vertices):
    for ordering in permutations(vertices):
        if all(((ordering[i], ordering[j]) in arc) == ((i, j) in u5)
               for i in range(5) for j in range(5) if i != j):
            return True
    return False

five_sets = list(combinations(range(N), 5))
copies = [s for s in five_sets if is_u5_copy(s)]
assert len(five_sets) == 462 and copies == []
print("PASS: all 462 induced five-sets are U5-free under the dossier orientation")
