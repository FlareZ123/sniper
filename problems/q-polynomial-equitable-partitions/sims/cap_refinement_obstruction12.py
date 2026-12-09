"""Exact small binary cap mask census; Python standard library only."""
from collections import Counter
from fractions import Fraction
from math import comb, isqrt

a, b = 8, 1
S = [(x << b) | y for x in range(128) if x.bit_count() >= 5
     for y in range(1 << b)]
L = len(S)
assert L == 58
D = set(S)
assert 0 not in D
assert all(x ^ y not in D for x in D for y in D if x != y)
assert D | {x ^ y for x in D for y in D} == set(range(1 << a))
masks = [0] * (1 << a)
for u in range(1, 1 << a):
    masks[u] = sum(1 << j for j,s in enumerate(S)
                   if (u & s).bit_count() % 2 == 0)
hist = Counter()
for u in range(1, 1 << a):
    for v in range(u+1, 1 << a):
        if v < (u ^ v):
            hist[(masks[u] & masks[v]).bit_count()] += 1
assert hist == {2:28,6:280,7:512,10:273,13:2240,14:1120,
                15:3584,17:1792,18:910,22:56}
assert sum(hist.values()) == ((1 << a)-1)*((1 << a)-2)//6
bound = sum((Fraction(n, isqrt(comb(L,z))) for z,n in hist.items()), Fraction())
assert bound < Fraction(778,1000)
print("PASS: cap, complete, 10795 directions, exact rational sum < 778/1000")
