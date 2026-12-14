#!/usr/bin/env python3
"""Independent exact audit of the positive-width 6 by 6 interval box.

This file does not import the author's checker. It certifies coarse rational
factor bounds, all twenty monotonicity directions, every literal witness
entry, and exact ranks over Q(sqrt(10)) and Q. The universal nonexistence
argument is in independent-audit-agent146.md and the Lean modules.
"""
from fractions import Fraction as Q
from dataclasses import dataclass
from itertools import combinations
from functools import reduce
import json


def iprod(values):
    return reduce(imul, values, (Q(1), Q(1)))


def imul(a, b):
    corners = [x*y for x in a for y in b]
    return min(corners), max(corners)


def isub(a, b):
    return a[0]-b[1], a[1]-b[0]


def scale(s, a):
    return imul((Q(s), Q(s)), a)


def contains(outer, inner):
    return outer[0] <= inner[0] <= inner[1] <= outer[1]


def without(xs, k):
    return xs[:k] + xs[k+1:]


@dataclass(frozen=True)
class Quad:
    """a + b*sqrt(10), with exact arithmetic and exact real ordering."""
    a: Q
    b: Q = Q(0)

    def __init__(self, a=0, b=0):
        object.__setattr__(self, 'a', Q(a))
        object.__setattr__(self, 'b', Q(b))

    def __add__(self, z):
        z = z if isinstance(z, Quad) else Quad(z)
        return Quad(self.a+z.a, self.b+z.b)

    __radd__ = __add__

    def __neg__(self):
        return Quad(-self.a, -self.b)

    def __sub__(self, z):
        return self + (-z if isinstance(z, Quad) else Quad(-z))

    def __rsub__(self, z):
        return Quad(z) + (-self)

    def __mul__(self, z):
        z = z if isinstance(z, Quad) else Quad(z)
        return Quad(self.a*z.a+10*self.b*z.b, self.a*z.b+self.b*z.a)

    __rmul__ = __mul__

    def __truediv__(self, z):
        z = z if isinstance(z, Quad) else Quad(z)
        norm = z.a*z.a-10*z.b*z.b
        assert norm != 0
        return self * Quad(z.a/norm, -z.b/norm)

    def __rtruediv__(self, z):
        return Quad(z)/self

    def sign(self):
        a, b = self.a, self.b
        if b == 0:
            return (a > 0) - (a < 0)
        if a == 0:
            return (b > 0) - (b < 0)
        if a > 0 and b > 0:
            return 1
        if a < 0 and b < 0:
            return -1
        # Opposite signs: compare the two positive magnitudes by squaring.
        difference = a*a-10*b*b
        assert difference != 0  # sqrt(10) is irrational.
        return ((difference > 0)-(difference < 0))*((a > 0)-(a < 0))

    def encode(self):
        return [str(self.a), str(self.b)]


def det(M):
    if not M:
        return Q(1)
    if len(M) == 1:
        return M[0][0]
    return sum(((-1)**j)*M[0][j]*det([r[:j]+r[j+1:] for r in M[1:]])
               for j in range(len(M)))


def minor(M, rows, cols):
    return det([[M[i][j] for j in cols] for i in rows])


def zero(z):
    return z == Quad(0) if isinstance(z, Quad) else z == 0


def polynomial_product(values):
    coefficients = [Q(1)]
    for a in values:
        next_coefficients = [Q(0)]*(len(coefficients)+1)
        for i, c in enumerate(coefficients):
            next_coefficients[i] -= c
            next_coefficients[i+1] += a*c
        coefficients = next_coefficients
    return coefficients


def main():
    eps = Q(1, 1000)
    T = (Q(79, 100), Q(4, 5))
    A = [Q(1), Q(1), Q(-4), Q(-4), Q(-8, 7)]
    B = [-a for a in A]
    signs = {'d': [-1]*5, 'e': [1,1,-1,-1,1],
             'v': [1,1,1,1,-1], 'u': [-1,1,-1,1,1]}

    def widen(a, s):
        return min(a, a+s*eps), max(a, a+s*eps)

    D = [widen(a, s) for a, s in zip(A, signs['d'])]
    E = [widen(b, s) for b, s in zip(B, signs['e'])]
    U = [widen(Q(1), s) for s in signs['u']]
    V = [widen(Q(1), s) for s in signs['v']]
    literal_box = [[(Q(-100), Q(100)) for _ in range(6)] for _ in range(6)]
    literal_box[0][0] = T
    for i in range(5):
        literal_box[0][i+1] = U[i]
        literal_box[i+1][0] = V[i]
        literal_box[i+1][i+1] = D[i]
        literal_box[i+1][(i+1)%5+1] = E[i]
    assert all(lo < hi for row in literal_box for lo, hi in row)

    P = [isub(imul(T, D[i]), imul(V[i], U[i])) for i in range(5)]
    R = [isub(imul(T, E[i]), imul(V[i], U[(i+1)%5])) for i in range(5)]
    coarseP = [(-Q(22,100), -Q(19,100))]*2 + [(-Q(43,10), -Q(41,10))]*2 + [(-Q(2), -Q(19,10))]
    coarseR = [(-Q(19,10), -Q(17,10))]*2 + [(Q(21,10), Q(23,10))]*2 + [(-Q(11,100), -Q(7,100))]
    border = (Q(99,100), Q(101,100))
    assert all(contains(c, p) for c, p in zip(coarseP, P))
    assert all(contains(c, r) for c, r in zip(coarseR, R))
    assert all(contains(border, x) for x in U+V)

    derivative_bounds = []
    for i in range(5):
        derivative_bounds.append(('d'+str(i+1), scale(-signs['d'][i], imul(T, iprod(without(coarseP, i))))))
    for i in range(5):
        derivative_bounds.append(('e'+str(i+1), scale(signs['e'][i], imul(T, iprod(without(coarseR, i))))))
    for i in range(5):
        raw = isub(imul(border, iprod(without(coarseP, i))), imul(border, iprod(without(coarseR, i))))
        derivative_bounds.append(('v'+str(i+1), scale(signs['v'][i], raw)))
    for i in range(5):
        raw = isub(imul(border, iprod(without(coarseP, i))), imul(border, iprod(without(coarseR, (i-1)%5))))
        derivative_bounds.append(('u'+str(i+1), scale(signs['u'][i], raw)))
    assert all(lo > Q(1,20) for _, (lo, hi) in derivative_bounds)

    p, r = polynomial_product(A), polynomial_product(B)
    G = [y-x for x,y in zip(p,r)]
    assert G == [Q(0), Q(100,7), Q(0), Q(-320,7), Q(0), Q(256,7)]

    def completion(t, fix_closing_edge=False):
        s = [a-1/t for a in A]
        c = [b-1/t for b in B]
        beta = [t*0+1]
        for i in range(4):
            beta.append(beta[-1]*c[i]/s[i])
        alpha = [s[i]/beta[i] for i in range(5)]
        M = [[t]+[t*0+1]*5]
        M += [[t*0+1]+[1/t+alpha[i]*beta[j] for j in range(5)] for i in range(5)]
        if fix_closing_edge:
            M[5][1] = B[4]
        return M

    t = Quad(0, Q(1,4))
    assert t*t == Quad(Q(5,8))
    M = completion(t)
    for i in range(6):
        for j in range(6):
            lo, hi = literal_box[i][j]
            assert (M[i][j]-lo).sign() >= 0, (i,j,'lower')
            assert (hi-M[i][j]).sign() >= 0, (i,j,'upper')
    triples = list(combinations(range(6),3))
    assert all(zero(minor(M,rs,cs)) for rs in triples for cs in triples)
    anchor = minor(M,(0,1),(0,1))
    assert not zero(anchor)

    N = completion(Q(79,100), fix_closing_edge=True)
    assert all(lo <= N[i][j] <= hi
               for i,row in enumerate(literal_box) for j,(lo,hi) in enumerate(row))
    fours = list(combinations(range(6),4))
    assert all(zero(minor(N,rs,cs)) for rs in fours for cs in fours)
    rational_nonzero_minor = next((rs,cs,minor(N,rs,cs))
                                 for rs in triples for cs in triples if not zero(minor(N,rs,cs)))

    report = {
        'epsilon':str(eps),
        'literal_box':[[[str(lo),str(hi)] for lo,hi in row] for row in literal_box],
        'G_coefficients_ascending':[str(c) for c in G],
        'coarse_derivative_enclosures':[{ 'variable':name, 'interval':[str(lo),str(hi)] }
                                        for name,(lo,hi) in derivative_bounds],
        'minimum_coarse_lower_bound':str(min(lo for _,(lo,_) in derivative_bounds)),
        'real_witness_quadratic_coefficients':[[z.encode() for z in row] for row in M],
        'rational_rank_three_witness':[[str(z) for z in row] for row in N],
        'nonzero_rational_three_minor':[list(rational_nonzero_minor[0]),list(rational_nonzero_minor[1]),str(rational_nonzero_minor[2])],
        'checks':{'all_36_widths_positive':True, 'all_36_real_witness_entries_in_box':True,
                  'real_witness_all_400_three_minors_zero':True,'real_witness_two_minor_nonzero':True,
                  'all_36_rational_witness_entries_in_box':True,
                  'rational_witness_all_225_four_minors_zero':True,'rational_witness_three_minor_nonzero':True,
                  'all_20_signed_derivatives_greater_than_one_twentieth':True},
    }
    print(json.dumps(report,indent=2))


if __name__ == '__main__':
    main()
