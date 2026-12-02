#!/usr/bin/env python3
"""Exact directed-matrix filter for one-versus-six fractional factorizations.

Requires SymPy. All polynomial factorization, gcd, resultant and interval
operations are exact over Q; no floating-point positivity decisions.
The manuscript proves the reduction, treats algebraic degree four, and
eliminates the surviving degree-two/three configurations geometrically.
"""
from collections import Counter
from itertools import permutations, product
import sympy as sp

x, y = sp.symbols('x y')
P = lambda expr: sp.Poly(expr, x, domain=sp.QQ)
X, ONE, ZERO = P(x), P(1), P(0)
VALUES = (X, ONE-X, ONE-X+X**2)
M = 4
ORDERS = tuple(permutations(range(M)))
POSITIONS = tuple(permutations(range(M), 2))
SUBSETS = tuple(mask for mask in product((0, 1), repeat=M) if any(mask))


def det(mat):
    out = ZERO
    for order in ORDERS:
        sign = (-1)**sum(order[i] > order[j] for i in range(M) for j in range(i+1, M))
        term = ONE
        for i, j in enumerate(order):
            term *= mat[i][j]
            if term.is_zero:
                break
        out += sign*term
    return out


def classes():
    seen = set()
    count = Counter()
    for bits in product((0, 1), repeat=len(POSITIONS)):
        E = [[0]*M for _ in range(M)]
        for (i, j), bit in zip(POSITIONS, bits):
            E[i][j] = bit
        if any(not sum(row) for row in E):
            continue
        count['nonzero rows labeled'] += 1
        key = tuple(tuple(row) for row in E)
        if key in seen:
            continue
        for order in ORDERS:
            seen.add(tuple(tuple(E[i][j] for j in order) for i in order))
        count['isomorphism classes'] += 1
        S = [{j for j in range(M) if E[i][j]} for i in range(M)]
        # If i in S_j and S_i subset S_j, subtracting row i from
        # row j yields a*v_j+(1-a)*v_i+other positive terms = 0.
        if any(i in S[j] and S[i] <= S[j] for i, j in POSITIONS):
            count['row inclusion rejected'] += 1
            continue
        count['positive-support classes'] += 1
        yield E
    print('MATRIX_COUNTS', dict(count))
    assert count == Counter({'nonzero rows labeled': 2401, 'isomorphism classes': 126,
                             'row inclusion rejected': 85, 'positive-support classes': 41}), count


def factors(p):
    assert not p.is_zero
    return [h.monic() for h, multiplicity in sp.factor_list(p)[1]
            if 2 <= h.degree() <= 3 and all(c.q == 1 for c in h.monic().all_coeffs())]


def root_intervals(h):
    # Isolating intervals with rational endpoints; h is irreducible of degree >=2,
    # so 0 and 1 are not roots.
    return [interval for interval, mult in sp.polys.polytools.intervals(
        h, inf=0, sup=1, eps=sp.Rational(1, 10**20))]


def interval_eval(poly, lo, hi):
    """Horner interval arithmetic over exact rationals."""
    lower = upper = sp.Rational(0)
    for coeff in poly.all_coeffs():
        products = (lower*lo, lower*hi, upper*lo, upper*hi)
        lower, upper = min(products)+coeff, max(products)+coeff
    return lower, upper


def is_inside_unit(v, h, interval):
    if v.is_zero or (v-ONE).is_zero:
        return False
    lo, hi = interval
    # Nonzero polynomials mod irreducible h cannot vanish at the root.
    # If fixed isolation width is not enough, refine exactly.
    for exponent in (20, 40, 80, 160, 320):
        a, b = interval_eval(v, lo, hi)
        if 0 < a and b < 1:
            return True
        if b <= 0 or a >= 1:
            return False
        lo, hi = sp.polys.polytools.refine_root(h, lo, hi, eps=sp.Rational(1, 10**(exponent*2)))
    raise AssertionError(('undecided exact sign', h, v, lo, hi))


def integral(v, h):
    # Res_x(h(x),y-v(x)) is the monic product over all conjugate roots.
    # It has integral coefficients iff v(a) is an algebraic integer.
    char = sp.Poly(sp.resultant(h.as_expr(), y-v.as_expr(), x), y, domain=sp.QQ)
    assert char.LC() == 1 and char.degree() == h.degree()
    return all(c.q == 1 for c in char.all_coeffs())


def classify():
    counts = Counter()
    types = Counter()
    for E in classes():
        mat = [[X if i == j else P(E[i][j]) for j in range(M)] for i in range(M)]
        denominator = det(mat)
        assert denominator.degree() == M and denominator.LC() == 1
        nums = [det([[ONE if j == k else mat[i][j] for j in range(M)]
                     for i in range(M)]) for k in range(M)]
        for h in factors(denominator):
            if root_intervals(h):
                counts['singular candidates'] += 1
                # If M(a)v=1 were consistent, adj(M(a))*1=det(M(a))*v=0.
                assert any(not n.rem(h).is_zero for n in nums), ('unresolved singular case', E, h)
        candidates = set()
        for n in nums:
            for val in VALUES:
                candidates.update(factors(n-val*denominator))
        for h in sorted(candidates, key=lambda h: tuple(h.all_coeffs())):
            if denominator.rem(h).is_zero:
                continue
            intervals = root_intervals(h)
            if not intervals:
                continue
            inverse = sp.invert(denominator, h)
            v = [(n*inverse).rem(h) for n in nums]
            boundary = [any((vv-f).rem(h).is_zero for f in VALUES) for vv in v]
            if sum(boundary) < 2:
                continue
            counts['two boundary matches'] += 1
            masks = [mask for mask in SUBSETS if (
                sum((bit*vv for bit, vv in zip(mask, v)), ZERO)-VALUES[2]).rem(h).is_zero]
            if not masks:
                continue
            counts['endpoint subsets'] += 1
            if not all(integral(vv, h) for vv in v):
                continue
            counts['integral'] += 1
            for interval in intervals:
                if not all(is_inside_unit(vv, h, interval) for vv in v):
                    continue
                counts['positive'] += 1
                b = (ONE-X).rem(h)
                if all(vv == b for vv in v):
                    kind = 'uniform b'
                elif h == P(x**2+x-1):
                    assert sorted([tuple(vv.all_coeffs()) for vv in v]) == sorted([
                        tuple(P(f).all_coeffs()) for f in (1-x, 2-3*x, 2-3*x, 2-2*x)])
                    assert sorted(map(sum, E)) == [1, 2, 2, 2]
                    kind = 'quadratic nonuniform'
                elif h == P(x**3+x**2-1):
                    assert sorted([tuple(vv.all_coeffs()) for vv in v]) == sorted([
                        tuple(P(f).all_coeffs()) for f in (x**2, 1-x, 1-x, x**2)])
                    kind = 'cubic nonuniform'
                else:
                    raise AssertionError(('unclassified survivor', E, h, v))
                types[kind] += 1
                print('SURVIVOR', kind, 'E=', E, 'h=', h.as_expr(),
                      'v=', [vv.as_expr() for vv in v], 'subsets=', masks)
    print('FILTER_COUNTS', dict(counts))
    print('SURVIVOR_TYPES', dict(types))
    assert types == Counter({'uniform b': 7, 'quadratic nonuniform': 1, 'cubic nonuniform': 2}), types
    assert counts['singular candidates'] == 2
    print('PASS: all degree-two/three directed-matrix cases classified exactly.')


if __name__ == '__main__':
    print('SymPy', sp.__version__)
    classify()
