#!/usr/bin/env python3
"""Independent exact Manin-symbol reconstruction of T_2 at level 165.

Uses SymPy's rational DomainMatrix RREF, rather than the author's sparse
elimination. The basis is P^1(Z/165) via CRT; the three standard Manin
relations and three determinant-2 double-coset representatives are built
directly. The quotient plus-space characteristic polynomial is compared with
P_165(X)(X-3)^7.
"""
from fractions import Fraction
from math import gcd

import sympy as sp
from sympy.polys.domains import QQ
from sympy.polys.matrices import DomainMatrix

LEVEL = 165
PRIMES = (3, 5, 11)


def key(c, d):
    coordinates = []
    for p in PRIMES:
        cp, dp = c % p, d % p
        coordinates.append((cp * pow(dp, -1, p)) % p if dp else p)
    return tuple(coordinates)


def add(vector, index, value):
    vector[index] = vector.get(index, 0) + value
    if not vector[index]:
        del vector[index]


representatives = []
index = {}
for c in range(LEVEL):
    for d in range(LEVEL):
        if gcd(gcd(c, d), LEVEL) == 1:
            k = key(c, d)
            if k not in index:
                index[k] = len(representatives)
                representatives.append((c, d))
assert len(representatives) == 288


def lift(c, d):
    c, d = int(c), int(d)
    if c == 0:
        return 1, 0, 0, 1
    while gcd(c, d) != 1:
        d += LEVEL

    # Extended Euclid: x*c + y*d = 1.
    old_r, r = c, d
    old_s, s = 1, 0
    old_t, t = 0, 1
    while r:
        q = old_r // r
        old_r, r = r, old_r - q * r
        old_s, s = s, old_s - q * s
        old_t, t = t, old_t - q * t
    assert old_r == 1
    x, y = old_s, old_t
    a, b = y, -x
    assert a * d - b * c == 1
    return a, b, c, d


def path(a, c):
    if c == 0:  # endpoint infinity
        return {}
    z = Fraction(a, c)
    p, q = z.numerator, z.denominator
    previous2, previous = (0, 1), (1, 0)
    vector = {}
    while q:
        quotient, p, q = p // q, q, p % q
        current = (
            quotient * previous[0] + previous2[0],
            quotient * previous[1] + previous2[1],
        )
        determinant = current[0] * previous[1] - previous[0] * current[1]
        symbol = index[key(determinant * current[1], previous[1])]
        add(vector, symbol, 1)
        previous2, previous = previous, current
    assert Fraction(previous[0], previous[1]) == z
    return vector


# Build all three Manin relations on the 288 CRT symbols.
relations = []
for c, d in representatives:
    row = {}
    add(row, index[key(c, d)], 1)
    add(row, index[key(-d, c)], 1)
    relations.append(row)

    row = {}
    add(row, index[key(c, d)], 1)
    add(row, index[key(d, -c - d)], 1)
    add(row, index[key(-c - d, c)], 1)
    relations.append(row)

    row = {}
    add(row, index[key(c, d)], 1)
    add(row, index[key(-c, d)], -1)
    relations.append(row)

relation_matrix = sp.zeros(len(relations), len(representatives))
for i, row in enumerate(relations):
    for j, coefficient in row.items():
        relation_matrix[i, j] = coefficient

rref, pivots = DomainMatrix.from_Matrix(relation_matrix).convert_to(QQ).rref()
rref = rref.to_Matrix()
rank = len(pivots)
pivot_set = set(pivots)
free = [j for j in range(len(representatives)) if j not in pivot_set]
assert rank == 260 and len(free) == 28


def reduce_mod_relations(vector):
    vector = list(vector)
    for row_index, pivot in enumerate(pivots):
        coefficient = vector[pivot]
        if coefficient:
            row = rref.row(row_index)
            for j in range(len(vector)):
                if row[j]:
                    vector[j] -= coefficient * row[j]
    assert all(vector[pivot] == 0 for pivot in pivots)
    return [vector[j] for j in free]


# T_2 double-coset representatives: (2,0;0,1), (1,0;0,2),
# (1,1;0,2). Apply each to both endpoints of every Manin symbol.
hecke_columns = []
for c, d in representatives:
    a, b, c0, d0 = lift(c, d)
    image = {}
    for x, y, z in ((2, 0, 1), (1, 0, 2), (1, 1, 2)):
        left = path(x * a + y * c0, z * c0)
        right = path(x * b + y * d0, z * d0)
        for i, value in left.items():
            add(image, i, value)
        for i, value in right.items():
            add(image, i, -value)
    hecke_columns.append(image)

# Check that a full RREF basis of the relation subspace is T_2-stable.
for relation_index in range(rank):
    relation = rref.row(relation_index)
    image = [sp.Rational(0)] * len(representatives)
    for j, coefficient in enumerate(relation):
        if coefficient:
            for k, value in hecke_columns[j].items():
                image[k] += coefficient * value
    assert all(value == 0 for value in reduce_mod_relations(image)), relation_index

# Induced T_2 matrix on the 28-dimensional relative plus quotient.
hecke = sp.zeros(len(free), len(free))
for column, symbol_index in enumerate(free):
    image = [0] * len(representatives)
    for i, value in hecke_columns[symbol_index].items():
        image[i] = value
    coordinates = reduce_mod_relations(image)
    for row, value in enumerate(coordinates):
        hecke[row, column] = value

assert hecke.shape == (28, 28)
x = sp.symbols("x")
actual = sp.Poly(hecke.charpoly(x).as_expr(), x)
expected = sp.Poly(
    (x - 1) ** 4
    * (x + 1) ** 2
    * (x + 2) ** 4
    * (x**2 - 3)
    * (x**2 - 2*x - 1) ** 2
    * (x**2 + 2*x - 1)
    * (x**3 + x**2 - 5*x - 1)
    * (x - 3) ** 7,
    x,
)
assert actual == expected, (actual.as_expr(), expected.as_expr())
print("PASS: P^1(Z/165) has 288 symbols; Manin relation rank 260.")
print("PASS: relative plus quotient dimension 28 = genus 21 + 8 cusps - 1.")
print("PASS: all relation-basis rows are T_2-stable.")
print("PASS: exact SymPy characteristic polynomial is P_165(X)*(X-3)^7.")
