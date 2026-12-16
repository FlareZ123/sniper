#!/usr/bin/env python3
"""Exact second Euler-jet witness for the narrow MAK correction lattice.

Requires numpy and sympy. All mathematical sums and checks use exact integers.
The deterministic search finds a point passing the q=-1 value and first-jet
tests on S4,...,S8 but failing the second jet on S6. It then verifies the
second jet by both direct enumeration and 90 rank-pair orbits.
"""
from itertools import permutations
from random import Random
import numpy as np
import sympy as sp

PIV = [0, 6, 1, 7, 8, 10, 2, 3, 25, 4, 19, 5, 18, 26, 24, 12,
       36, 9, 28, 13, 14, 22, 15, 43, 17, 42, 37, 40, 27, 39,
       21, 20, 31, 30]
TYPE = {p: i for i, p in enumerate(permutations((0, 1, 2)))}

def typ(a, b, c):
    return TYPE[(int(a > b) + int(a > c),
                 int(b > a) + int(b > c),
                 int(c > a) + int(c > b))]

def raw_features(w):
    n = len(w)
    a, b = w[:2]
    c, d = w[-2:]
    f = [0] * 50
    f[typ(*w[:3])] += 1
    f[6 + typ(*w[-3:])] += 1
    for i in range(1, n - 3):
        f[12 + typ(*w[i:i+3])] += 1
    for x in w[1:-1]:
        f[18 + typ(a, x, d)] += 1
    for x in w[2:]:
        f[24 + typ(a, b, x)] += 1
    for u, v in zip(w[1:], w[2:]):
        f[30 + typ(a, u, v)] += 1
    for x in w[:-2]:
        f[36 + typ(x, c, d)] += 1
    for u, v in zip(w[:-2], w[1:-1]):
        f[42 + typ(u, v, d)] += 1
    f[48 + int(a > d)] += 1
    return f

def mak(w):
    return sum(v + 1 + sum(v < x < u for x in w[i+2:])
               for i, (u, v) in enumerate(zip(w, w[1:])) if u > v)

def pivot_sums(n):
    out = [0] * 34
    for w in permutations(range(n)):
        f = raw_features(w)
        for i, p in enumerate(PIV):
            out[i] += f[p]
    return out

A4, A5 = pivot_sums(4), pivot_sums(5)
det = A4[0] * A5[8] - A4[8] * A5[0]
assert det != 0
free = [i for i in range(34) if i not in (0, 8)]
u, v = [], []
for i in free:
    aa = -A4[i] * A5[8] + A4[8] * A5[i]
    bb = -A4[0] * A5[i] + A4[i] * A5[0]
    assert aa % det == 0 and bb % det == 0
    u.append(aa // det)
    v.append(bb // det)

def row(w):
    f = raw_features(w)
    return [f[PIV[i]] + f[PIV[0]] * u[j] + f[PIV[8]] * v[j]
            for j, i in enumerate(free)]

DATA = {}
BITSETS = {}
for n in range(4, 9):
    rows, scores = [], []
    base = 0
    cols = [0] * 32
    for idx, w in enumerate(permutations(range(n))):
        m = mak(w)
        a = row(w)
        rows.append(a)
        scores.append(m)
        if m & 1:
            base |= 1 << idx
        for j, value in enumerate(a):
            if value & 1:
                cols[j] |= 1 << idx
    DATA[n] = (np.asarray(rows, dtype=np.int64),
               np.asarray(scores, dtype=np.int64))
    BITSETS[n] = (base, cols)

def root_value_zero(r, n):
    base, cols = BITSETS[n]
    odd = base
    for j in range(32):
        if (r >> j) & 1:
            odd ^= cols[j]
    return 2 * odd.bit_count() == len(DATA[n][1])

def first_equation(r, n):
    rows, scores = DATA[n]
    bits = np.array([(r >> j) & 1 for j in range(32)], dtype=np.int64)
    parity = ((rows & 1) @ bits) & 1
    signs = 1 - 2 * (parity ^ (scores & 1))
    coeff = signs @ rows
    constant = int(signs @ scores)
    numerator = constant + int(coeff @ bits)
    if numerator % 2:
        return None
    return [int(t) for t in coeff], -numerator // 2

def integer_lift_solution(equations, seed=77, trials=50000):
    coeffs = [e[0] for e in equations]
    rhs = [e[1] for e in equations]
    m = len(coeffs)
    rng = Random(seed)
    for _ in range(trials):
        columns = sorted(rng.sample(range(32), m))
        mat = sp.Matrix([[coeffs[i][j] for j in columns]
                         for i in range(m)])
        if mat.det() == 0:
            continue
        sol = mat.inv() * sp.Matrix(rhs)
        if not all(sp.denom(t) == 1 for t in sol):
            continue
        z = [0] * 32
        for j, value in zip(columns, sol):
            z[j] = int(value)
        return z
    return None

def signed_moment(x, n, order):
    rows, scores = DATA[n]
    vals = scores + rows @ np.asarray(x, dtype=np.int64)
    signs = 1 - 2 * (vals & 1)
    return int(signs @ (vals ** order))

def score(w, x):
    return mak(w) + sum(a * b for a, b in zip(row(w), x))

def jet_mul(a, b):
    v, d1, d2 = a
    w, e1, e2 = b
    return (v * w,
            d1 * w + v * e1,
            d2 * w + 2 * d1 * e1 + v * e2)

def parity_sign(m):
    return -1 if m % 2 else 1

def monomial_jet(m):
    s = parity_sign(m)
    return (s, m * s, m * m * s)

def pair_jet(delta):
    s = parity_sign(delta)
    return (1 + s, delta * s, delta * delta * s)

def second_jet_by_orbits(x):
    total = 0
    words = sorted(set(permutations((0, 0, 1, 1, 2, 2))))
    assert len(words) == 90
    for labels in words:
        next_value = [0, 0, 0]
        w = []
        for block in labels:
            w.append(2 * block + next_value[block])
            next_value[block] += 1
        w = tuple(w)
        positions = [[i for i, b in enumerate(labels) if b == k]
                     for k in range(3)]
        f0 = score(w, x)
        deltas = []
        for pos in positions:
            sw = list(w)
            sw[pos[0]], sw[pos[1]] = sw[pos[1]], sw[pos[0]]
            deltas.append(score(tuple(sw), x) - f0)
        # Verify the independent-orientation factorization on all 8 words.
        for mask in range(8):
            sw = list(w)
            predicted = f0
            for k, pos in enumerate(positions):
                if (mask >> k) & 1:
                    sw[pos[0]], sw[pos[1]] = sw[pos[1]], sw[pos[0]]
                    predicted += deltas[k]
            assert score(tuple(sw), x) == predicted
        jet = monomial_jet(f0)
        for delta in deltas:
            jet = jet_mul(jet, pair_jet(delta))
        total += jet[2]
    return total

def find_witness():
    rng = Random(20261214)
    candidates = []
    for _ in range(3_000_000):
        r = rng.getrandbits(32)
        if all(root_value_zero(r, n) for n in range(4, 9)):
            candidates.append(r)
            if len(candidates) == 30:
                break
    for r in candidates:
        equations = [first_equation(r, n) for n in range(4, 9)]
        if any(e is None for e in equations):
            continue
        z = integer_lift_solution(equations)
        if z is None:
            continue
        x = [((r >> j) & 1) + 2 * z[j] for j in range(32)]
        if any(signed_moment(x, n, 0) != 0 or
               signed_moment(x, n, 1) != 0 for n in range(4, 9)):
            continue
        d2 = signed_moment(x, 6, 2)
        if d2 != 0:
            assert second_jet_by_orbits(x) == d2
            return r, x, d2
    raise RuntimeError("No witness found within the deterministic search budget")

if __name__ == "__main__":
    r, x, d2 = find_witness()
    print("parity vector:", hex(r))
    print("32D coefficient vector:", x)
    print("S4..S8 (P(-1), D P(-1)):",
          [(n, signed_moment(x, n, 0), signed_moment(x, n, 1))
           for n in range(4, 9)])
    print("S6 second Euler jet:", d2)
    print("S6 second Euler jet by 90 orbits:", second_jet_by_orbits(x))
