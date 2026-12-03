"""Exact replay of the modulus-eight collision; Python 3 standard library."""
from collections import Counter
from itertools import product, permutations

a = (3, 2, 2, 3, 1)
ap = (3, 6, 2, 3, 1)
b = (0, 2, 1, 2, 2)
c = (4, 0, 0, 0, 2)
params = list(product(range(8), range(8), range(4)))

def word(g, t):
    return tuple(sum(u*v for u,v in zip(row,t)) % 8 for row in zip(g,b,c))

def flip(x, mask):
    return tuple((-v if mask >> i & 1 else v) % 8 for i,v in enumerate(x))

def histogram(H):
    return Counter(tuple(min(v,8-v) for v in x) for x in H)

H = {word(a,t) for t in params}
K = {word(ap,t) for t in params}
assert len(H) == len(K) == 256
assert histogram(H) == histogram(K)
seen = set()
for i,j,k in params:
    t = (i,j,k)
    if i % 2 == 0:
        u, mask = t, 0
    elif j % 2 == 0:
        u, mask = t, 2
    else:
        u, mask = ((4-i)%8,(j+4)%8,(k-i)%4), 9
    assert word(ap,u) == flip(word(a,t),mask)
    seen.add(u)
assert len(seen) == 256
assert all({flip(x,s) for x in H} != K for s in range(32))
# The distinction is labeled signs, not signed permutations.
assert {flip((x[3],x[1],x[2],x[0],x[4]),2) for x in H} == K
print("PASS: 256+256 words; 256 bijection checks; 32 signs; signed permutation caveat")
