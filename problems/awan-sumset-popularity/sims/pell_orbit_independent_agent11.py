#!/usr/bin/env python3
"""Independent exact-arithmetic checks for the Pell/conjugate-orbit bound.

This is a finite regression, not a proof of the all-exponent inequalities.
"""
from collections import defaultdict
from fractions import Fraction
from math import gcd


def B(n):
    return (n + 1) * (n + 2) * (n + 3) * (n + 4) // 24


def coords(a, b):
    assert 0 <= a <= b
    t, v = a + b + 5, b - a
    x = 4 * t * t - 5
    y_num = 3 * t * t + v * v - 5
    assert y_num % 2 == 0
    y = y_num // 2
    d = B(a) + B(b)
    assert 24 * d == (a*a + 5*a + 5)**2 + (b*b + 5*b + 5)**2 - 2
    assert x*x - 8*y*y == -(384*d + 7)
    assert x % 8 in (3, 7)
    assert t >= 5 and 0 <= v <= t - 5
    return d, t, v, x, y


def same_unit_quotient(x1, y1, x2, y2):
    n = x1*x1 - 8*y1*y1
    assert n < 0
    qx, qy = x2*x1 - 8*y2*y1, y2*x1 - x2*y1
    if qx % n or qy % n:
        return False
    a, b = qx//n, qy//n
    return a*a - 8*b*b == 1 and a > 0


def conjugate_unit_quotient(x1, y1, x2, y2):
    n = -(x1*x1 - 8*y1*y1)
    qx, qy = x2*x1 + 8*y2*y1, x2*y1 + y2*x1
    if qx % n or qy % n:
        return False
    a, b = qx//n, qy//n
    return a*a - 8*b*b == 1 and a > 0


def factor(n):
    out, p = {}, 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def pell_ideal_count(n):
    assert n > 0 and n % 2 == 1
    count = 1
    for p, e in factor(n).items():
        if p % 8 in (3, 5):
            if e % 2:
                return 0
        else:
            assert p % 8 in (1, 7)
            count *= e + 1
    return count


def check_coordinate_transforms():
    # Independently multiply alpha=X+Y*sqrt(8) by epsilon^n and
    # -conjugate(alpha)*epsilon^n, then compare with the claimed formulas.
    a_n, b_n = 3, 1
    for n in range(1, 80):
        for t in range(5, 22):
            for v in range(t - 4):
                if (t - v) % 2 == 0:
                    continue
                x, y = 4*t*t - 5, (3*t*t + v*v - 5)//2
                A, C = a_n, b_n
                if n % 2:
                    assert (A*x + 8*C*y) % 8 not in (3, 7)
                else:
                    xu, yu = A*x + 8*C*y, A*y + C*x
                    tu2 = Fraction(xu + 5, 4)
                    vu2 = Fraction(2*yu, 1) - 3*tu2 + 5
                    tu_formula = Fraction((A + 3*C)*t*t + C*v*v, 1) - Fraction(5*(A + 4*C - 1), 4)
                    vu_formula = Fraction(-C*t*t + (A - 3*C)*v*v, 1) + Fraction(5*(4*C - A + 1), 4)
                    assert tu2 == tu_formula and vu2 == vu_formula

                xc, yc = -A*x + 8*C*y, A*y - C*x
                tc2 = Fraction(xc + 5, 4)
                vc2 = Fraction(2*yc, 1) - 3*tc2 + 5
                tc_formula = Fraction((-A + 3*C)*t*t + C*v*v, 1) + Fraction(5*(A - 4*C + 1), 4)
                vc_formula = Fraction((6*A - 17*C)*t*t + (A - 3*C)*v*v, 1) + Fraction(5*(20*C - 7*A + 1), 4)
                assert tc2 == tc_formula and vc2 == vc_formula
                if n == 1:
                    assert tc2 == v*v and vc2 == t*t
                elif n == 2:
                    assert (tc2 * 2).denominator == 1 and (tc2 * 2).numerator % 2 == 1
                elif n >= 3:
                    assert vc2 < 0
        a_n, b_n = 3*a_n + 8*b_n, a_n + 3*b_n


def check_symbolic_inequality_prefix():
    # Exact checks of the all-n bounds used after n>=3; the proof itself
    # uses monotonicity of A/B and the n=3 bound 99/35 < 17/6.
    A, C = 99, 35
    assert A*A - 8*C*C == 1 and 6*A - 17*C < 0 and A - 3*C < 0
    for _ in range(1000):
        assert A*A - 8*C*C == 1
        assert A*C > 0
        assert 1600*C - 565*A - 5 > 0
        A, C = 3*A + 8*C, A + 3*C


def check_exhaustive_pairs(limit=200):
    by_d = defaultdict(list)
    for a in range(limit + 1):
        for b in range(a, limit + 1):
            d, t, v, x, y = coords(a, b)
            by_d[d].append((a, b, x, y))
    comparisons = 0
    for rows in by_d.values():
        for i in range(len(rows)):
            for j in range(i):
                comparisons += 1
                _, _, x1, y1 = rows[j]
                _, _, x2, y2 = rows[i]
                assert not same_unit_quotient(x1, y1, x2, y2)
                assert not same_unit_quotient(x2, y2, x1, y1)
                assert not conjugate_unit_quotient(x1, y1, x2, y2)
                assert not conjugate_unit_quotient(x2, y2, x1, y1)
    return len(by_d), comparisons


def check_ideal_counts():
    n = 699271
    assert n % 8 == 7 and pell_ideal_count(n) == 2
    assert factor(n) == {699271: 1}
    assert pell_ideal_count(175) == 2
    assert pell_ideal_count(35) == 0
    for d in (7, 12, 17, 22):
        n = 384*d + 7
        assert factor(n).get(5) == 1 and pell_ideal_count(n) == 0
    assert factor(21853) == {13: 1, 41: 2}
    assert pell_ideal_count(699271)//2 == 1


def check_inert_prime_pinning(limit=80):
    # If an inert prime p divides 384D+7, the Pell norm forces
    # p|(2a+5)(2b+5), pinning an index to n=(p-5)/2 mod p.
    by_level = defaultdict(list)
    for h in range(limit + 1):
        for a in range(h + 1):
            for b in range(a, h + 1):
                d = B(a) + B(b)
                by_level[(h, d)].append((a, b))
    checked = 0
    for (h, d), pairs in by_level.items():
        n = 384*d + 7
        inert_product = 1
        gaussian_product = 1
        for gp, ge in factor(12*d + 1).items():
            if gp % 4 == 3:
                assert ge % 2 == 0
                gaussian_product *= gp ** (ge//2)
        assert gcd(gaussian_product, inert_product) == 1
        prime_powers = []
        for p, exponent in factor(n).items():
            if p % 8 not in (3, 5):
                continue
            if p == 5:
                assert exponent == 2
                q = 5
                assert all(a % 5 == 0 and b % 5 == 0 for a, b in pairs)
            else:
                assert pow(5, (p - 1)//2, p) == 1
                assert exponent % 2 == 0
                q = p ** (exponent//2)
            inert_product *= q
            prime_powers.append((p, q))
            candidates = [i for i in range(h + 1) if (2*i + 5) % q == 0]
            r = (q - 5) // 2
            expected = 0 if h < r else 1 + (h - r) // q
            assert len(candidates) == expected
            for a, b in pairs:
                assert a in candidates or b in candidates
            assert len(pairs) <= len(candidates)
            if 3*q > 2*h + 5:
                assert len(candidates) <= 1
            if q > 2*h + 5:
                assert not pairs
            checked += 1
        assert inert_product <= (2*h + 5)**2
        assert n % (inert_product*inert_product) == 0
        assert all(r % 8 not in (3, 5) for r in factor(n // (inert_product*inert_product)))
        for a, b in pairs:
            u, v = 2*a + 5, 2*b + 5
            assert (u*u - 5) % gaussian_product == 0
            assert (v*v - 5) % gaussian_product == 0
            assert (u*v) % inert_product == 0
            found_partition = False
            for mask in range(1 << len(prime_powers)):
                left = 1
                for i, (p, q) in enumerate(prime_powers):
                    if p == 5 or (mask >> i) & 1:
                        left *= q
                right = inert_product // left
                if u % left == 0 and v % right == 0 and (v*v - 5) % (gaussian_product*left) == 0 and (u*u - 5) % (gaussian_product*right) == 0:
                    found_partition = True
                    break
            assert found_partition
        far_pairs = [(a, b) for a, b in pairs if a >= (h + 99)//100 and a + b > h]
        assert len(far_pairs) <= far_pair_capacity(inert_product, h)
    assert factor(384*40 + 7).get(11) == 2
    assert (1, 3) in by_level[(5, 40)] and len(by_level[(5, 40)]) == 1
    assert factor(384*1855 + 7).get(29) == 2
    assert (3, 12) in by_level[(12, 1855)] and len(by_level[(12, 1855)]) == 1
    assert far_pair_capacity_sqrt([(11, 11), (29, 29)], 12) == 1
    assert [(a, b) for a, b in by_level[(45, 213696)] if a >= (45 + 99)//100 and a + b > 45] == [(12, 45)]
    assert factor(12*213696 + 1) == {11: 2, 21193: 1}
    assert factor(384*213696 + 7) == {7: 2, 19: 2, 4639: 1}
    assert far_pair_capacity_sqrt([(19, 19)], 45, 11) == 1
    assert [(a, b) for a, b in by_level[(78, 1960936)] if a >= (78 + 99)//100 and a + b > 78] == [(45, 78)]
    assert far_pair_capacity_sqrt([(19, 19)], 78, 11) == 1
    return checked


def check_inert_valuation_lifting():
    # For inert p, p^e | X^2-8Y^2 forces p^ceil(e/2) | X,Y.
    for p in (3, 5, 11, 13):
        for e in range(1, 5):
            modulus = p**e
            forced = p**((e + 1)//2)
            for x in range(-100, 101):
                for y in range(-100, 101):
                    if (x*x - 8*y*y) % modulus == 0:
                        assert x % forced == 0 and y % forced == 0


def far_pair_capacity(q, h):
    # Count odd U,V corresponding to a>=ceil(h/100), a+b>h,
    # 0<=a<=b<=h, and q | U*V, where U=2a+5, V=2b+5.
    lower_a = (h + 99)//100
    upper = 2*h + 5
    total = 0
    for u in range(2*lower_a + 5, upper + 1, 2):
        lower_v = max(u, 2*h + 12 - u)
        m = q // gcd(q, u)
        lo = (lower_v + m - 1)//m
        hi = upper//m
        if lo % 2 == 0:
            lo += 1
        if hi % 2 == 0:
            hi -= 1
        if lo <= hi:
            total += (hi - lo)//2 + 1
    return total


def far_pair_capacity_sqrt(prime_powers, h, gaussian_product=1):
    lower_a = (h + 99)//100
    upper = 2*h + 5
    q_total = 1
    for p, q in prime_powers:
        q_total *= q
    count = 0
    for u in range(2*lower_a + 5, upper + 1, 2):
        for v in range(max(u, 2*h + 12 - u), upper + 1, 2):
            for mask in range(1 << len(prime_powers)):
                left = 1
                for i, (p, q) in enumerate(prime_powers):
                    if p == 5 or (mask >> i) & 1:
                        left *= q
                right = q_total // left
                if u % left == 0 and v % right == 0 and (v*v - 5) % (gaussian_product*left) == 0 and (u*u - 5) % (gaussian_product*right) == 0:
                    count += 1
                    break
    return count


def main():
    for n in range(500):
        assert 24*B(n) == (n*n + 5*n + 5)**2 - 1
    check_coordinate_transforms()
    check_symbolic_inequality_prefix()
    levels, comparisons = check_exhaustive_pairs()
    check_ideal_counts()
    check_inert_valuation_lifting()
    pinned = check_inert_prime_pinning()
    assert coords(0, 12)[0] == 1821
    print(f"PASS: identities; 79 same/conjugate unit transforms; "
          f"{levels} levels; {comparisons} exact same-level comparisons; ideal counts; "
          f"{pinned} inert-prime pinning checks and valuation lifting")


if __name__ == "__main__":
    main()
