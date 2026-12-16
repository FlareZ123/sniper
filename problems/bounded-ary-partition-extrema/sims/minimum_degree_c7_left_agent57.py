#!/usr/bin/env python3
"""All-radix certificates for the two left-extra c=7 configurations.

Uses exact polynomial helpers in minimum_degree_c6_agent57.py.  The principal
certificates are symbolic in L; the finite radix loop only checks the analytic
case partition against the coefficient recurrence.
"""

from collections import defaultdict
from functools import lru_cache
from minimum_degree_c6_agent57 import (
    ep, ea, en, ev, clean, add, scale, shift, mul, mon, polynomial, dilate,
    positive_on_integer_radices, nonzero_at_every_integer_radix,
)


def sections(p):
    out = defaultdict(lambda: defaultdict(int))
    for exponent, coefficient in p.items():
        c = exponent[0] if exponent else 0
        assert -6 <= c <= 6, exponent
        d = ep(c) if c >= 0 else ep(c, 1)
        numerator = ea(exponent, en(d))
        assert not numerator or numerator[0] == 0
        out[d][ep(*numerator[1:])] += coefficient
    return {d: clean(v) for d, v in out.items() if clean(v)}


def positive(p):
    return all(c >= 0 for c in p.values())


def fixed_U(r, s, t, u):
    return polynomial(((), 1), ((0, 1), 1), (t, 1), (u, 1),
                      ((0, 0, 1), -1), ((0, -1, 2), 1), ((0, 0, 2), 1),
                      (ea(ep(0, -1, 1), r), 1), (ea(ep(0, 0, 1), s), 1))


def symbolic_delayed_rows():
    # family, r=L-R, s=L-S, m in b_(L*m), exact low-section coefficients.
    cases = [
        ('P', 3, 4, ep(0, -2, 2, 1)),
        ('P', 2, 3, ep(0, -1, 2, 1)),
        ('P', 1, 2, ep(0, 0, 2, 4)),
        ('P', 2, 2, ep(0, 2, 0, 4)),
        ('Q', 2, 3, ep(0, -1, 2, 3)),
        ('Q', 1, 2, ep(0, 2, 0, 3)),
        ('Q', 1, 1, ep(0, 2, 0, 3)),
    ]
    rows = []
    comparisons = 0
    max_constant = 0
    for family, R, S, m in cases:
        r, s = ep(-R, 1), ep(-S, 1)
        t = ep(0, 2)
        u = ep(0, 3) if family == 'P' else ep(-R, -1, 1)
        U = fixed_U(r, s, t, u)
        zero = sections(U)[ep()]
        product = mul(mul(U, dilate(U, 1)), dilate(U, 2))
        values = []
        answer = 0
        for offset, weight in zero.items():
            target = ea(m, en(offset))
            positive_on_integer_radices(ea(ep(0, 0, 0, 0, 1), en(target)), 8)
            value = 0
            for exponent, coefficient in product.items():
                diff = ea(exponent, en(target))
                if not diff:
                    value += coefficient
                else:
                    max_constant = max(max_constant, nonzero_at_every_integer_radix(diff, 8))
                    comparisons += 1
            values.append((offset, weight, value))
            answer += weight * value
        assert answer == -1, (family, R, S, values)
        rows.append((family, R, S, m, values))
    return rows, comparisons, max_constant


def check_cone(U, exceptional=False):
    U_sections = sections(U)
    S = U_sections[ep()]
    assert S.get(ep(), 0) == 1
    assert all(positive(p) for d, p in U_sections.items() if d)
    S_sections = sections(S)
    images_S = sections(mul(U, S))
    transitions = len(U_sections)
    if not exceptional:
        # All nonzero-digit coefficients of S are nonnegative; remove the
        # corresponding multiple of S.  At zero the entire image is >=0.
        for d, image in images_S.items():
            H = S_sections.get(d, {}) if d else {}
            assert positive(H)
            residual = add(image, scale(mul(H, S), -1))
            assert positive(residual), ('S residual', d, residual)
        return transitions + len(images_S)
    # The only extra generator is Q=T_0(S), with its sole negative term at
    # degree L+2.  Every image except its digit-2 image is an explicit
    # nonnegative polynomial plus a nonnegative polynomial multiple of S.
    Q = images_S[ep()]
    assert Q.get(ep(), 0) == 1
    for d, image in images_S.items():
        if not d:
            assert image == Q
            continue
        H = S_sections.get(d, {})
        assert positive(H)
        assert positive(add(image, scale(mul(H, S), -1)))
    Q_sections = sections(Q)
    images_Q = sections(mul(U, Q))
    for d, image in images_Q.items():
        if d == ep(2):
            assert positive(add(image, scale(Q, -1)))
        else:
            H = Q_sections.get(d, {})
            assert positive(H)
            residual = add(image, scale(mul(H, S), -1))
            assert positive(residual), ('Q residual', d, residual)
    return transitions + len(images_S) + len(images_Q)


def symbolic_cones():
    total = 0
    descriptions = []
    # The four new near-central adjacent-left-pair masks.
    for u in (0, 1):
        for r in (1, 2):
            t = ep(u, -3, 1)
            U = fixed_U(ep(r), ep(1), t, ea(t, ep(0, 1)))
            count = check_cone(U)
            descriptions.append(('P near', u, r, count))
            total += count
    # The two outer-left masks (a=4,b=2) are included for a self-contained
    # check, although their diagonal positivity follows from the root theorem.
    for delta in (1, 3):
        r = ep(-delta, 1)
        U = fixed_U(r, r, ep(0, 2), ep(0, 3))
        count = check_cone(U, True)
        descriptions.append(('P outer', delta, count))
        total += count
    # The two anchored-left masks.
    U = fixed_U(ep(1), ep(1), ep(0, 2), ep(1, -2, 1))
    count = check_cone(U)
    descriptions.append(('Q', 1, count))
    total += count
    r = ep(-2, 1)
    U = fixed_U(r, r, ep(0, 2), ep(-2, -1, 1))
    count = check_cone(U, True)
    descriptions.append(('Q', 'L-2', count))
    total += count
    return descriptions, total


def coefficient(L, r, s, t, u):
    e = L*L
    positive_terms = (0, L, t, u, e-L+r, e+s, 2*e-L, 2*e)
    @lru_cache(None)
    def b(n):
        if n < 0:
            return 0
        if not n:
            return 1
        result = sum(b((n-i)//L) for i in positive_terms if n >= i and (n-i) % L == 0)
        if n >= e and (n-e) % L == 0:
            result -= b((n-e)//L)
        return result
    return b


def P_witness(L, r, s, t):
    e = L*L
    if t > 2*L:
        if s != 1:
            return e+2*L
        if r >= 3:
            if t == 2*L+1:
                return 2*e if r != L-1 else e+L-1
            return 2*e+L+1
        if t not in (e-3*L, e-3*L+1):
            return 2*e
        return None
    assert t == 2*L
    if r not in (L-3, L-2, L-1):
        return 4*e
    if r-s >= 2:
        return 4*e+L+s
    if r == s and r in (L-3, L-1):
        return None
    return {
        (L-3, L-4): L*e+2*e-2*L,
        (L-2, L-3): L*e+2*e-L,
        (L-1, L-2): 4*L*e+2*e,
        (L-2, L-2): 4*L*e+2*L,
    }[(r, s)]


def Q_witness(L, r, s):
    e = L*L
    if r not in (1, L-2, L-1):
        return 3*e
    if r-s >= 2:
        return 3*e+L+s
    if (r, s) in ((1, 1), (L-2, L-2)):
        return None
    if (r, s) == (L-2, L-3):
        return 3*L*e+2*e-L
    assert (r, s) in ((L-1, L-2), (L-1, L-1))
    return 3*L*e+2*L


def regression(maxL=25):
    negatives = 0
    for L in range(8, maxL+1):
        e = L*L
        P_good = []
        Q_good = []
        for r in range(1, L):
            for s in range(1, r+1):
                for t in range(2*L, e-3*L+r+1):
                    m = P_witness(L, r, s, t)
                    if m is None:
                        P_good.append((r, s, t))
                    else:
                        b = coefficient(L, r, s, t, t+L)
                        assert b(L*m) == -1, ('P', L, r, s, t, m, b(L*m))
                        negatives += 1
                m = Q_witness(L, r, s)
                if m is None:
                    Q_good.append((r, s))
                else:
                    b = coefficient(L, r, s, 2*L, e-2*L+r)
                    assert b(L*m) == -1, ('Q', L, r, s, m, b(L*m))
                    negatives += 1
        expected_P = [(r, 1, e-3*L+u) for r in (1, 2) for u in (0, 1)]
        expected_P += [(L-3, L-3, 2*L), (L-1, L-1, 2*L)]
        assert sorted(P_good) == sorted(expected_P), (L, P_good)
        assert Q_good == [(1, 1), (L-2, L-2)]
    return negatives


if __name__ == '__main__':
    rows, comparisons, max_constant = symbolic_delayed_rows()
    for family, R, S, m, values in rows:
        print('Exact row', family, R, S, 'm=', m,
              'coefficients=', [v for _, _, v in values])
    print('All-radix comparisons:', comparisons,
          'largest possible integer-root divisor:', max_constant)
    descriptions, transitions = symbolic_cones()
    print('Positive cones:', descriptions)
    print('All-radix symbolic transitions:', transitions)
    print('Bounded analytic-case regression L=8..25:', regression(), 'negative witnesses')
    print('PASS. Eight exact left-extra families; reversal gives the right-extra families.')
