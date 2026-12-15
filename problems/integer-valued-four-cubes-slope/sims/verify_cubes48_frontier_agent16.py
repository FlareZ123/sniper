#!/usr/bin/env python3
"""Exact F_3 leading-residue frontier for the degree-48 four-cubes case.

This is a finite necessary-condition census, not a proof of the original
integer-valued-polynomial problem.  It starts after the degree-47 lattice
reduction, where degree 48 permits quadratic B_i and C_i.
"""
from itertools import combinations_with_replacement, product

P = 3
ZERO = ()
ONE = (1,)

def trim(a):
    a = [x % P for x in a]
    while a and a[-1] == 0:
        a.pop()
    return tuple(a)

def add(*ps):
    n = max((len(p) for p in ps), default=0)
    return trim([sum(p[i] if i < len(p) else 0 for p in ps) for i in range(n)])

def neg(p):
    return trim([-x for x in p])

def sub(a, b):
    return add(a, neg(b))

def mul(a, b):
    if not a or not b:
        return ZERO
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return trim(out)

def shift(p, k=1):
    return trim([0]*k + list(p))

def pad(p, n):
    return list(p) + [0]*(n-len(p))

def markov(A):
    X = add(A[0], A[1], ONE)
    Y = add(A[0], A[2], ONE)
    Z = add(A[1], A[2], ONE)
    return add(mul(X, X), mul(Y, Y), mul(Z, Z), neg(mul(mul(X, Y), Z)))

def rank_mod3(rows):
    """Rank of a row-major matrix over F_3."""
    a = [row[:] for row in rows]
    if not a:
        return 0
    m, n = len(a), len(a[0])
    r = 0
    for c in range(n):
        p = next((i for i in range(r, m) if a[i][c] % 3), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        inv = 1 if a[r][c] % 3 == 1 else 2
        a[r] = [(inv*x) % 3 for x in a[r]]
        for i in range(m):
            if i != r and a[i][c] % 3:
                q = a[i][c] % 3
                a[i] = [(x-q*y) % 3 for x, y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r

def in_span(A, target, extra_row=None, extra_rhs=0):
    """Whether target is sum_i A_i^2 C_i with deg(C_i)<=2."""
    sq = [mul(a, a) for a in A]
    cols = [shift(sq[i], j) for i in range(4) for j in range(3)]
    nrows = max(7, len(target), *(len(c) for c in cols))
    # The augmented system has columns for the twelve C-coefficients and
    # one final target column; consistency iff rank is unchanged.
    rows = []
    for k in range(nrows):
        rows.append([c[k] if k < len(c) else 0 for c in cols] +
                    [target[k] if k < len(target) else 0])
    if extra_row is not None:
        rows.append(list(extra_row) + [extra_rhs])
    return rank_mod3(rows) == rank_mod3([row[:-1] for row in rows])

def cube_coeff(p, degree):
    return sum(p[i]*p[j]*p[k] for i in range(len(p)) for j in range(len(p)) for k in range(len(p)) if i+j+k == degree)

def mul_integer(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out

def add_integer(*ps):
    n = max((len(p) for p in ps), default=0)
    return [sum(p[i] if i < len(p) else 0 for p in ps) for i in range(n)]

def cube_integer(p):
    return mul_integer(mul_integer(p, p), p)

def span_rank(A):
    sq = [mul(a, a) for a in A]
    cols = [shift(sq[i], j) for i in range(4) for j in range(3)]
    rows = [[c[k] if k < len(c) else 0 for c in cols] for k in range(7)]
    return rank_mod3(rows)

# Every A_i has constant 1 and degree at most two.
A_pool = [(1, a, b) for a in range(3) for b in range(3)]
A_candidates = []
for A in combinations_with_replacement(A_pool, 4):
    if add(*A) != ONE:
        continue
    M = markov(A)
    if len(M) == 6 and M[:5] == (0, 0, 0, 0, 0) and M[5] != 0:
        A_candidates.append((A, M))

assert len(A_candidates) == 2, A_candidates
assert A_candidates[0][0] == ((1,0,2),(1,1,0),(1,1,0),(1,1,1))
assert A_candidates[1][0] == ((1,0,2),(1,2,0),(1,2,0),(1,2,1))

B_pool = [(a,b,c) for a in range(3) for b in range(3) for c in range(3)]
all_survivors = []
for A, M in A_candidates:
    # The degree-five Markov defect forces sum B_i = -M_5*w.
    target_sum_B = trim((0, (-M[5]) % 3, 0))
    sq = [mul(a, a) for a in A]
    survivors = []
    count_sum = 0
    for B1, B2, B3 in product(B_pool, repeat=3):
        B4 = sub(sub(sub(target_sum_B, B1), B2), B3)
        if len(B4) > 3:
            continue
        Bs = (B1, B2, B3, tuple(pad(B4, 3)))
        if add(*Bs) != target_sum_B:
            continue
        count_sum += 1
        # The t^2 coefficient, divided by pi^4 and reduced mod pi,
        # gives sum A_i^2 B_i = 0.
        if add(*(mul(sq[i], Bs[i]) for i in range(4))):
            continue
        # The t coefficient, divided by pi^5 and reduced mod pi,
        # gives sum A_i^2 C_i + w sum A_i B_i^2 = 1.
        sum_A_B2 = add(*(mul(A[i], mul(Bs[i], Bs[i])) for i in range(4)))
        rhs = sub(ONE, shift(sum_A_B2))
        # The constant-class identity modulo 27 has one possible degree-7
        # obstruction after dividing its mod-9 residual by 9.  Its C-linear
        # coefficient is 1+2*a_(i,2)*b_(i,2), and its right side is
        # -(1/3)[w^5]sum B_i^3.  Degree 8 vanishes because the top B
        # coefficients occur as 1,2 and an opposite pair.
        b5 = sum(cube_coeff(Bi, 5) for Bi in Bs)
        b6 = sum(cube_coeff(Bi, 6) for Bi in Bs)
        assert b5 % 3 == 0
        assert b6 % 9 == 0
        # Check the complete constant-class identity modulo 9, not only its
        # highest-degree coefficients.
        sum_a_cubes = add_integer(*(cube_integer(Ai) for Ai in A))
        sum_b_cubes = add_integer(*(cube_integer(Bi) for Bi in Bs))
        shifted_b = [0, 0] + [3*x for x in sum_b_cubes]
        constant_residual = add_integer(sum_a_cubes, shifted_b, [-4])
        assert all(x % 9 == 0 for x in constant_residual)
        high_rhs = (-b5 // 3) % 3
        high_row = [0] * 12
        for i in range(4):
            high_row[3*i+2] = (1 + 2*A[i][2]*Bs[i][2]) % 3
        if in_span(A, rhs, high_row, high_rhs):
            survivors.append(Bs)
    assert count_sum == 19683, count_sum
    # The 12 columns w^j A_i^2 span all polynomials of degree <=6.
    assert span_rank(A) == 7
    assert len(survivors) == 27, (A, survivors)
    # Exact shape: B1 and B4 are fixed, B2=(a,b,c), B3=(-a,-b,-c).
    fixed_b1 = (1,1,1) if M[5] == 1 else (1,2,1)
    fixed_b4 = (2,1,2) if M[5] == 1 else (2,2,2)
    assert all(Bs[0] == fixed_b1 and Bs[3] == fixed_b4 and Bs[2] == neg(Bs[1]) for Bs in survivors)
    assert {Bs[1] for Bs in survivors} == set(B_pool)
    all_survivors.append(survivors)

print("A-configurations:", len(A_candidates))
for j, ((A, M), Bs) in enumerate(zip(A_candidates, all_survivors), 1):
    print(f"A{j}: Markov defect coefficient [w^5]={M[5]}, B-residue lifts={len(Bs)}")
print("total surviving (A,B) residues after both first-order equations:",
      sum(map(len, all_survivors)))
print("PASS: exact degree-48 frontier; all 54 pairs survive first-order and constant-class mod-27 tests")
