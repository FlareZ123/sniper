from itertools import permutations
from math import prod, isqrt

for B, expect, exceptions, limit in [
    (list(range(1,10)), 35123514116515156931718809604096, [13],81),
    (list(range(2,9)), 4480729330423127040, [],64),
    (list(range(6,10)), 4302360, [17,19,37],81),
]:
    P = [p for p in range(11,limit+1) if all(p % d for d in range(2,isqrt(p)+1))]
    v = sum(prod(b**e for b,e in zip(B,perm)) for perm in permutations(range(len(B))))
    assert v == expect
    assert [p for p in P if v % p == 0] == exceptions
    print(B, v, exceptions)
