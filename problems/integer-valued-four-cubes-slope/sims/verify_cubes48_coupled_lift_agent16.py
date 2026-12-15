#!/usr/bin/env python3
"""Exhaustive coupled first-digit lifting for the degree-48 residue frontier.

For every surviving (A,B) pair and every compatible C residue, check
solvability of the t^0 equation modulo 27 together with the t and t^2
coefficient equations modulo 9. This is not a full lift modulo 27.
"""
from contextlib import redirect_stdout
from io import StringIO
from itertools import product

with redirect_stdout(StringIO()):
    from verify_cubes48_frontier_agent16 import (
        A_candidates, all_survivors, add, sub, mul, trim, rank_mod3
    )

def addZ(*ps):
    n = max((len(p) for p in ps), default=0)
    return [sum(p[k] if k < len(p) else 0 for p in ps) for k in range(n)]

def negZ(p):
    return [-x for x in p]

def mulZ(a, b):
    if not a or not b:
        return []
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out

def shiftZ(p, n=1):
    return [0]*n + list(p)

def scaleZ(p, n):
    return [n*x for x in p]

def cubeZ(p):
    return mulZ(mulZ(p, p), p)

def coeff_mod(p, k):
    return p[k] % 3 if k < len(p) else 0

def consistent(rows):
    return rank_mod3(rows) == rank_mod3([row[:-1] for row in rows])

def solve_all_mod3(rows, nvars):
    a = [[x % 3 for x in row] for row in rows]
    m, r, pivots = len(a), 0, []
    for c in range(nvars):
        p = next((i for i in range(r, m) if a[i][c]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        inv = 1 if a[r][c] == 1 else 2
        a[r] = [(inv*x) % 3 for x in a[r]]
        for i in range(m):
            if i != r and a[i][c]:
                q = a[i][c]
                a[i] = [(x-q*y) % 3 for x, y in zip(a[i], a[r])]
        pivots.append(c)
        r += 1
    if any(all(a[i][c] == 0 for c in range(nvars)) and a[i][-1]
           for i in range(r, m)):
        return []
    free = [c for c in range(nvars) if c not in pivots]
    solutions = []
    for values in product(range(3), repeat=len(free)):
        x = [0]*nvars
        for c, value in zip(free, values):
            x[c] = value
        for i, c in enumerate(pivots):
            x[c] = (a[i][-1] - sum(a[i][j]*x[j] for j in free)) % 3
        solutions.append(x)
    return solutions

total_C = 0
total_lifts = 0
summary = []

for (A_tuple, _M), B_family in zip(A_candidates, all_survivors):
    A = [list(p) for p in A_tuple]
    squares = [mul(p, p) for p in A]
    lifts_for_A = 0
    counts = []

    for B_tuple in B_family:
        B = [list(p) for p in B_tuple]
        rhs_C = sub((1,), (0,) + add(*(mul(A[i], mul(B[i], B[i])) for i in range(4))))
        C_columns = [shiftZ(squares[i], j) for i in range(4) for j in range(3)]
        C_rows = [[coeff_mod(col, k) for col in C_columns] + [coeff_mod(rhs_C, k)]
                  for k in range(7)]
        assert consistent(C_rows)

        # The constant-class equation modulo 27 and t^2 modulo 9 impose
        # two top-degree linear conditions on the four leading C coefficients.
        def cube_coeff(p, degree):
            return sum(p[i]*p[j]*p[k] for i in range(len(p))
                       for j in range(len(p)) for k in range(len(p))
                       if i+j+k == degree)

        b5 = sum(cube_coeff(B[i], 5) for i in range(4))
        b6 = sum(cube_coeff(B[i], 6) for i in range(4))
        assert b5 % 3 == 0 and b6 % 9 == 0
        high_rhs = (-b5 // 3) % 3
        constant_high = [0]*12
        t2_high = [0]*12
        for i in range(4):
            constant_high[3*i+2] = (1 + 2*A[i][2]*B[i][2]) % 3
            t2_high[3*i+2] = (B[i][2]**2) % 3
        C_rows += [constant_high + [high_rhs], t2_high + [0]]
        C_solutions = solve_all_mod3(C_rows, 12)
        assert len(C_solutions) == 81, (A, B, len(C_solutions))

        lifts_for_B = 0
        for C_vector in C_solutions:
            C = [C_vector[3*i:3*i+3] for i in range(4)]
            g = addZ(
                *(cubeZ(A[i]) for i in range(4)),
                shiftZ(scaleZ(addZ(*(cubeZ(B[i]) for i in range(4))), 3), 2),
                shiftZ(scaleZ(addZ(*(cubeZ(C[i]) for i in range(4))), 9), 1),
                shiftZ(scaleZ(addZ(*(mulZ(mulZ(A[i], B[i]), C[i]) for i in range(4))), 18), 1),
                [-4]
            )
            assert all(x % 9 == 0 for x in g)

            # Unknown first correction digits A1,B1,C1 (12 coefficients each).
            # Each column stores its contributions to (constant, t^2, t).
            columns = []
            t2_A = [scaleZ(mul(A[i], B[i]), 2) for i in range(4)]
            t2_B = squares
            t1_A = [addZ(scaleZ(mul(A[i], C[i]), 2), shiftZ(mul(B[i], B[i])))
                    for i in range(4)]
            t1_B = [shiftZ(scaleZ(mul(A[i], B[i]), 2)) for i in range(4)]
            t1_C = squares
            for i in range(4):
                for j in range(3):
                    columns.append((shiftZ(squares[i], j), shiftZ(t2_A[i], j), shiftZ(t1_A[i], j)))
            for i in range(4):
                for j in range(3):
                    columns.append(([], shiftZ(t2_B[i], j), shiftZ(t1_B[i], j)))
            for i in range(4):
                for j in range(3):
                    columns.append(([], [], shiftZ(t1_C[i], j)))
            assert len(columns) == 36

            # Constant class modulo 27: g/9 + sum A_i^2 A1_i = 0.
            rhs_0 = [-(x//9) for x in g]

            # t^2 class modulo 9 after division by 3.
            s20 = addZ(*(mulZ(squares[i], B[i]) for i in range(4)))
            assert all(x % 3 == 0 for x in s20)
            c20 = addZ(*(mulZ(A[i], mulZ(C[i], C[i])) for i in range(4)))
            w_b2_c = shiftZ(addZ(*(mulZ(mulZ(B[i], B[i]), C[i]) for i in range(4))))
            rhs_2 = negZ(addZ([x//3 for x in s20], c20, w_b2_c))

            # t class modulo 9 after division by 3.
            s10 = addZ(*(mulZ(squares[i], C[i]) for i in range(4)))
            s10 = addZ(s10, shiftZ(addZ(*(mulZ(A[i], mulZ(B[i], B[i])) for i in range(4)))), [-1])
            assert all(x % 3 == 0 for x in s10)
            w_b_c2 = shiftZ(addZ(*(mulZ(B[i], mulZ(C[i], C[i])) for i in range(4))))
            rhs_1 = negZ(addZ([x//3 for x in s10], w_b_c2))

            rows = []
            for k in range(9):
                rows.append([coeff_mod(col[0], k) for col in columns] + [coeff_mod(rhs_0, k)])
            for k in range(8):
                rows.append([coeff_mod(col[1], k) for col in columns] + [coeff_mod(rhs_2, k)])
            for k in range(8):
                rows.append([coeff_mod(col[2], k) for col in columns] + [coeff_mod(rhs_1, k)])
            if consistent(rows):
                lifts_for_B += 1

        if B[1][2] == 0:
            assert lifts_for_B == 0, (A, B, lifts_for_B)
        else:
            assert lifts_for_B == 81, (A, B, lifts_for_B)
        counts.append(lifts_for_B)
        lifts_for_A += lifts_for_B
        total_C += len(C_solutions)
        total_lifts += lifts_for_B

    summary.append((len(B_family), lifts_for_A, min(counts), max(counts)))

assert total_C == 4374 and total_lifts == 2916
assert summary == [(27, 1458, 0, 81), (27, 1458, 0, 81)], summary
print("PASS: degree-48 coupled precision filter: exactly 18 of 27 B choices per A survive")
print("PASS: all 81 compatible C residues lift for B2 degree 2; none lift for B2 degree <= 1")
print("Counts: 4,374 compatible C residues; 2,916 coupled first-digit lifts")
