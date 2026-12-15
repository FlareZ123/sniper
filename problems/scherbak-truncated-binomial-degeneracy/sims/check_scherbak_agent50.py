"""Independent exact audit of the Director's Scherbak companion theorems.

Standard-library only. Small-rank Wronskians are expanded directly from
disjoint degree blocks and checked by polynomial gcd over Q; this does not
use the manuscript's interpolation/discriminant criterion.
"""
from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial, gcd, isqrt


def trim(p):
    p = list(p)
    while p and p[-1] == 0:
        p.pop()
    return p


def derivative(p):
    return trim([i * p[i] for i in range(1, len(p))])


def poly_remainder(a, b):
    a = [Fraction(x) for x in trim(a)]
    b = [Fraction(x) for x in trim(b)]
    if not b:
        raise ZeroDivisionError
    while a and len(a) >= len(b):
        c = a[-1] / b[-1]
        shift = len(a) - len(b)
        for j, x in enumerate(b):
            a[shift + j] -= c * x
        while a and a[-1] == 0:
            a.pop()
    return a


def polynomial_gcd_degree(a, b):
    a = [Fraction(x) for x in trim(a)]
    b = [Fraction(x) for x in trim(b)]
    while b:
        a, b = b, poly_remainder(a, b)
    return len(a) - 1


def vandermonde(xs):
    value = 1
    for i in range(len(xs)):
        for j in range(i + 1, len(xs)):
            value *= xs[j] - xs[i]
    return value


def exact_residual(d, nodes):
    """Compute Wronskian / prescribed x-power by block expansion."""
    k = len(nodes)
    blocks = [range(0, nodes[0] + 1)] + [
        range(nodes[i - 1] + 1, nodes[i] + 1) for i in range(1, k)
    ]
    polynomial = []
    for exponents in product(*blocks):
        coefficient = vandermonde(exponents)
        for exponent in exponents:
            coefficient *= comb(d, exponent)
        degree = sum(exponents) - k * (k - 1) // 2
        if len(polynomial) <= degree:
            polynomial.extend([0] * (degree + 1 - len(polynomial)))
        polynomial[degree] += coefficient
    polynomial = trim(polynomial)
    prescribed = sum(nodes[i] - i for i in range(k - 1))
    assert all(c == 0 for c in polynomial[:prescribed])
    residual = trim(polynomial[prescribed:])
    assert residual and sum(c * (-1) ** i for i, c in enumerate(residual)) != 0
    return residual


def direct_flag_degenerate(d, nodes):
    for k in range(2, len(nodes) + 1):
        residual = exact_residual(d, nodes[:k])
        previous = exact_residual(d, nodes[:k - 1])
        multiple = polynomial_gcd_degree(residual, derivative(residual)) >= 1
        shared_with_previous = polynomial_gcd_degree(residual, previous) >= 1
        assert multiple == shared_with_previous, (d, nodes, k)
        if shared_with_previous:
            return True
    return False


def quadratic_bad(d, u, v):
    r = v - u - 1
    ell_max = d - v - 1
    D = d - u
    if r < 3:
        return False
    numerator = r * r * (D - r - 1)
    denominator = r * r + 4 * D
    return numerator % denominator == 0 and 1 <= numerator // denominator <= ell_max


def divisor_bad(d):
    bad = set()
    for r in range(3, d - 2):
        K = r * r * (r + 2) ** 2
        for h in range(1, isqrt(K) + 1):
            if K % h:
                continue
            divisors = {h, K // h} if h * h != K else {h}
            for divisor in divisors:
                if not (1 <= divisor <= r * r - 4):
                    continue
                if (r * r - divisor) % 4:
                    continue
                ell = (r * r - divisor) // 4
                D, rem = divmod(K // divisor - r * r, 4)
                if rem or not (r + ell + 2 <= D <= d):
                    continue
                holes = (d - D, d - D + r + 1)
                assert holes not in bad
                bad.add(holes)
    return bad


def formula_bad_set(d):
    return {(u, v) for u, v in combinations(range(d), 2)
            if quadratic_bad(d, u, v)}


def ceil_cube_root(g):
    s = 2
    while s ** 3 < g:
        s += 1
    return s


def audit_cubic_gap(g):
    s = ceil_cube_root(g)
    r, ell = 2 * s, s * (s - 1)
    k = s * s + s
    d0 = s ** 3 + s * s + s
    N0 = d0 - g
    delta = d0 - k
    A, B = k + 1, k - r
    assert (s - 1) ** 3 < g <= s ** 3
    assert N0 - k == s ** 3 - g >= 0
    assert N0 <= 4 * s * s - 2 * s
    assert A + B - 1 == 2 * s * s
    assert A * B == s * (s ** 3 - 1)
    assert delta == s ** 3
    assert (A + B - 1) ** 2 * (delta - 1) == 4 * A * B * delta
    assert Fraction(A + B - 1, delta) == Fraction(2, s)
    assert Fraction(A * B, delta * (delta - 1)) == Fraction(1, s * s)
    prefix = list(range(1, r + 1)) + list(range(r + 2, k + 2))
    appended = list(range(k + 2, N0 + 2))
    nodes = prefix + appended
    assert len(nodes) == N0 and len(set(nodes)) == N0 and max(nodes) < d0
    assert 0 not in nodes and r + 1 not in nodes
    for q in (0, 1, 2, 7, 31):
        lifted = list(range(q)) + [m + q for m in nodes]
        assert len(lifted) == N0 + q and max(lifted) < d0 + q
        assert (d0 + q) - (N0 + q) == g



def coprime_ratio_family(d):
    """Produce explicit defect-two flags from coprime odd ratios a/b."""
    assert d >= 256
    a_max = isqrt(isqrt(d)) // 2
    holes_seen = set()
    for a in range(9, a_max + 1, 2):
        T = isqrt(d) // (2 * a)
        for b in range((a + 2) // 3, 2 * a // 3 + 1):
            if b % 2 == 0 or gcd(a, b) != 1:
                continue
            t0 = (-pow(a, -1, b)) % b
            if t0 == 0:
                t0 = b
            assert T >= 2 * b
            for t in range(t0, T + 1, b):
                r = 2 * a * t
                ell = a * (a - b) * t * t
                h = 4 * a * b * t * t
                K = r * r * (r + 2) ** 2
                Dnum = a * (a * (a - b) * t * t + 2 * a * t + 1)
                assert Dnum % b == 0
                D = Dnum // b
                assert h <= r * r - 4 and (r * r - h) % 4 == 0
                assert K % h == 0
                assert (K // h - r * r) % 4 == 0
                assert D == (K // h - r * r) // 4
                assert D >= r + ell + 2 and D <= d
                assert r * r * (D - r - 1) == ell * (r * r + 4 * D)
                holes = (d - D, d - D + r + 1)
                assert 0 <= holes[0] < holes[1] < d
                assert holes not in holes_seen
                holes_seen.add(holes)
    return len(holes_seen)



def tau_k(n, k):
    value = 1
    p = 2
    while p * p <= n:
        if n % p == 0:
            exponent = 0
            while n % p == 0:
                n //= p
                exponent += 1
            value *= comb(exponent + k - 1, k - 1)
        p += 1
    if n > 1:
        value *= k
    return value


def coprime_pair_count(X):
    count = 0
    for a in range(X, 2 * X):
        if a % 2 == 0:
            continue
        for b in range((a + 2) // 3, 2 * a // 3 + 1):
            if b % 2 and gcd(a, b) == 1:
                count += 1
    return count


def main():
    # Direct Wronskian expansion and Q[x] gcd, independent of the formula.
    for d in range(4, 10):
        direct, criterion = set(), set()
        for nodes in combinations(range(d), d - 2):
            holes = tuple(sorted(set(range(d)) - set(nodes)))
            if direct_flag_degenerate(d, nodes):
                direct.add(holes)
            if quadratic_bad(d, *holes):
                criterion.add(holes)
        assert direct == criterion, (d, direct, criterion)
        print(f"direct Wronskian audit d={d}: {comb(d, 2)} flags, {len(direct)} degenerate")

    # Three exact descriptions: hole equation, divisor formula, and direct
    # Wronskian expansion for the small cases above.
    previous = 0
    for d in range(4, 101):
        criterion = formula_bad_set(d)
        divisors = divisor_bad(d)
        assert criterion == divisors, (d, criterion, divisors)
        assert len(criterion) >= previous
        previous = len(criterion)
    print("hole/run/divisor bijection and monotonicity: d=4..100 PASS")
    print("published exact counts d=8,10,20,40,60:",
          [len(formula_bad_set(d)) for d in (8, 10, 20, 40, 60)])

    for g in range(2, 10_001):
        audit_cubic_gap(g)
    print("uniform cubic-gap construction and five derivative lifts: g=2..10000 PASS")

    # Exact q-th derivative identity for shifted truncated binomials.
    for d in range(2, 80):
        for q in range(0, 25):
            scale = factorial(d + q) // factorial(d)
            for j in range(0, d):
                left = comb(d + q, j + q) * (factorial(j + q) // factorial(j))
                right = scale * comb(d, j)
                assert left == right, (d, q, j, left, right)
    print("exact binomial derivative-lift identity: d<80, q<25 PASS")

    # Multiplicative-function inequalities behind the O(d log^8 d) bound.
    for n in range(1, 10_001):
        assert tau_k(n * n, 2) <= tau_k(n, 3)
        assert tau_k(n, 3) ** 2 <= tau_k(n, 9)
    for a in range(1, 101):
        for b in range(1, 101):
            assert tau_k(a * b, 3) <= tau_k(a, 3) * tau_k(b, 3)
    print("tau_2(n^2)<=tau_3(n), tau_3(n)^2<=tau_9(n), submultiplicativity: PASS")
    for X in (100, 300, 1000):
        pairs = coprime_pair_count(X)
        assert pairs > X * X // 10
    print("coprime odd-pair density regression: X=100,300,1000 PASS")

    for d in (256, 10_000, 1_000_000, 100_000_000, 10_000_000_000):
        count = squarefree_ratio_family(d)
        print(f"coprime-ratio divisor family d={d}: {count} distinct valid flags")


if __name__ == "__main__":
    main()
