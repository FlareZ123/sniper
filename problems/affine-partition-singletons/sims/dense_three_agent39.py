"""Exact finite footprint and scalar checks for Agent39's dense-slice theorem."""
from itertools import product, combinations
from functools import reduce
from operator import or_
from math import comb

def shadow_min(dim, k):
    box = list(product(range(3), repeat=dim))
    cubics = [m for m in box if sum(m) == 3]
    shadows = [sum(1 << i for i,v in enumerate(box)
                   if all(a <= b for a,b in zip(m,v))) for m in cubics]
    vals = [reduce(or_, subset).bit_count() for subset in combinations(shadows,k)]
    return len(cubics), len(vals), min(vals)

def balanced3(k):
    a,b = divmod(k,3)
    return (3-b)*comb(a,2) + b*comb(a+1,2)

assert shadow_min(3,4) == (7,35,13)
assert shadow_min(4,7) == (16,11440,46)
assert all(8*balanced3(k)>k*(k-1) for k in range(10,28))
assert 8*balanced3(8)==56 and 8*balanced3(9)==72
for dim,k in [(3,4),(4,7)]:
    print(dim,k,shadow_min(dim,k))
print("All exact checks passed.")
