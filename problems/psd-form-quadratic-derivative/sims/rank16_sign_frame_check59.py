"""Exact finite check of the 16-line sign-frame pair directions."""
from collections import Counter
from itertools import combinations, product
from math import prod

U = [(1,) + eps for eps in product((-1, 1), repeat=5) if prod(eps) == 1]
assert len(U) == 16

def projective(v):
    first = next(x for x in v if x)
    sign = 1 if first > 0 else -1
    return tuple(sign * x for x in v)

counts = Counter()
for i, j in combinations(range(16), 2):
    for sign in (1, -1):
        z = projective(tuple(U[i][k] + sign * U[j][k] for k in range(6)))
        support = sum(x != 0 for x in z)
        assert support in (2, 4)
        counts[z] += 1

by_support = Counter(sum(x != 0 for x in v) for v in counts)
by_multiplicity = Counter(counts.values())
assert by_support == {2: 30, 4: 120}
assert by_multiplicity == {4: 30, 1: 120}

G = [[sum(U[i][k] * U[j][k] for k in range(6)) for j in range(16)] for i in range(16)]
assert all(G[i][i] == 6 for i in range(16))
assert all(G[i][j] in (-2, 2) for i in range(16) for j in range(16) if i != j)
A = [[G[i][j] // 2 for j in range(16)] for i in range(16)]
assert all(A[i][i] == 3 for i in range(16))
A2 = [[sum(A[i][k] * A[k][j] for k in range(16)) for j in range(16)] for i in range(16)]
assert A2 == [[8 * A[i][j] for j in range(16)] for i in range(16)]

print("sign lines: 16; unordered pairs: 120")
print("pair-direction projective lines by support:", dict(by_support))
print("multiplicity histogram:", dict(by_multiplicity))
print("canonical half-Gram matrix satisfies A^2 = 8 A")
