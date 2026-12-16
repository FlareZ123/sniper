from fractions import Fraction
from itertools import product

r, s = 3, 5
N = 1 << r
gs = tuple(range(1, N))
xs = (Fraction(1, 10), Fraction(1, 2), Fraction(9, 10))


def rank(vectors):
    pivots = {}
    for value in vectors:
        x = value
        while x:
            bit = x.bit_length() - 1
            if bit in pivots:
                x ^= pivots[bit]
            else:
                pivots[bit] = x
                break
    return len(pivots)


def candidate(x):
    v = (1 - x) / (1 + x)
    A = (1 + x) / 2
    return A**s * (1 + 2*v**3 + v**4)


best = [None] * len(xs)
argmin = [None] * len(xs)
feasible = 0
for z in product(range(-2, 8), repeat=len(gs)):
    if sum(z) != s:
        continue
    support = [g for g, a in zip(gs, z) if a]
    if rank(support) != r:
        continue
    feasible += 1
    weights = [
        sum(a for g, a in zip(gs, z) if (t & g).bit_count() & 1)
        for t in range(N)
    ]
    for j, x in enumerate(xs):
        value = sum((x**w for w in weights), Fraction(0)) / N
        if best[j] is None or value < best[j]:
            best[j], argmin[j] = value, z
        assert value >= candidate(x)

print("coefficient_box=[-2,7]^7; total_vectors=10000000")
print("full_rank_sum5_vectors=", feasible)
for x, value, z in zip(xs, best, argmin):
    print("x=", x, "minimum=", value, "balanced_candidate=", candidate(x), "argmin=", z)
