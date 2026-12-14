#!/usr/bin/env python3
"""Exact collision certificate for four distinct inputs and weights 0,1,2,3.

Python 3 standard library only. p=0 denotes characteristic zero. All
computations use integer arithmetic; no cutoff on field size or extensions.
"""
from collections import Counter
from functools import reduce
from itertools import combinations, permutations, product
from math import gcd


def canonical(v, p=0):
    """Projective normalization over Q or F_p, returning None for zero."""
    if p:
        v = tuple(x % p for x in v)
        if not any(v):
            return None
        inv = pow(next(x for x in v if x), -1, p)
        return tuple(x * inv % p for x in v)
    if not any(v):
        return None
    g = reduce(gcd, v)
    if next(x for x in v if x) < 0:
        g = -g
    return tuple(x // g for x in v)


def dot(x, y, p=0):
    z = sum(a*b for a, b in zip(x, y))
    return z % p if p else z


def cross(x, y, p=0):
    z = (x[1]*y[2]-x[2]*y[1], x[2]*y[0]-x[0]*y[2], x[0]*y[1]-x[1]*y[0])
    return tuple(t % p for t in z) if p else z


def prime_factors(n):
    d = 2
    while d*d <= n:
        if n % d == 0:
            yield d
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        yield n


def orbit(v, p=0):
    return min(canonical(tuple(a*b for a,b in zip(s,q)),p)
               for q in permutations(v) for s in product((-1,1), repeat=3))


V = sorted({tuple(a*b for a,b in zip(w,s))
            for w in permutations((0,1,2)) for s in product((-1,1),repeat=3)})
RAW = [tuple(a-b for a,b in zip(v,w)) for v,w in combinations(V,2)]
N = sorted({canonical(v) for v in RAW})
BAD = sorted({canonical(v) for v in permutations((1,1,0))}
             | {canonical(v) for v in permutations((1,-1,0))})
assert len(V) == 24 and len(N) == 85 and len(BAD) == 6
assert set(BAD) <= set(N)
assert max(reduce(gcd,v) for v in RAW) <= 4
assert all(canonical(tuple(int(i==j) for i in range(3))) in N for j in range(3))

# Verify the coefficient transform directly, independently of any field.
H = ((1,1,-1,-1),(1,-1,1,-1),(1,-1,-1,1))
coeff = {tuple(sum((2*w-3)*h for w,h in zip(q,row))//4 for row in H)
         for q in permutations(range(4))}
assert coeff == set(V)
assert all(sum((2*w-3)*h for w,h in zip(q,row))%4 == 0
           for q in permutations(range(4)) for row in H)

# Nonzero triple determinants govern preservation of the projective
# hyperplane arrangement (including the six forbidden hyperplanes).
D = {abs(dot(cross(a,b),c)) for a,b,c in combinations(N,3)} - {0}
EXCEPTIONAL = sorted({p for d in D for p in prime_factors(d) if p >= 5})
assert max(D) == 76
assert EXCEPTIONAL == [5,7,11,13,17,19,23,29,31,37]


def report(p):
    n = sorted({canonical(v,p) for v in N})
    bad = {canonical(v,p) for v in BAD}
    assert None not in n and None not in bad and bad <= set(n)
    directions = {z for a,b in combinations(n,2)
                  if (z:=canonical(cross(a,b,p),p)) is not None
                  and all(dot(z,c,p) for c in bad)}
    # If exactly one independent collision normal h exists, two forms
    # coincide iff their cross products with h (NOT projective classes) agree.
    rank1 = [len({cross(v,h,p) for v in V}) for h in n if h not in bad]
    values = [(len({dot(v,z,p) for v in V}),z) for z in directions]
    low = min(x[0] for x in values)
    assert min(rank1) > low
    orbits = sorted({orbit(z,p) for count,z in values if count==low})
    hist = Counter(count for count,z in values)
    print(f"p={p:2d} normals={len(n):2d} directions={len(directions):3d} "
          f"rank1_min={min(rank1):2d} minimum={low:2d} orbits={orbits}")
    print('  rank2 histogram:', sorted(hist.items()))
    return len(directions), min(rank1), low, orbits


expected = {
    0:(912,16,11,[(0,1,-2)]),
    5:(6,12,5,[(0,1,2)]),
    7:(20,16,7,[(0,1,2),(1,2,3)]),
    11:(72,16,9,[(1,2,3)]),
    13:(110,16,10,[(0,1,3)]),
    17:(210,16,11,[(0,1,2)]),
    19:(272,16,11,[(0,1,2)]),
    23:(408,16,11,[(0,1,2)]),
    29:(624,16,11,[(0,1,2)]),
    31:(696,16,11,[(0,1,2)]),
    37:(864,16,11,[(0,1,2)]),
}
if __name__ == '__main__':
    print('V',len(V),'N',len(N),'BAD',len(BAD), 'max determinant',max(D))
    print('Exceptional prime characteristics:',EXCEPTIONAL)
    for p in [0,*EXCEPTIONAL]:
        assert report(p) == expected[p]
    for p,A in [(11,(0,1,2,5)),(13,(0,1,3,4))]:
        image = sorted({sum(i*a for i,a in enumerate(q))%p for q in permutations(A)})
        print('witness',p,A,image)
        assert len(image) == expected[p][2]
    print('All exact certificate assertions passed.')
