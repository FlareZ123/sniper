#!/usr/bin/env python3
"""Independent exact-arithmetic checks for the Pell/conjugate-orbit bound.

This is a finite regression, not a proof of the all-exponent inequalities.
"""
from collections import defaultdict
from math import isqrt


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
    # -conjugate(alpha)*epsilon^n, then compare with the claimed t^2,v^2.
    a_n, b_n = 3, 1
    for n in range(1, 80):
        for t in range(5, 22):
            for v in range(t - 4):
                x, y = 4*t*t - 5, (3*t*t + v*v - 5)//2
                xu, yu = a_n*x + 8*b_n*y, a_n*y + b_n*x
                tu_num = xu + 5
                vu_num = 2*yu - 3*(tu_num//4) + 5 if tu_num % 4 == 0 else None
                A, C = a_n, b_n
                tu_formula = (A + 3*C)*t*t + C*v*v - 5*(A + 4*C - 1)//4
                vu_formula = -C*t*t + (A - 3*C)*v*v + 5*(4*C - A + 1)//4
                assert tu_num % 4 == 0 and vu_num is not None
                assert tu_num//4 == tu_formula and vu_num == vu_formula

                xc, yc = -a_n*x + 8*b_n*y, a_n*y - b_n*x
                tc_num = xc + 5
                assert tc_num % 4 == 0
                tc2 = tc_num//4
                vc2 = 2*yc - 3*tc2 + 5
                tc_formula = (-A + 3*C)*t*t + C*v*v + 5*(A - 4*C + 1)//4
                vc_formula = (6*A - 17*C)*t*t + (A - 3*C)*v*v + 5*(20*C - 7*A + 1)//4
                assert tc2 == tc_formula and vc2 == vc_formula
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


def main():
    for n in range(500):
        assert 24*B(n) == (n*n + 5*n + 5)**2 - 1
    check_coordinate_transforms()
    check_symbolic_inequality_prefix()
    levels, comparisons = check_exhaustive_pairs()
    check_ideal_counts()
    assert coords(0, 12)[0] == 1821
    print(f"PASS: identities; 79 same/conjugate unit transforms; "
          f"{levels} levels; {comparisons} exact same-level comparisons; ideal counts")


if __name__ == "__main__":
    main()
