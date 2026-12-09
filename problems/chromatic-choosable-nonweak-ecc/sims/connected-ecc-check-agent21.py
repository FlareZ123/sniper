from itertools import product, permutations
from math import prod, factorial

def compositions_leq(total, r):
    if r == 0:
        yield ()
    else:
        for a in range(total + 1):
            for tail in compositions_leq(total - a, r - 1):
                yield (a,) + tail

def geometric_product(k, a):
    # Product over all k^r choices, using the exact hit histogram.
    counts = [1]
    for x in a:
        new = [0] * (len(counts) + 1)
        for j, v in enumerate(counts):
            new[j] += (k - x) * v
            new[j + 1] += x * v
        counts = new
    return prod((k - j) ** c for j, c in enumerate(counts))

cases = 0
for k in range(3, 8):
    for r in range(2, min(k, 5)):
        d, s = divmod(k, r)
        balanced = (d + 1,) * s + (d,) * (r - s)
        opt = geometric_product(k, balanced)
        for a in compositions_leq(k, r):
            actual = geometric_product(k, a)
            assert actual >= opt, (k, r, a)
            assert (actual == opt) == (sorted(a) == sorted(balanced)), (k, r, a)
            cases += 1

checks = 0
for k in range(3, 9):
    a, b = k // 2, k - k // 2
    right_lists = [(set((i + t) % k for t in range(a)),
                    set((j + t) % k for t in range(b)))
                   for i in range(k) for j in range(k)]
    target = k ** (a*b) * (k-2) ** (a*b) * (k-1) ** (k*k-2*a*b)
    for x, y in product(range(k), repeat=2):
        assert prod(k-(x in A)-(y in B) for A, B in right_lists) == target
        checks += 1
    if k % 2 == 0:
        halves = [set(range(a)), set(range(a, k))]
        for x, y in product(range(k), repeat=2):
            assert prod(k-(x in A)-(y in B) for A, B in product(halves, repeat=2)) == k*(k-2)*(k-1)**2
            checks += 1

for k in range(3, 7):
    for r in range(2, k):
        for C in permutations(range(k), k-1):
            assert len(set(range(k)) - set(C)) == 1
        assert factorial(k) * k == factorial(k-1) * k*k
print(f'PASS {cases} exact allocation comparisons; {checks} exact cyclic and half-block products')
