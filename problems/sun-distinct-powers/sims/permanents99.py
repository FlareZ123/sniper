from itertools import permutations
from math import prod, isqrt

P = [p for p in range(11, 65) if all(p % d for d in range(2, isqrt(p)+1))]
for B, expect, exceptions in [
    (list(range(1,9)), 280486193644638162542592, [11,17,61]),
    (list(range(5,9)), 1827328, [43]),
]:
    v = sum(prod(b**e for b,e in zip(B,perm)) for perm in permutations(range(len(B))))
    assert v == expect
    assert [p for p in P if v % p == 0] == exceptions
    print(B, v, exceptions)
