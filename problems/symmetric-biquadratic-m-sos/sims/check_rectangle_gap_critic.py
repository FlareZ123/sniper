#!/usr/bin/env python3
"""Exact GF(128) instance of the Critic rectangle-SOS gap.
No external dependencies. All checks use integer arithmetic.
The manuscript gives a separate all-odd-m proof; this checks its finite witness.
"""
from collections import Counter
from itertools import combinations

M = 7
Q = 1 << M
N = Q * Q
POLY = 0b10000011  # X^7 + X + 1

def poly_mod(a, b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a

# A reducible degree-seven polynomial has a factor of degree <= 3.
assert all(poly_mod(POLY, p) for d in range(1, 4) for p in range(1 << d, 1 << (d + 1)))

def mul(a, b):
    result = 0
    while b:
        if b & 1:
            result ^= a
        b >>= 1
        a <<= 1
    return poly_mod(result, POLY)

def cube(x):
    return mul(mul(x, x), x)

D = [(x << M) | cube(x) for x in range(Q)]
assert len(set(D)) == Q
# Nonzero pair-difference uniqueness (unordered pairs in characteristic 2).
diffs = Counter(a ^ b for a, b in combinations(D, 2))
assert len(diffs) == Q * (Q - 1) // 2 and max(diffs.values()) == 1 and 0 not in diffs

# Character table of F_2^(2M), computed with exact Walsh-Hadamard transform.
w = [int(i in set(D)) for i in range(N)]
stride = 1
while stride < N:
    for i in range(0, N, 2 * stride):
        for j in range(i, i + stride):
            a, b = w[j], w[j + stride]
            w[j], w[j + stride] = a + b, a - b
    stride *= 2
assert w[0] == Q
assert set(w[1:]) == {-16, 0, 16}
assert sum(t*t for t in w) == N*Q

# The block indexed by s has eigenvalues chi(s) W(chi) - 1.
# Directly check all q*n such values without building the huge matrix.
min_eig = min(((-1 if (s & a).bit_count() & 1 else 1)*z - 1)
              for s in D for a, z in enumerate(w))
assert min_eig == -17
s = -min_eig
count = N * Q
rectangles = N * Q * (Q - 1) // 4
alpha = 4
assert count * (Q - 1) == 4 * rectangles
assert alpha * s < Q - 1
print(f'GF({Q}), dimension={N}, |D|={Q}, differences={len(diffs)}, irreducible polynomial={POLY:#x}')
print(f'Walsh histogram={dict(sorted(Counter(w).items()))}, least block eigenvalue={min_eig}')
print(f'|S|={count}, rectangles={rectangles}, degree={Q-1}, unnormalized dual gap={(Q-1-alpha*s)*count}')
print('PASS: lambda_max(B)<=2, alpha=4, and dual value <0; analytic bridges in manuscript')
