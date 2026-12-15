#!/usr/bin/env python3
"""Independent exact composite-modulus audit of Agent 75's primitive-lift ring.

The A=231 case is the only A in 1..484 with both h_s>1 and h_c>1.
Unlike the existing prime-field checks, this computes determinants over the
actual composite coefficient ring Z/N and checks every denominator exponent
used by the reverse-arm formulas at this A.
"""
from math import gcd
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import verify_reverse_norm79 as base

A, M = 231, 1089
K = 3630 + A
h = gcd(M, K)
t, v = K // h, M // h
h_s, h_c = 9, 11
assert (h, t, v) == (99, 39, 11)
assert h_s * h_c == h and gcd(h_s, h_c) == 1
assert all(t % p == 0 for p in base.prime_factors(h_s))
assert gcd(h_c, t) == 1

phi_t = base.cyclo(t)
N = sum(coef * pow(2, j) for j, coef in enumerate(phi_t))
for p in base.prime_factors(K):
    while N % p == 0:
        N //= p
assert N == 9_588_151 and gcd(N, K) == 1
prime_divisors = base.prime_factors(N)
assert prime_divisors == [79, 121369]
for ell in prime_divisors:
    assert base.isprime(ell)
    assert pow(2, t, ell) == 1
    assert all(pow(2, t // p, ell) != 1 for p in base.prime_factors(t))

a = pow(2, pow(v, -1, t), N)
c = pow(a, pow(h_c, -1, t), N)
assert pow(c, t, N) == 1
assert pow(c, t // 3, N) != 1 and pow(c, t // 13, N) != 1
phi_hc = base.phi(h_c)
phi_coeffs = base.cyclo(h_c)
degree = h_s * phi_hc
psi = [0] * (degree + 1)
for j, coeff in enumerate(phi_coeffs):
    psi[j * h_s] = (psi[j * h_s] + coeff * pow(c, phi_hc - j, N)) % N
assert psi[-1] == 1

def mulmod(x, y):
    out = [0] * (2 * degree - 1)
    for i, xi in enumerate(x):
        if xi:
            for j, yj in enumerate(y):
                if yj:
                    out[i + j] = (out[i + j] + xi * yj) % N
    for k in range(len(out) - 1, degree - 1, -1):
        q = out[k]
        if q:
            for j in range(degree):
                if psi[j]:
                    out[k - degree + j] = (out[k - degree + j] - q * psi[j]) % N
    return out[:degree]

def powx(e):
    base_x = [0] * degree
    base_x[1] = 1
    out = [0] * degree
    out[0] = 1
    e %= K
    while e:
        if e & 1:
            out = mulmod(out, base_x)
        base_x = mulmod(base_x, base_x)
        e //= 2
    return out

def det_bareiss(matrix):
    matrix = [row[:] for row in matrix]
    n, sign, previous = len(matrix), 1, 1
    for k in range(n - 1):
        if matrix[k][k] == 0:
            swap = next((i for i in range(k + 1, n) if matrix[i][k]), None)
            if swap is None:
                return 0
            matrix[k], matrix[swap] = matrix[swap], matrix[k]
            sign = -sign
        pivot = matrix[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = matrix[i][j] * pivot - matrix[i][k] * matrix[k][j]
                assert numerator % previous == 0
                matrix[i][j] = numerator // previous
        for i in range(k + 1, n):
            matrix[i][k] = 0
        previous = pivot
    return sign * matrix[n - 1][n - 1]

def direct_norm_one_minus_x(e):
    z = powx(e)
    columns = []
    for j in range(degree):
        basis = [0] * degree
        basis[j] = 1
        product = mulmod(z, basis)
        columns.append([((1 if i == j else 0) - product[i]) % N
                        for i in range(degree)])
    matrix = [[columns[j][i] for j in range(degree)]
              for i in range(degree)]
    return det_bareiss(matrix) % N

def direct_norm_x(e):
    z = powx(e)
    columns = []
    for j in range(degree):
        basis = [0] * degree
        basis[j] = 1
        columns.append(mulmod(z, basis))
    matrix = [[columns[j][i] for j in range(degree)]
              for i in range(degree)]
    return det_bareiss(matrix) % N

def formula_norm_one_minus_x(e):
    e %= K
    g = gcd(h_s, e)
    d = h_c // gcd(h_c, e)
    z = pow(c, e // g, N)
    if d == 1:
        factor = (1 - z) % N
    else:
        factor = sum(coeff * pow(z, j, N)
                     for j, coeff in enumerate(base.cyclo(d))) % N
    return pow(factor, g * phi_hc // base.phi(d), N)

# Verify the defining relations in the full composite quotient.
assert powx(h) == [a] + [0] * (degree - 1)
assert powx(M) == [2] + [0] * (degree - 1)
assert powx(K) == [1] + [0] * (degree - 1)

# Determinant norms, independently computed from multiplication matrices.
exponents = [1, 2, 3, 9, 10, 11, 13, 22, 33, 39, 78, 121,
             231, 242, 363, 1089, 3630, K]
for e in exponents:
    actual = direct_norm_one_minus_x(e)
    predicted = formula_norm_one_minus_x(e)
    assert actual == predicted, (e, actual, predicted)
for e in [1, 2, 3, 9, 11, 13, 39, 99, 231, 1089, 3630, K]:
    actual = direct_norm_x(e)
    predicted = pow(c, e * phi_hc, N)
    assert actual == predicted, (e, actual, predicted)

# Every denominator exponent appearing in the one-arm formula is a unit.
unit_checks = 0
for s in range(1, A):
    for w in range(1, 122):
        for e in (s + w, M - s, A, A + s + w, M + w, A + M + w):
            assert e % K != 0, (s, w, e)
            assert gcd(formula_norm_one_minus_x(e), N) == 1, (s, w, e)
            unit_checks += 1

print(f"PASS: A={A}, K={K}, h={h}, t={t}, h_s={h_s}, h_c={h_c}, "
      f"N={N}={prime_divisors[0]}*{prime_divisors[1]}, rank={degree}")
print(f"PASS: X^h=a, X^M=2, X^K=1; {len(exponents)} direct binomial "
      f"determinants; 12 monomial determinants; {unit_checks} denominator-unit checks")

# Cross-check the A75 profile equation against the residue numerator itself.
def check_a75_factor_target():
    import math
    import forest_reverse_norm75 as a75

    def euler_phi(n):
        return sum(1 for k in range(1, n + 1) if math.gcd(k, n) == 1)

    checked = 0
    for A in (6, 30, 33, 66, 99, 132, 165, 231, 264, 297, 330):
        ns = a75.Norms(A)
        K = ns.K
        h = math.gcd(1089, K)
        t = K // h
        ph = getattr(ns, "ph", euler_phi(ns.hc))
        N = ns.N
        c = ns.c
        for w in (1, 17, 121):
            R, _, T = ns.factors(w)
            # F_i=0 gives prod N(1-X^(-(s+w)))/N(1-X^(1089-s))
            # = N(X^(-(1089+w))) N(1-X^(-A)) / N(1-X^(-(A+1089+w))).
            expected_T = (
                pow(c, (-(1089 + w) * ph) % t, N)
                * ns.n(-A)
                * pow(ns.n(-(A + 1089 + w)), -1, N)
            ) % N
            assert T == expected_T, (
                f"A75 target mismatch at A={A}, w={w}: {T} != {expected_T}"
            )
            for s in (1, max(1, (A - 1) // 2), A - 1):
                expected_R = ns.n(-(s + w)) * pow(ns.n(1089 - s), -1, N) % N
                assert R[s] == expected_R, (
                    f"A75 prefix ratio mismatch at A={A}, w={w}, s={s}"
                )
            checked += 1
    print(f"PASS A75 norm-profile equation: {checked} rows")
    
if __name__ == "__main__":
    check_a75_factor_target()
