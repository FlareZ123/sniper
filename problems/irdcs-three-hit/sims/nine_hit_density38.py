#!/usr/bin/env python3
"""Exact Bernstein certificate bounding every nine-hit signed row sum.
Standard library only; all arithmetic is Fraction/integer arithmetic.
"""
from fractions import Fraction as F
from math import comb

COEFFS = [-13711, 29172, -27711, 14677, -5497, 1198, -353]
# W(x) = 1 + sum_{j=1}^7 c_j L_{2j}(x)/1000, where
# L_m(x) = sum_{h=0}^m (-1)^(m-h) C(m,h) C(m+h,h) x^h.
W = {0: F(1)}
for j, c in enumerate(COEFFS, 1):
    m = 2 * j
    for h in range(m + 1):
        value = F(c * (-1)**(m-h) * comb(m, h) * comb(m+h, h), 1000)
        W[h] = W.get(h, F(0)) + value

# Bivariate power polynomials are dictionaries (T-degree,V-degree)->Fraction.
def add(p, q):
    r = p.copy()
    for key, value in q.items():
        r[key] = r.get(key, F(0)) + value
    return {key: value for key, value in r.items() if value}

def scale(p, c):
    return {key: value*c for key, value in p.items() if value*c}

def multiply(p, q):
    r = {}
    for (i, j), a in p.items():
        for (k, ell), b in q.items():
            key = (i+k, j+ell)
            r[key] = r.get(key, F(0)) + a*b
    return {key: value for key, value in r.items() if value}

def power(p, exponent):
    result = {(0, 0): F(1)}
    for _ in range(exponent):
        result = multiply(result, p)
    return result

def row_sum_polynomial(t, u):
    result = {}
    for j in range(9):
        x = add(u, scale(t, F(j)))
        for exponent, coefficient in W.items():
            result = add(result, scale(power(x, exponent), coefficient))
    return result

def bernstein_coefficients(poly):
    degree_t = max(i for i, j in poly)
    degree_v = max(j for i, j in poly)
    result = []
    for r in range(degree_t + 1):
        for s in range(degree_v + 1):
            value = F(0)
            for (i, j), coefficient in poly.items():
                if i <= r and j <= s:
                    value += coefficient * F(comb(r, i), comb(degree_t, i)) \
                                       * F(comb(s, j), comb(degree_v, j))
            result.append(value)
    return degree_t, degree_v, result

# Nine-hit phase domain:
# 1/10 <= t <= 1/8, max(0,1-9t) <= u <= min(t,1-8t).
# Split at t=1/9 into two unit rectangles.
# A: t=1/10+T/90; u=1/10-T/10+TV/9.
t_a = {(0, 0): F(1, 10), (1, 0): F(1, 90)}
u_a = {(0, 0): F(1, 10), (1, 0): F(-1, 10), (1, 1): F(1, 9)}
# B: t=1/9+T/72; u=V/9-TV/9.
t_b = {(0, 0): F(1, 9), (1, 0): F(1, 72)}
u_b = {(0, 1): F(1, 9), (1, 1): F(-1, 9)}

bound = F(25713, 2500)  # 10.2852 exactly
expected = [
    F(5142598042720197, 500000000000000),
    F(2612910767052171601, 282711966017481000),
]
for name, t, u, target in [('A', t_a, u_a, expected[0]), ('B', t_b, u_b, expected[1])]:
    poly = row_sum_polynomial(t, u)
    degree_t, degree_v, coeffs = bernstein_coefficients(poly)
    maximum = max(coeffs)
    assert (degree_t, degree_v) == (14, 14)
    assert maximum == target
    assert maximum < bound
    print(name, 'degrees', degree_t, degree_v,
          'max Bernstein coefficient', maximum, 'decimal', float(maximum))

# Consequence from Agent145's exact 4..8 dual/tail:
# N9 > (1167/100000*n - 2164943/600000 - 387/n)/(25713/2500)
# = 389*n/342840 - 2164943/6171120 - 107500/(2857*n).
assert F(1167, 100000) / bound == F(389, 342840)
assert F(2164943, 600000) / bound == F(2164943, 6171120)
assert F(387, 1) / bound == F(107500, 2857)
print('PASS: every 9-hit phase has row sum <= 25713/2500')
print('N9 > 389*n/342840 - 2164943/6171120 - 107500/(2857*n), for n >= 394')
print('asymptotic 9-hit point proportion >=', F(9*389, 342840), float(F(9*389, 342840)))
