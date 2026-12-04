#!/usr/bin/env python3
"""Exact certificates for the four minimum-degree c=6 sparse masks.

No package dependencies.  The principal checks are symbolic in the radix L:
(1) all three delayed rejection rows, by integer-polynomial exponents and the
rational-root theorem; (2) the new three-generator section-cone identities.
The final bounded parameter census is a regression of the analytic case split,
not the proof of its all-radix completeness.
"""

from collections import defaultdict
from functools import lru_cache
from math import comb, isqrt


def ep(*a):
    a = tuple(a)
    while a and not a[-1]:
        a = a[:-1]
    return a


def ea(a, b):
    return ep(*( (a[i] if i < len(a) else 0) +
                 (b[i] if i < len(b) else 0)
                 for i in range(max(len(a), len(b))) ))


def en(a):
    return ep(*(-v for v in a))


def ev(a, L):
    v = 0
    for c in reversed(a):
        v = v * L + c
    return v


def clean(p):
    return {e: c for e, c in p.items() if c}


def add(*polys):
    out = defaultdict(int)
    for p in polys:
        for e, c in p.items():
            out[e] += c
    return clean(out)


def scale(p, c):
    return clean({e: c * v for e, v in p.items()})


def shift(p, e):
    return {ea(k, e): v for k, v in p.items()}


def mul(p, q):
    out = defaultdict(int)
    for a, ca in p.items():
        for b, cb in q.items():
            out[ea(a, b)] += ca * cb
    return clean(out)


def mon(e, c=1):
    return {ep(*e): c}


def polynomial(*terms):
    return add(*(mon(e, c) for e, c in terms))


def dilate(p, k):
    """Substitute z -> z^(L^k), while exponents remain polynomials in L."""
    return {ep(*((0,) * k + e)): c for e, c in p.items()}


def positive_on_integer_radices(a, first=7):
    """A sufficient exact proof: coefficients after L=first+y are >=0."""
    cs = [sum(a[i] * comb(i, j) * first ** (i-j)
              for i in range(j, len(a))) for j in range(len(a))]
    assert cs and cs[0] > 0 and min(cs) >= 0, (a, cs)


def nonzero_at_every_integer_radix(a, first=7):
    """After removing powers of L, an integer root divides the constant."""
    assert a
    lead = next(c for c in a if c)
    divisors = set()
    for d in range(1, isqrt(abs(lead)) + 1):
        if lead % d == 0:
            divisors.update((d, abs(lead) // d))
    for L in divisors:
        if L >= first:
            assert ev(a, L) != 0, (a, L)
    return abs(lead)


def symbolic_delayed_rejections():
    # r=L-R, s=L-S.  Every monomial exponent is an exact integer polynomial.
    cases = [
        (2, 3, ep(0, -1, 2, 1), [0, 0, 0, 1, 0, 0]),
        (1, 2, ep(0, 1, 1, 1), [1, 0, 0, 2, 0, 0]),
        (1, 1, ep(0, 2, 0, 3), [0, 0, 0, 1, 0, 0]),
    ]
    offsets = [ep(), ep(1), ep(2), ep(0, 1), ep(-1, 2), ep(0, 2)]
    checks = 0
    largest_root_divisor = 0
    rows = []
    for R, S, m, expected in cases:
        U = polynomial(
            ((), 1), ((0, 1), 1), ((0, 2), 1), ((0, 0, 1), -1),
            ((0, -1, 2), 1), ((0, 0, 2), 1),
            ((-R, 0, 1), 1), ((-S, 1, 1), 1),
        )
        product = mul(mul(U, dilate(U, 1)), dilate(U, 2))
        values = []
        for off in offsets:
            target = ea(m, en(off))
            positive_on_integer_radices(ea(ep(0, 0, 0, 0, 1), en(target)))
            total = 0
            for exponent, coefficient in product.items():
                diff = ea(exponent, en(target))
                if not diff:
                    total += coefficient
                else:
                    largest_root_divisor = max(
                        largest_root_divisor, nonzero_at_every_integer_radix(diff))
                    checks += 1
            values.append(total)
        assert values == expected, (R, S, values)
        assert sum(values[:3]) - values[3] + sum(values[4:]) == -1
        rows.append((R, S, values))
    return rows, checks, largest_root_divisor


def symbolic_sections(p):
    """All exponents have constant term between -3 and 4.

    A negative constant gives the symbolic digit L+constant; nonnegative
    constants give that digit.  Formulae are added if digit labels coincide
    at an actual small radix (notably 4=L-3 at L=7).
    """
    out = defaultdict(lambda: defaultdict(int))
    for exponent, coefficient in p.items():
        c = exponent[0] if exponent else 0
        assert -3 <= c <= 4, exponent
        digit = ep(c) if c >= 0 else ep(c, 1)
        numerator = ea(exponent, en(digit))
        assert not numerator or numerator[0] == 0
        quotient = ep(*numerator[1:])
        out[digit][quotient] += coefficient
    return {d: clean(v) for d, v in out.items() if clean(v)}


def section_cone_certificate():
    # U_B; S,T are its two nonzero first sections.
    one = mon(())
    S = polynomial(((), 1), ((1,), 1), ((2,), 1), ((0, 1), -1),
                   ((-1, 2), 1), ((0, 2), 1))
    T = polynomial(((-1, 1), 1), ((0, 1), 1))
    f = polynomial(((), 1), ((1,), -1), ((2,), 1))
    fT = mul(f, T)
    assert fT == polynomial(((-1, 1), 1), ((2, 1), 1))
    Q = add(mul(f, S), shift(T, ep(1)))
    expected_Q = polynomial(((), 1), ((2,), 1), ((4,), 1),
                            ((1, 1), 2), ((2, 1), -1),
                            ((-1, 2), 1), ((2, 2), 1))
    assert Q == expected_Q
    U = add(dilate(S, 1), shift(dilate(T, 1), ep(-2, 1)))
    expected_one = {ep(): S, ep(-2, 1): T}
    expected_S = {
        ep(): Q, ep(1): S, ep(2): S,
        ep(-3, 1): shift(T, ep(2)), ep(-2, 1): fT,
        ep(-1, 1): add(shift(S, ep(1)), T),
    }
    expected_Q_sections = {
        ep(): add(S, shift(fT, ep(1))), ep(1): scale(shift(S, ep(1)), 2),
        ep(2): Q, ep(4): S, ep(-3, 1): shift(T, ep(2)),
        ep(-2, 1): T,
        ep(-1, 1): add(shift(S, ep(1)), scale(shift(T, ep(1)), 2)),
    }
    assert symbolic_sections(U) == expected_one
    assert symbolic_sections(mul(U, S)) == expected_S
    assert symbolic_sections(mul(U, Q)) == expected_Q_sections
    assert S.get(ep(), 0) == Q.get(ep(), 0) == 1
    return len(expected_one) + len(expected_S) + len(expected_Q_sections)


def digit_product_coefficient(L, r, s, t):
    e = L * L
    positive = (0, L, t, e-L+r, e+s, 2*e-L, 2*e)
    @lru_cache(None)
    def b(n):
        if n < 0:
            return 0
        if n == 0:
            return 1
        result = sum(b((n-i)//L) for i in positive if n >= i and (n-i) % L == 0)
        if n >= e and (n-e) % L == 0:
            result -= b((n-e)//L)
        return result
    return b


def exclusion_index(L, r, s, t):
    """Return m for the analytic certificate b_(L*m)=-1, or None for A/B."""
    e = L*L
    if t > 2*L:
        if t != e-2*L+r:
            return t+L
        if s != 1:
            return e+2*L
        if r not in (1, L-1):
            return 2*e
        if r == L-1:
            return 2*e+L+1
        return None
    assert t == 2*L
    if r not in (L-2, L-1):
        return 3*e
    if r-s >= 3:
        return e+r
    if r-s == 2:
        return e+L+s
    if (r, s) == (L-2, L-2):
        return None
    if (r, s) == (L-2, L-3):
        return L*e+2*e-L
    if (r, s) == (L-1, L-2):
        return L*e+e+L
    assert (r, s) == (L-1, L-1)
    return 3*L*e+2*L


def bounded_regression(max_radix=30):
    rejected = 0
    for L in range(7, max_radix+1):
        e = L*L
        survivors = []
        for r in range(1, L):
            for s in range(1, r+1):
                for t in range(2*L, e-2*L+r+1):
                    m = exclusion_index(L, r, s, t)
                    if m is None:
                        survivors.append((r, s, t))
                    else:
                        b = digit_product_coefficient(L, r, s, t)
                        assert b(L*m) == -1, (L, r, s, t, m, b(L*m))
                        rejected += 1
        assert sorted(survivors) == sorted([(1, 1, e-2*L+1), (L-2, L-2, 2*L)])
        for r, s, t in survivors:
            positives = (0, L, t, e-L+r, e+s, 2*e-L, 2*e)
            digits = [0] * (2*e+L)
            for a in positives:
                for j in range(L):
                    digits[a+j] += 1
            for j in range(L):
                digits[e+j] -= 1
            assert set(digits) <= {0, 1} and sum(digits) == 6*L and digits[-1] == 1
    return rejected


if __name__ == '__main__':
    rows, checks, bound = symbolic_delayed_rejections()
    print('All-radix delayed-rejection coefficient rows:', rows)
    print('Nonidentity exponent comparisons:', checks,
          'largest possible integer-root divisor:', bound)
    print('All-radix symbolic section-cone transitions:', section_cone_certificate())
    print('Bounded analytic-case regression, L=7..30:', bounded_regression(),
          'exact negative witnesses; two left-extra extremizers per radix')
    print('PASS. Finite prefix positivity is never used for acceptance.')
