"""Independent exact audit of the two small covariance certificates.

This program uses literal integer divisibility and upper-triangular expansion,
not the author's adjacent-block simplification or ordered-pair JS checker.
It also verifies the polynomial identity used in the two-parameter theorem.
Only Python's standard library is needed.
"""

from collections import defaultdict
from fractions import Fraction as F


def expand(indices, form, support):
    constant = F(0)
    unknown = defaultdict(int)
    for i, x in enumerate(indices):
        for j in range(i, len(indices)):
            y = indices[j]
            coefficient = form[i] * form[j] * (1 if i == j else 2)
            low, high = sorted((x, y))
            if high % low == 0:
                quotient = high // low
                constant += coefficient * (F(1) if quotient == 1 else support.get(quotient, F(0)))
            else:
                unknown[(i, j)] += coefficient
    return constant, dict(unknown)


def audit(name, indices, forms, support, expected):
    values = [expand(indices, form, support) for form in forms]
    unknown_sum = defaultdict(int)
    for _, unknown in values:
        for key, coefficient in unknown.items():
            unknown_sum[key] += coefficient
    assert all(value == 0 for value in unknown_sum.values())
    total = sum((value[0] for value in values), F(0))
    assert total == expected
    assert total < 0
    print(name)
    print('  indices:', indices)
    print('  forms:', forms)
    print('  constant terms:', [str(value[0]) for value in values])
    print('  unspecified coefficients:', [value[1] for value in values])
    print('  sum:', total)


# The author's eight-variable certificate, independently expanded.
audit('three-support author certificate',
      [2, 3, 12, 18, 72, 108, 432, 648],
      [[1, 0, -1, -1, 0, 2, 1, -1],
       [0, 1, 1, -1, -2, 0, 1, 1]],
      {4: F(-1, 2), 6: F(1, 2), 9: F(1, 2)}, F(-2))


# A new twelve-variable certificate with every coefficient at most six.
coefficients = [(-3, 1), (6, 1), (-6, -4), (4, 6), (-1, -6), (-1, 3)]
indices = [n for t in range(6) for n in (2 * 6**t, 3 * 6**t)]
real_form = [n for real, imag in coefficients for n in (real, -imag)]
imag_form = [n for real, imag in coefficients for n in (imag, real)]
audit('two-support small certificate', indices, [real_form, imag_form],
      {4: F(1, 2), 6: F(1, 2)}, F(-2))
assert max(map(abs, real_form + imag_form)) == 6
diagonal = 2 * sum(real * real + imag * imag for real, imag in coefficients)
adjacent = []
for (r, s), (u, v) in zip(coefficients, coefficients[1:]):
    adjacent.append(2 * (r*u + s*v) - (s*u - r*v))
assert diagonal == 396 and sum(adjacent) == -398
print('  independent block check:', diagonal, adjacent, diagonal + sum(adjacent))


# Sparse bivariate rational polynomials in formal variables r,x.
def plus(a, b):
    out = dict(a)
    for key, value in b.items():
        out[key] = out.get(key, F(0)) + value
    return {key: value for key, value in out.items() if value}


def times(a, b):
    out = defaultdict(F)
    for (i, j), av in a.items():
        for (k, ell), bv in b.items():
            out[(i+k, j+ell)] += av*bv
    return {key: value for key, value in out.items() if value}


def scale(a, k):
    return {key: k*value for key, value in a.items() if k*value}


def power(a, n):
    out = {(0, 0): F(1)}
    for _ in range(n):
        out = times(out, a)
    return out


one = {(0, 0): F(1)}
r = {(1, 0): F(1)}
x = {(0, 1): F(1)}
r2 = power(r, 2)
u = plus(one, scale(r2, -2))
A, B, C = r, scale(u, 2), scale(times(r, u), -1)
# |A v^2+B v+C|^2 with x=Re(v) and |v|=1.
lhs = plus(power(plus(A, scale(C, -1)), 2), power(B, 2))
lhs = plus(lhs, scale(times(times(B, plus(A, C)), x), 2))
lhs = plus(lhs, scale(times(times(A, C), power(x, 2)), 4))
rhs = scale(power(plus(one, scale(r2, -1)), 3), 4)
rhs = plus(rhs, scale(times(times(r2, u), power(plus(x, scale(r, -1)), 2)), -4))
assert lhs == rhs
print('two-parameter norm identity: exact polynomial PASS')


# One rational point on the curved boundary: a=12/25, b=2/5.
# V=(3+4i)/5 or its conjugate; conditional U^2 moments are -i/2,+i/2.
def cmul(z, w):
    return (z[0]*w[0]-z[1]*w[1], z[0]*w[1]+z[1]*w[0])


V = (F(3, 5), F(4, 5))
h = (F(0), F(-1, 2))
assert cmul(V, h)[0] == F(2, 5)
assert cmul(cmul(V, V), h)[0] == F(12, 25)
assert h[0] == 0
print('explicit rational endpoint moment construction: PASS')
