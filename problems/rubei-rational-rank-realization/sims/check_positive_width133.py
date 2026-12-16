#!/usr/bin/env python3
"""Independent exact audit of Agent146's 6x6 positive-width theorem.

This program was written from the literal interval matrix and displayed
mathematical identities, without reading or importing the author's checker.
All domain enclosures use outward-valid rational interval operations.  No
floating point, sampling, or numerical rank tolerance occurs in the checks.
"""

from dataclasses import dataclass
from fractions import Fraction as F
from functools import reduce
from operator import mul
from pathlib import Path
import json


@dataclass(frozen=True)
class IV:
    lo: F
    hi: F

    def __post_init__(self):
        object.__setattr__(self, 'lo', F(self.lo))
        object.__setattr__(self, 'hi', F(self.hi))
        assert self.lo <= self.hi

    @staticmethod
    def point(x):
        return IV(x, x)

    @staticmethod
    def lift(x):
        return x if isinstance(x, IV) else IV.point(x)

    def __add__(self, other):
        other = self.lift(other)
        return IV(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return IV(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-self.lift(other))

    def __rsub__(self, other):
        return self.lift(other) + (-self)

    def __mul__(self, other):
        other = self.lift(other)
        endpoints = [a*b for a in (self.lo, self.hi)
                     for b in (other.lo, other.hi)]
        return IV(min(endpoints), max(endpoints))

    __rmul__ = __mul__

    def reciprocal(self):
        assert self.hi < 0 or self.lo > 0, 'division interval contains zero'
        return IV(1/self.hi, 1/self.lo)

    def __truediv__(self, other):
        return self * self.lift(other).reciprocal()

    def __rtruediv__(self, other):
        return self.lift(other) * self.reciprocal()

    def contains(self, x):
        return self.lo <= x <= self.hi

    def encode(self):
        return [str(self.lo), str(self.hi)]


def product(xs):
    return reduce(mul, xs, 1)


eps = F(1, 1000)
T = IV(F(79, 100), F(4, 5))
K = IV(-100, 100)
A = list(map(F, [1, 1, -4, -4])) + [F(-8, 7)]
base = {'d': A, 'e': [-a for a in A], 'v': [F(1)]*5,
        'u': [F(1)]*5}
sign = {'d': [-1]*5, 'e': [1, 1, -1, -1, 1],
        'v': [1, 1, 1, 1, -1], 'u': [-1, 1, -1, 1, 1]}


def one_sided(a, direction):
    return IV(min(a, a+direction*eps), max(a, a+direction*eps))


boxvars = {g: [one_sided(a, s) for a, s in zip(base[g], sign[g])]
           for g in base}
d, e, v, u = (boxvars[g] for g in ('d', 'e', 'v', 'u'))
P = [T*d[i] - v[i]*u[i] for i in range(5)]
R = [T*e[i] - v[i]*u[(i+1) % 5] for i in range(5)]
Phat = [product(P[j] for j in range(5) if j != i) for i in range(5)]
Rhat = [product(R[j] for j in range(5) if j != i) for i in range(5)]
raw_coeffs = {
    'd': [-T*Phat[i] for i in range(5)],
    'e': [T*Rhat[i] for i in range(5)],
    'v': [u[i]*Phat[i] - u[(i+1) % 5]*Rhat[i] for i in range(5)],
    'u': [v[i]*Phat[i] - v[(i-1) % 5]*Rhat[(i-1) % 5]
          for i in range(5)],
}
coefficients = {}
for group in ('d', 'e', 'v', 'u'):
    for i in range(5):
        bound = sign[group][i] * raw_coeffs[group][i]
        assert bound.lo > F(1, 20), (group, i+1, bound)
        coefficients[f'{group}{i+1}'] = bound


# Expand the base product directly; coefficient order is increasing powers.
def poly_mul(x, y):
    out = [F(0)]*(len(x)+len(y)-1)
    for i, a in enumerate(x):
        for j, b in enumerate(y):
            out[i+j] += a*b
    return out


base_p = reduce(poly_mul, [[F(-1), a] for a in A], [F(1)])
base_r = reduce(poly_mul, [[F(-1), -a] for a in A], [F(1)])
base_g = [r-p for r, p in zip(base_r, base_p)]
square_factor = poly_mul([F(-5), F(0), F(8)],
                         [F(-5), F(0), F(8)])
factored_g = [F(0)] + [F(4, 7)*c for c in square_factor]
assert base_g == factored_g == [F(0), F(100, 7), F(0),
                               F(-320, 7), F(0), F(256, 7)]
assert T.lo**2 < F(5, 8) < T.hi**2


# Literally reconstruct B, independently checking all 36 entry memberships.
B = [[K for _ in range(6)] for _ in range(6)]
B[0][0] = T
for i in range(5):
    B[0][i+1] = u[i]
    B[i+1][0] = v[i]
    B[i+1][i+1] = d[i]
    B[i+1][(i+1) % 5+1] = e[i]
assert sum((b.hi-b.lo == eps) for row in B for b in row) == 20
assert sum((b.hi-b.lo == 200) for row in B for b in row) == 15
assert all(b.lo < b.hi for row in B for b in row)


def recurrence(t):
    s = [a - 1/t for a in A]
    c = [-a - 1/t for a in A]
    beta = [1]
    for i in range(4):
        beta.append(beta[-1]*c[i]/s[i])
    alpha = [s[i]/beta[i] for i in range(5)]
    return s, c, alpha, beta


# A universal domain check, rather than a finite set of t-values.
s_iv, c_iv, alpha_iv, beta_iv = recurrence(T)
broad_enclosures = {}
for i in range(5):
    for j in range(5):
        if j == i or j == (i+1) % 5:
            continue
        entry = 1/T + alpha_iv[i]*beta_iv[j]
        assert F(-21) < entry.lo <= entry.hi < F(21), (i, j, entry)
        broad_enclosures[f'{i+1},{j+1}'] = entry
assert len(broad_enclosures) == 15


q = T.lo
s_q, c_q, alpha_q, beta_q = recurrence(q)
delta = c_q[4] - alpha_q[4]*beta_q[0]
assert delta != 0
Q = [[F(1) for _ in range(6)] for _ in range(6)]
Q[0][0] = q
for i in range(5):
    for j in range(5):
        Q[i+1][j+1] = 1/q + alpha_q[i]*beta_q[j]
Q[5][1] += delta
assert all(B[i][j].contains(Q[i][j]) for i in range(6) for j in range(6))


def rational_rank(matrix):
    m = [list(map(F, row)) for row in matrix]
    row = 0
    for col in range(len(m[0])):
        pivot = next((i for i in range(row, len(m)) if m[i][col]), None)
        if pivot is None:
            continue
        m[row], m[pivot] = m[pivot], m[row]
        divisor = m[row][col]
        m[row] = [x/divisor for x in m[row]]
        for i in range(len(m)):
            if i != row:
                f = m[i][col]
                m[i] = [x-f*y for x, y in zip(m[i], m[row])]
        row += 1
        if row == len(m):
            break
    return row


def determinant3(m):
    return (m[0][0]*(m[1][1]*m[2][2]-m[1][2]*m[2][1])
            - m[0][1]*(m[1][0]*m[2][2]-m[1][2]*m[2][0])
            + m[0][2]*(m[1][0]*m[2][1]-m[1][1]*m[2][0]))


# A low-rank factorization and a nonzero minor certify rank independently
# of Gaussian elimination and independently of the irrationality argument.
left = [
    [q] + [F(1)]*5,
    [F(0)] + alpha_q,
    [F(0)]*5 + [delta],
]
right = [
    [F(1)] + [1/q]*5,
    [F(0)] + beta_q,
    [F(0), F(1)] + [F(0)]*4,
]
assert all(Q[i][j] == sum(left[h][i]*right[h][j] for h in range(3))
           for i in range(6) for j in range(6))
minor_rows = [0, 1, 5]
minor_cols = [0, 1, 2]
minor = determinant3([[Q[i][j] for j in minor_cols] for i in minor_rows])
assert minor == -q*alpha_q[0]*beta_q[1]*delta != 0
assert rational_rank(Q) == 3


# Exact arithmetic in Q(sqrt(10)) reconstructs the real witness, separately
# checking the displayed radical matrix and the fifth cycle closure.
@dataclass(frozen=True)
class Quad:
    a: F
    b: F = F(0)

    def __post_init__(self):
        object.__setattr__(self, 'a', F(self.a))
        object.__setattr__(self, 'b', F(self.b))

    @staticmethod
    def lift(x):
        return x if isinstance(x, Quad) else Quad(F(x))

    def __add__(self, x):
        x = self.lift(x)
        return Quad(self.a+x.a, self.b+x.b)

    __radd__ = __add__

    def __neg__(self):
        return Quad(-self.a, -self.b)

    def __sub__(self, x):
        return self + (-self.lift(x))

    def __rsub__(self, x):
        return self.lift(x) + (-self)

    def __mul__(self, x):
        x = self.lift(x)
        return Quad(self.a*x.a + 10*self.b*x.b,
                    self.a*x.b + self.b*x.a)

    __rmul__ = __mul__

    def reciprocal(self):
        norm = self.a*self.a - 10*self.b*self.b
        assert norm != 0
        return Quad(self.a/norm, -self.b/norm)

    def __truediv__(self, x):
        return self * self.lift(x).reciprocal()

    def __rtruediv__(self, x):
        return self.lift(x) * self.reciprocal()

    def encode(self):
        return {'rational': str(self.a), 'sqrt10': str(self.b)}


sqrt10 = Quad(0, 1)
t0 = sqrt10/4
s0, c0, alpha0, beta0 = recurrence(t0)
assert alpha0[4]*beta0[0] == c0[4]
real_witness = [[Quad(1) for _ in range(6)] for _ in range(6)]
real_witness[0][0] = t0
for i in range(5):
    for j in range(5):
        real_witness[i+1][j+1] = 1/t0 + alpha0[i]*beta0[j]
displayed = [
    [sqrt10/4, 1, 1, 1, 1, 1],
    [1, 1, -1, (-29-8*sqrt10)/3, 5+2*sqrt10, (-23-4*sqrt10)/9],
    [1, (29-8*sqrt10)/3, 1, -1, (1+2*sqrt10)/3, (5+4*sqrt10)/27],
    [1, -100+32*sqrt10, -12+4*sqrt10, -4, 4, (-52+16*sqrt10)/9],
    [1, 52-16*sqrt10, (20-4*sqrt10)/3, (52+16*sqrt10)/9, -4, 4],
    [1, F(8, 7), (-8+4*sqrt10)/21,
     F(-40, 9)-64*sqrt10/63, (16+8*sqrt10)/7, F(-8, 7)],
]
assert all(real_witness[i][j] == Quad.lift(displayed[i][j])
           for i in range(6) for j in range(6))
assert all(real_witness[i+1][i+1] == Quad(A[i]) for i in range(5))
assert all(real_witness[i+1][(i+1) % 5+1] == Quad(-A[i]) for i in range(5))
assert real_witness[0][0]*real_witness[1][1] - 1 == t0 - 1
assert t0 - 1 != Quad(0)


report = {
    'reviewer_identity': 'Agent133 (internal collaborator arithmetic audit)',
    'proof_blob': '6cd716967279067d5d8d9c40544572d1439a9bdd',
    'method': 'exact rational interval enclosures; exact rational and quadratic-field arithmetic',
    'status': 'PASS',
    'base_cycle_polynomial_coefficients_low_to_high': [str(c) for c in base_g],
    'P_factor_enclosures': [p.encode() for p in P],
    'R_factor_enclosures': [r.encode() for r in R],
    'signed_coefficient_bounds': {k: v.encode() for k, v in coefficients.items()},
    'smallest_signed_lower_bound': str(min(c.lo for c in coefficients.values())),
    'smallest_signed_lower_bound_parameter': min(coefficients, key=lambda x: coefficients[x].lo),
    'broad_entry_bounds_uniform_on_T': {k: v.encode() for k, v in broad_enclosures.items()},
    'rational_witness': [[str(x) for x in row] for row in Q],
    'rational_witness_rank': rational_rank(Q),
    'rational_witness_correction_delta': str(delta),
    'rational_witness_nonzero_minor': {
        'zero_based_rows': minor_rows, 'zero_based_cols': minor_cols,
        'determinant': str(minor),
    },
    'rational_witness_three_outer_products': {
        'left': [[str(x) for x in row] for row in left],
        'right': [[str(x) for x in row] for row in right],
    },
    'real_witness_radical_display_matches_recurrence': True,
    'real_witness_fifth_edge_closes_exactly': True,
    'all_36_widths_strictly_positive': True,
    'all_36_rational_witness_memberships': True,
}
script_dir = Path(__file__).resolve().parent
report_dir = script_dir.parent / 'im-results' if script_dir.name == 'sims' else script_dir
output = report_dir / 'positive_width133_report.json'
output.write_text(json.dumps(report, indent=2)+'\n')
print('PASS: all 20 signed coefficients exceed 1/20 on the entire box.')
print('Smallest interval lower endpoint:', report['smallest_signed_lower_bound_parameter'],
      report['smallest_signed_lower_bound'])
print('PASS: all 15 broad-entry enclosures lie strictly in (-21,21) for all t in T.')
print('PASS: rational witness lies in all 36 intervals and has exact rank 3.')
print('Nonzero minor:', minor)
print('PASS: Q(sqrt(10)) recurrence matches all 36 displayed real entries exactly.')
print('Report:', output)
