#!/usr/bin/env python3
"""Check the candidate A5 -> Lie_5 quotient a |-> a * omega_5.

Requires sympy. The script uses exact integer group-algebra arithmetic and
modular Gaussian elimination; it is a finite certificate, not a proof of the
global B_{n,5} statement.
"""
from itertools import permutations
import sympy as sp

N = 5
perms = list(permutations(range(N)))
idx = {p: i for i, p in enumerate(perms)}
identity = tuple(range(N))
size = len(perms)

def compose(p, q):
    return tuple(p[q[i]] for i in range(N))

def cycle(k):
    p = list(identity)
    for i in range(k):
        p[i] = (i + 1) % k
    return tuple(p)

def group_product(a, b):
    out = [0] * size
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    out[idx[compose(perms[i], perms[j])]] += x * y
    return out

def right_multiply(v, g):
    out = [0] * size
    for i, x in enumerate(v):
        if x:
            out[idx[compose(perms[i], g)]] += x
    return out

def rank_and_pivots_mod(matrix, p):
    pivots = {}
    pivot_rows = {}
    for row_id, source in enumerate(matrix):
        row = [x % p for x in source]
        k = 0
        while k < len(row) and row[k] == 0:
            k += 1
        while k < len(row):
            if k not in pivots:
                inv = pow(row[k], -1, p)
                row = [x * inv % p for x in row]
                pivots[k] = row
                pivot_rows[k] = row_id
                break
            c = row[k]
            base = pivots[k]
            row = [(x - c * y) % p for x, y in zip(row, base)]
            while k < len(row) and row[k] == 0:
                k += 1
    cols = sorted(pivots)
    return len(cols), cols, [pivot_rows[c] for c in cols]

# Dynkin--Specht--Wever element omega_5 = product_{i=2}^5 (1 - (1...i)).
omega = [0] * size
omega[idx[identity]] = 1
for k in range(2, 6):
    c = cycle(k)
    product = right_multiply(omega, c)
    omega = [omega[i] - product[i] for i in range(size)]
assert group_product(omega, omega) == [5 * x for x in omega]

# The 26 monomials selected as Basis A for A_5.
basis_A = [0,1,2,3,4,5,6,7,8,9,10,11,15,16,20,21,22,23,24,25,26,27,60,61,62,65]
basis_B = [0,1,2,3,4,5,6,7,8,10,11,12,13,15,16,17,20,21,22,23,24,25,26,27,28,31]
jm_transpositions = {
    i: [tuple(j if x == i else i if x == j else x for x in range(N))
        for j in range(i)]
    for i in range(1, N)
}

def multiply_jm(v, i):
    out = [0] * size
    for g, coeff in enumerate(v):
        if coeff:
            for t in jm_transpositions[i]:
                out[idx[compose(perms[g], t)]] += coeff
    return out

monomials = []
for e2 in range(2):
    for e3 in range(3):
        for e4 in range(4):
            for e5 in range(5):
                v = [0] * size
                v[idx[identity]] = 1
                for i, exponent in ((1,e2),(2,e3),(3,e4),(4,e5)):
                    for _ in range(exponent):
                        v = multiply_jm(v, i)
                monomials.append(v)

def image_matrix(basis):
    images = []
    for monomial_index in basis:
        v = monomials[monomial_index]
        image = [0] * size
        for g, coeff in enumerate(v):
            if coeff:
                for h, omega_coeff in enumerate(omega):
                    if omega_coeff:
                        image[idx[compose(perms[g], perms[h])]] += coeff * omega_coeff
        images.append(image)
    return [[images[j][i] for j in range(26)] for i in range(size)]

matrices = {p: image_matrix(basis_B if p == 3 else basis_A)
            for p in (2, 3, 5, 7, 11, 101)}
for p, matrix in matrices.items():
    rank, cols, rows = rank_and_pivots_mod(matrix, p)
    print(f"char {p}: rank {rank}")

# The even and odd permutation sums should both lie in the kernel.
even = [0] * size
odd = [0] * size
for i, p in enumerate(perms):
    inversions = sum(p[a] > p[b] for a in range(N) for b in range(a + 1, N))
    (odd if inversions % 2 else even)[i] = 1
for name, v in (("even", even), ("odd", odd)):
    image = [0] * size
    for g, coeff in enumerate(v):
        if coeff:
            for h, omega_coeff in enumerate(omega):
                if omega_coeff:
                    image[idx[compose(perms[g], perms[h])]] += coeff * omega_coeff
    assert all(x == 0 for x in image), f"{name} sum is not in the kernel"
print("even/odd kernel checks: PASS")

# A characteristic-7 pivot minor gives a reproducible exact determinant.
matrix7 = matrices[7]
rank, cols, rows = rank_and_pivots_mod(matrix7, 7)
minor = sp.Matrix([[matrix7[i][j] for j in cols] for i in rows])
det = int(minor.det(method="domain-ge"))
print("char-7 pivot minor determinant:", det)
print("factorization:", sp.factorint(abs(det)))
