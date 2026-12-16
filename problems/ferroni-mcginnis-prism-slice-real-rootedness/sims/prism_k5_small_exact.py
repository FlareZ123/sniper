#!/usr/bin/env python3
"""Exact small-dimension and endpoint-bound checks for the k=5 prism-slice proof.

Requires SymPy. All polynomial/root-count and rational-inequality checks are exact.
"""
from fractions import Fraction as F
from math import comb
from sympy import Poly, symbols, oo

T = symbols("t")


def conv(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i + j] += x * y
    return out


def section(a, j, n):
    p = [1]
    for _ in range(n):
        p = conv(p, [1] * a)
    return ([0] * j + p)[::a]


def add_scaled(dst, src, scale):
    if len(dst) < len(src):
        dst.extend([0] * (len(src) - len(dst)))
    for i, value in enumerate(src):
        dst[i] += scale * value


def hstar_coefficients(n, n1, n2, n3, n4):
    """Formula (1), with n5=n-n1-n2-n3-n4 denoting capacities >=5."""
    keys = [(5, 0), (4, 1), (3, 1), (2, 1), (1, 1),
            (3, 2), (2, 2), (1, 2), (2, 3), (1, 3), (1, 4)]
    sections = {key: section(*key, n) for key in keys}
    h = sections[(5, 0)][:]
    terms = [
        ((4, 1), -n1), ((3, 1), -n2), ((2, 1), -n3), ((1, 1), -n4),
        ((3, 2), comb(n1, 2)), ((2, 2), n1 * n2),
        ((1, 2), comb(n2, 2) + n1 * n3),
        ((2, 3), -comb(n1, 3)), ((1, 3), -comb(n1, 2) * n2),
        ((1, 4), comb(n1, 4)),
    ]
    for key, coefficient in terms:
        add_scaled(h, sections[key], coefficient)
    while len(h) > 1 and h[-1] == 0:
        h.pop()
    return h


def ehrhart_count(capacities, dilation):
    target = 5 * dilation
    dp = [0] * (target + 1)
    dp[0] = 1
    for capacity in capacities:
        nxt = [0] * (target + 1)
        for total, count in enumerate(dp):
            if count:
                for x in range(min(dilation * capacity, target - total) + 1):
                    nxt[total + x] += count
        dp = nxt
    return dp[target]


def check_small_dimensions():
    totals = {}
    checked = 0
    for n in range(2, 10):
        profiles = 0
        for n1 in range(n + 1):
            for n2 in range(n - n1 + 1):
                for n3 in range(n - n1 - n2 + 1):
                    for n4 in range(n - n1 - n2 - n3 + 1):
                        n5 = n - n1 - n2 - n3 - n4
                        # For n>=2, any n5>0 already makes sum(c_i)>=6.
                        if n1 + 2*n2 + 3*n3 + 4*n4 + 5*n5 <= 5:
                            continue
                        profile = (n1, n2, n3, n4, n5)
                        h = hstar_coefficients(n, n1, n2, n3, n4)
                        polynomial = Poly.from_list(list(reversed(h)), gens=T, domain="QQ")
                        degree = polynomial.degree()
                        if degree > 0:
                            _, factors = polynomial.sqf_list()
                            negative = positive = 0
                            has_zero = False
                            for factor, multiplicity in factors:
                                negative += multiplicity * factor.count_roots(-oo, 0)
                                positive += multiplicity * factor.count_roots(0, oo)
                                has_zero |= factor.eval(0) == 0
                                assert multiplicity == 1, (n, profile, factor, multiplicity)
                            assert negative == degree and positive == 0 and not has_zero, (n, profile, h)
                        capacities = [1]*n1 + [2]*n2 + [3]*n3 + [4]*n4 + [5]*n5
                        d = len(h) - 1
                        ehr = [ehrhart_count(capacities, m) for m in range(d + 1)]
                        reconstructed = [
                            sum((-1)**i * comb(n, i) * ehr[j-i] for i in range(j+1))
                            for j in range(d + 1)
                        ]
                        assert reconstructed == h, (n, profile, h, reconstructed)
                        profiles += 1
                        checked += 1
        totals[n] = profiles
    assert checked == 1983 and totals == {
        2: 9, 3: 31, 4: 68, 5: 125, 6: 210, 7: 330, 8: 495, 9: 715
    }, totals
    return totals


def check_small_u_ratio():
    """Prove R_a(u) <= 1-0.39u <= exp(-0.39u) on the small-u intervals.

    Put v=u^(1/a). The lower denominator and upper numerator use
    cos(pi/5)>0.809 and sqrt(2)<1.415. Each quotient polynomial is
    checked by an exact Sturm count on [0,lo_a].
    """
    v = symbols("v")
    lows = {4: F(56,100), 3: F(46,100), 2: F(31,100), 1: F(1,10)}
    checked = {}
    from sympy import Rational, Poly as SymPoly
    for a in (4, 3, 2, 1):
        u = v**a
        denominator_lower = {
            4: 1 - F(1415,1000)*v**5 + v**10,
            3: 1 - v**5 + v**10,
            2: 1 + v**10,
            1: (1 + v**5)**2,
        }[a]
        numerator_upper = 1 - F(1618,1000)*u + u**2
        expression = (1 - F(39,100)*u)**2 * denominator_lower - numerator_upper
        expr = expression.xreplace({
            F(1415,1000): Rational(1415,1000),
            F(1618,1000): Rational(1618,1000),
            F(39,100): Rational(39,100),
        })
        p = SymPoly(expr.expand(), v, domain="QQ")
        q = SymPoly((p.as_expr() / v**a).expand(), v, domain="QQ")
        lo = Rational(lows[a].numerator, lows[a].denominator)
        assert q.eval(0) > 0 and q.eval(lo) > 0
        assert q.count_roots(0, lo) == 0, (a, q)
        checked[a] = q.degree()
    return checked


def check_base_root_filter_error():
    # phi'(u) < 0.589/0.848 < 0.695 on 0<=u<=0.1, and pi>3.14.
    assert F(589,848) < F(695,1000)
    assert F(9,2) * F(695,1000) < F(314,100)
    # exp(4.68) > (1+4.68/64)^64 > 80.
    assert (1 + F(468,100)/64)**64 > 80
    # For 0.1<=u<=1, the two nondominant ratios are <0.91 and <0.84.
    assert 1 - F(2236,1000)*F(10,121) < F(91,100)**2
    assert 1 - F(3618,1000)*F(10,121) < F(84,100)**2
    assert F(2,5)*F(91,100)**256 + F(1,5)*F(84,100)**256 < F(1,100000)
    return True


if __name__ == "__main__":
    totals = check_small_dimensions()
    small_u = check_small_u_ratio()
    check_base_root_filter_error()
    print("PASS: exact Sturm + bounded-composition reconstruction for 1,983 profiles:", totals)
    print("PASS: four exact small-u Sturm certificates, quotient degrees:", small_u)
    print("PASS: rational base-root-filter error bounds (<0.0075 small-u; <1e-5 otherwise).")
