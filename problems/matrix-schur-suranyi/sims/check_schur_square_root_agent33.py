#!/usr/bin/env python3
"""Exact degree-ten cyclic-SOS obstruction for the quintic Schur polynomial.
No external libraries. Canonical words use symbols 0,1,2.
"""
from itertools import product, permutations
from functools import lru_cache

PERMS = list(permutations(range(3)))

@lru_cache(None)
def canonical(w):
    return min(v[i:]+v[:i] for p in PERMS
               for v in (tuple(p[j] for j in w), tuple(p[j] for j in w[::-1]))
               for i in range(len(v)))

W1 = [w for w in product(range(3), repeat=5)
      if [w.count(i)%2 for i in range(3)] == [1,0,0]]
W2 = [w for w in product(range(3), repeat=5)
      if all(w.count(i)%2 for i in range(3))]
words = sorted({canonical(u[::-1]+v) for W in (W1,W2) for u in W for v in W})
assert len(words) == 169
VALUES = [9215, 11949, 2418, 4035, 3314, 14444, 4159, 11510, 791, -2943, 7514, 3081, 6925, -1077, 15417, 2817, 2760, 3189, -1209, 7300, 1179, 6948, -4047, 6806, -2327, 1536, 621, 1136, 982, 8088, 1406, 13074, 6623, -455, 7262, -574, -945, 5585, 89, 2983, -804, 1325, 3729, -3949, 5921, 1906, -3228, 8111, -4394, 956, 23, 316, 295, 5620, -4015, 6735, -5032, 874, 2673, -2375, 2340, -2579, -2810, 2119, -384, 72, -830, 170, -1664, -2269, -2755, -1583, 2585, -3474, -1662, -1063, 15363, 2742, -2382, 4350, -594, -2317, 2918, -1389, 2692, -1646, -3763, -3107, -2983, -3347, -3133, 869, 666, -1726, -3028, -2844, -2923, -3595, -2919, -2102, 6787, -5160, 520, -3269, 2244, 695, -2493, -3502, -996, -1406, -4940, -4257, 353, 739, -3864, 1723, -2923, -3565, 1038, 2228, -3292, 1977, -3784, -3419, -4276, -3915, -3287, -4394, -3914, -4049, -3129, 2044, 3053, -1880, 1270, -4136, -3459, -5265, -3928, -3857, -3455, -3917, -4015, -1472, -2098, -3806, 2125, -4088, 3304, -1997, 6170, -1343, -3867, -2444, -3825, -2207, -4009, -4918, -4015, -2281, -4527, -2279, 1018, -3881, -4287, -4485, -4556, -5323, -5165]
ell = dict(zip(words, VALUES))

def moment(u,v):
    return ell[canonical(u[::-1]+v)]

p0,py,pz = (0,)*5, (0,)+(1,)*4, (0,)+(2,)*4
B1 = []
for w in W1:
    if w in (p0,py,pz): continue
    b,c = int(1 in w), int(2 in w)
    q = {w:1,p0:b+c-1,py:-b,pz:-c}
    assert sum(q.values()) == 0
    assert sum(v for u,v in q.items() if 1 not in u) == 0
    assert sum(v for u,v in q.items() if 2 not in u) == 0
    B1.append(q)
B2 = [{w:1,W2[0]:-1} for w in W2[1:]]
assert (len(W1),len(W2),len(B1),len(B2)) == (61,60,58,59)

def exact_positive(B):
    M = [[sum(a*b*moment(u,v) for u,a in p.items() for v,b in q.items())
          for q in B] for p in B]
    assert M == [list(row) for row in zip(*M)]
    previous=1
    for k in range(len(M)):
        pivot=M[k][k]
        assert pivot>0, (k,pivot)
        for i in range(k+1,len(M)):
            for j in range(k+1,len(M)):
                x=pivot*M[i][j]-M[i][k]*M[k][j]
                assert x%previous==0
                M[i][j]=x//previous
        previous=pivot
    return previous

for B in (B1,B2):
    determinant=exact_positive(B)
    print(f"positive definite restricted Gram: {len(B)} x {len(B)}, determinant has {len(str(determinant))} decimal digits")

def doubled(w):
    return tuple(i for j in w for i in (j,j))

value=3*(ell[canonical(doubled((0,)*5))]-2*ell[canonical(doubled((0,)*4+(1,)))]+ell[canonical(doubled((0,)*3+(1,2)))])
assert value == -717
print("ell(F3(X^2,Y^2,Z^2)) =",value)
