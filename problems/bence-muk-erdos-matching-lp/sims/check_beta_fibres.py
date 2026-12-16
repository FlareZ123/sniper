from itertools import combinations
from math import prod

def beta(c, n):
    complement = [x for x in range(n) if x not in c]
    return tuple(complement[1::2])

def gap_product(e, n):
    gaps = (e[0],) + tuple(e[i] - e[i - 1] - 1 for i in range(1, len(e))) + (n - 1 - e[-1],)
    return prod(gaps)

for r in range(1, 6):
    n = 3 * r + 1
    fibres = {}
    for c in combinations(range(n), r):
        e = beta(c, n)
        fibres[e] = fibres.get(e, 0) + 1
    all_e = list(combinations(range(n), r))
    for e in all_e:
        assert fibres.get(e, 0) == gap_product(e, n), (r, e, fibres.get(e, 0), gap_product(e, n))
    print(f"r={r}: all {len(all_e)} fibres verified")
