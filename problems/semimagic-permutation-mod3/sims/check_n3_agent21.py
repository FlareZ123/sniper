"""Exact order-three ternary semi-magic signed Cayley BFS."""
from collections import Counter, deque
from itertools import permutations

n = 3
gens = [
    tuple([s * (p[i] == j) for i in range(n - 1) for j in range(n - 1)] + [s])
    for p in permutations(range(n)) for s in (1, 2)
]
zero = (0,) * 5
distance = {zero: 0}
queue = deque([zero])
counts = Counter()
while queue:
    a = queue.popleft()
    counts[distance[a], a[-1]] += 1
    for p in gens:
        b = tuple((x + y) % 3 for x, y in zip(a, p))
        if b not in distance:
            distance[b] = distance[a] + 1
            queue.append(b)
assert len(distance) == 243
table = [[counts[d, s] for s in range(3)] for d in range(5)]
assert table == [[1,0,0],[0,6,6],[30,15,15],[38,51,51],[12,9,9]]
print(table)
