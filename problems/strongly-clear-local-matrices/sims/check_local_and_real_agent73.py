#!/usr/bin/env python3
"""Exact standard-library certificates for the two new ring-theory manuscripts.

This checks universal polynomial identities and concrete characteristic-polynomial
and spectral-projector computations. It is not a formal proof of the quantified
ring theorems; their proofs are in the accompanying manuscripts.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import isqrt
import json


def mat(rows): return tuple(tuple(Q(x) for x in row) for row in rows)
def eye(n): return mat([[int(i == j) for j in range(n)] for i in range(n)])
def scale(c, a): return tuple(tuple(c*x for x in row) for row in a)
def add(a, b): return tuple(tuple(x+y for x, y in zip(ra, rb)) for ra, rb in zip(a, b))
def sub(a, b): return add(a, scale(-1, b))
def mul(a, b):
    return tuple(tuple(sum((a[i][k]*b[k][j] for k in range(len(b))), Q(0))
                       for j in range(len(b[0]))) for i in range(len(a)))
def power(a, k):
    out = eye(len(a))
    for _ in range(k): out = mul(out, a)
    return out
def rank(a):
    b, r = [list(row) for row in a], 0
    for col in range(len(b[0])):
        pivot = next((i for i in range(r, len(b)) if b[i][col]), None)
        if pivot is None: continue
        b[r], b[pivot] = b[pivot], b[r]
        z = b[r][col]
        b[r] = [x/z for x in b[r]]
        for i in range(len(b)):
            if i != r:
                z = b[i][col]
                b[i] = [x-z*y for x, y in zip(b[i], b[r])]
        r += 1
    return r
def parity(x):
    x = Q(x)
    assert x.denominator % 2, 'not in Z_(2)'
    return x.numerator % 2
def mod2(a): return tuple(tuple(parity(x) for x in row) for row in a)
def rank2(a):
    rows = [sum(parity(x) << j for j, x in enumerate(row)) for row in a]
    pivots = {}
    for row in rows:
        while row:
            p = row.bit_length()-1
            if p not in pivots:
                pivots[p] = row
                break
            row ^= pivots[p]
    return len(pivots)
def polymul(a, b):
    out = [Q(0)]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i+j] += x*y
    return tuple(out)
def polyvalue(f, x):
    out = Q(0)
    for c in reversed(f): out = out*x+c
    return out
def polynomial(f, a):
    out = scale(0, eye(len(a)))
    for c in reversed(f): out = add(mul(out, a), scale(c, eye(len(a))))
    return out
def companion(f):
    n = len(f)-1
    a = [[0]*n for _ in range(n)]
    for i in range(1, n): a[i][i-1] = 1
    for i in range(n): a[i][-1] = -f[i]
    return mat(a)
def charpoly(a):
    n, b, desc = len(a), eye(len(a)), [Q(1)]
    for k in range(1, n+1):
        ab = mul(a, b)
        c = -sum(ab[i][i] for i in range(n))/k
        desc.append(c)
        b = add(ab, scale(c, eye(n)))
    return tuple(reversed(desc))
def integer_divisors(n):
    out = set()
    for d in range(1, isqrt(abs(n))+1):
        if n % d == 0: out.update((d, abs(n)//d))
    return sorted(out)
def no_rational_root_monic_cubic(f):
    assert len(f) == 4 and f[-1] == 1 and f[0] != 0
    assert all(Q(x).denominator == 1 for x in f)
    candidates = [s*d for d in integer_divisors(int(f[0])) for s in (-1, 1)]
    assert all(polyvalue(f, x) != 0 for x in candidates)
    return candidates


# Sparse commutative polynomials over Z, keyed by sorted tuples of variables.
def pc(c): return {(): c} if c else {}
def pv(i): return {(i,): 1}
def padd(a, b):
    out = dict(a)
    for m, c in b.items(): out[m] = out.get(m, 0)+c
    return {m: c for m, c in out.items() if c}
def pscale(c, a): return {m: c*v for m, v in a.items() if c*v}
def pmul(a, b):
    out = {}
    for m, c in a.items():
        for n, d in b.items():
            mn = tuple(sorted(m+n))
            out[mn] = out.get(mn, 0)+c*d
    return {m: c for m, c in out.items() if c}
def psquare(a): return pmul(a, a)
def psum(values):
    out = {}
    for value in values: out = padd(out, value)
    return out


def check_sos():
    # c^2-a=(2z+z^2)(1+a+h)^2+1+a+2h+(a+h)^2.
    z, a, h = pv(0), pv(1), pv(2)
    s = padd(a, h)
    c = pmul(padd(pc(1), z), padd(pc(1), s))
    lhs = padd(psquare(c), pscale(-1, a))
    rhs = psum([
        pmul(padd(pscale(2, z), psquare(z)), psquare(padd(pc(1), s))),
        pc(1), a, pscale(2, h), psquare(s)
    ])
    assert lhs == rhs
    # Generic Lagrange identity for a 3x3 matrix and a 3-vector.
    n = 3
    aa = [[pv(n*i+j) for j in range(n)] for i in range(n)]
    vv = [pv(n*n+j) for j in range(n)]
    norm_a = psum(psquare(x) for row in aa for x in row)
    norm_v = psum(psquare(x) for x in vv)
    av = [psum(pmul(aa[i][j], vv[j]) for j in range(n)) for i in range(n)]
    left = padd(pmul(norm_a, norm_v), pscale(-1, psum(psquare(x) for x in av)))
    right = psum(psquare(padd(pmul(aa[i][j], vv[k]), pscale(-1, pmul(aa[i][k], vv[j]))))
                 for i in range(n) for j in range(n) for k in range(j+1, n))
    assert left == right
    return {'universal_scalar_sos_identity': True,
            'generic_3_by_3_lagrange_identity': True}


def check_positive(multiplicity):
    q = (Q(1), Q(1), Q(1))
    h = (Q(1),)
    for _ in range(multiplicity): h = polymul(h, q)
    f = polymul((Q(-3), Q(1)), h)
    cf = companion(f)
    bmat = polynomial(h, cf)
    g = charpoly(bmat)
    n, b = len(f)-1, polyvalue(h, Q(3))
    assert g == (Q(0),)*(n-1)+(Q(-b), Q(1))
    assert rank2(bmat) == 1 and mod2(mul(bmat, bmat)) == mod2(bmat)
    # k(t)=t^(n-1), so E=k(B)/k(b).
    e = scale(1/(b**(n-1)), power(bmat, n-1))
    assert mul(e, e) == e and rank(e) == 1
    assert mod2(e) == mod2(bmat)
    assert mul(cf, e) == mul(e, cf) == scale(3, e)
    assert all(parity(x) in (0, 1) for row in e for x in row)
    assert polyvalue(f, Q(3)) == 0
    return {'degree': n, 'complement_multiplicity': multiplicity,
            'g_coefficients_ascending': [str(x) for x in g],
            'lifted_g_root': str(b), 'reconstructed_f_root': '3',
            'projector_idempotent_rank_one': True}


def check_negative():
    f = (Q(3), Q(0), Q(0), Q(1))
    h = (Q(1), Q(1), Q(1))
    cf = companion(f)
    b = polynomial(h, cf)
    expected_b = mat([[1, -3, -3], [1, 1, -3], [1, 1, 1]])
    assert b == expected_b
    g = charpoly(b)
    assert g == (Q(-16), Q(12), Q(-3), Q(1))
    assert tuple(parity(x) for x in g) == (0, 0, 1, 1)
    assert mod2(mul(b, b)) == mod2(b) and rank2(b) == 1
    f_candidates = no_rational_root_monic_cubic(f)
    g_candidates = no_rational_root_monic_cubic(g)
    assert charpoly(companion(g)) == g
    return {'degree': 3, 'f_coefficients_ascending': [str(x) for x in f],
            'g_coefficients_ascending': [str(x) for x in g],
            'f_rational_root_candidates_rejected': f_candidates,
            'g_rational_root_candidates_rejected': g_candidates,
            'B_mod_2_idempotent_rank_one': True,
            'B_and_companion_g_outside_UR_by_rank_one_lemma': True}


def main():
    report = {'status': 'PASS', 'arithmetic': 'exact rational/integer; Python standard library',
              'scope': 'algebraic identities and illustrative certificates, not formal verification of quantified theorems',
              'sum_of_squares': check_sos(),
              'positive_root_reconstruction': [check_positive(1), check_positive(2)],
              'negative_root_obstruction': check_negative()}
    print(json.dumps(report, indent=2))


if __name__ == '__main__': main()
