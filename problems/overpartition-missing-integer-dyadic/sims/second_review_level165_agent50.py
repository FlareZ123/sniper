#!/usr/bin/env python3
"""Independent second-review check: direct exact t=17 norm-row/class census.

This deliberately does not import either author's checker or Agent1's code.
It independently reconstructs all proper reduced forms for every discriminant
occurring in the t=17 norm census, then Mobius-inverts the two divisors 1,17.
"""
from collections import Counter
from itertools import product
from math import comb, gcd, isqrt

T = 17
NORM = 1 << (T + 2)
PRIMES = (3, 5, 11)
SECTORS = tuple(product((1, -1), repeat=3))
DELTA = (0, 0, 0, 0, 0, 0, 1, 0)
EXPECTED = (1, 1, 1, 0, 0, 1, 0, 0)


def symbol(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def is_prime(n):
    return n >= 2 and all(n % p for p in range(2, isqrt(n) + 1))


def is_prime(n):
    return n >= 2 and all(n % p for p in range(2, isqrt(n) + 1))


def is_prime(n):
    return n >= 2 and all(n % p for p in range(2, isqrt(n) + 1))


def proper_h(m):
    # Reduced primitive positive forms [a,b,c], b^2-4ac=-m.
    count = 0
    for a in range(1, isqrt(m // 3) + 1):
        for b in range(-a, a + 1):
            n = b*b + m
            if n % (4*a):
                continue
            c = n // (4*a)
            if c < a or gcd(gcd(a, abs(b)), c) != 1:
                continue
            if (abs(b) == a or a == c) and b < 0:
                continue
            count += 1
    return count


def distinct_prime_factors(n):
    count = 0
    p = 2
    while p*p <= n:
        if n % p == 0:
            count += 1
            while n % p == 0:
                n //= p
        p += 1
    return count + int(n > 1)


def norm_census():
    values = Counter()
    prime_power_parity = Counter()
    prime_power_counts = Counter()
    new_fundamental_even_a = Counter()
    fundamental_examples = {e: [] for e in SECTORS}
    seen = {}
    for v in range(1, isqrt(NORM // 7) + 1, 2):
        vv = v*v
        for u in range(1, isqrt(NORM - 7*vv) + 1, 2):
            r = NORM - u*u
            if r % vv:
                continue
            m = r // vv
            if m < 7 or m % 8 != 7:
                continue
            if m in seen:
                raise AssertionError(("duplicate m", m, seen[m], (u, v)))
            seen[m] = (u, v)
            e = tuple(symbol(-m, p) for p in PRIMES)
            assert all(x in (-1, 1) for x in e), (m, e)
            h = proper_h(m)
            values[e] += h
            omega = distinct_prime_factors(m)
            assert (h % 2 == 1) == (omega == 1), (m, h, omega)
            if omega == 1:
                prime_power_parity[e] += 1
                prime_power_counts[e] += 1
            if m != 7 and is_prime(m):
                # Since h_m divides the prime 17 and m>7, its order is 17.
                # The row coefficient v is V_D(1), so v_D(v)=a_D.
                a_D = 0
                vv0 = v
                while vv0 % m == 0:
                    vv0 //= m
                    a_D += 1
                if a_D % 2 == 0:
                    new_fundamental_even_a[e] += 1
                    fundamental_examples[e].append((m, v, a_D))
            if m != 7 and is_prime(m):
                # Since h_m divides the prime 17 and m>7, its order is 17.
                # The row coefficient v is V_D(1), so v_D(v)=a_D.
                a_D = 0
                vv0 = v
                while vv0 % m == 0:
                    vv0 //= m
                    a_D += 1
                if a_D % 2 == 0:
                    new_fundamental_even_a[e] += 1
    cumulative = tuple(values[e] % 2 for e in SECTORS)
    pp = tuple(prime_power_parity[e] % 2 for e in SECTORS)
    sector_sums = tuple(values[e] for e in SECTORS)
    counts = tuple(prime_power_counts[e] for e in SECTORS)
    fundamental_counts = tuple(new_fundamental_even_a[e] for e in SECTORS)
    fundamental_parity = tuple(n % 2 for n in fundamental_counts)
    return len(seen), sum(values.values()), cumulative, pp, counts, fundamental_counts, fundamental_parity, sector_sums, seen



def poly_mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def t2_polynomial(N):
    factors = {
        1: [], 3: [], 5: [],
        11: [[2, 1]],
        15: [[1, 1]],
        33: [[-1, 1], [2, 1], [2, 1]],
        55: [[-1, 1], [2, 1], [2, 1], [-1, -2, 1]],
        165: [[-1, 1]] * 4 + [[1, 1]] * 2 + [[2, 1]] * 4
             + [[-3, 0, 1]] + [[-1, -2, 1]] * 2
             + [[-1, 2, 1]] + [[-1, -5, 1, 1]],
    }[N]
    out = [1]
    for f in factors:
        out = poly_mul(out, f)
    return out


def frobenius_traces_mod64(N, through=17):
    genera = {1: 0, 3: 0, 5: 0, 11: 1, 15: 1, 33: 3, 55: 5, 165: 21}
    g = genera[N]
    P = t2_polynomial(N)
    F = [0] * (2*g + 1)
    for j, coeff in enumerate(P):
        for k in range(j + 1):
            F[g + j - 2*k] += coeff * comb(j, k) * (2**k)
    assert F[-1] == 1, (N, F)
    desc = F[::-1]
    d = 2*g
    traces = [d]
    for k in range(1, through + 1):
        if k <= d:
            value = -k*desc[k] - sum(desc[j]*traces[k-j] for j in range(1, k))
        else:
            value = -sum(desc[j]*traces[k-j] for j in range(1, d+1))
        traces.append(value % 64)
    return {k: traces[k] % 64 for k in (1, through)}


def projected_sector_table_t17():
    marginals = {}
    for mask in range(8):
        subset = tuple(p for i, p in enumerate(PRIMES) if (mask >> i) & 1)
        N = 1
        for p in subset:
            N *= p
        k = 2 ** len(subset)
        tr = frobenius_traces_mod64(N)
        numerator = (2**17 - 2 + tr[1] - tr[17]) % 64
        assert numerator % k == 0, (mask, numerator, k)
        exceptional = int(mask in (0, 4))
        marginals[mask] = (numerator // k + exceptional) % 8
    result = []
    for e in SECTORS:
        positive = sum((1 << i) for i, x in enumerate(e) if x == 1)
        total = 0
        for mask in range(8):
            if mask & positive == positive:
                sign = -1 if (mask.bit_count() - positive.bit_count()) % 2 else 1
                total += sign * marginals[mask]
        result.append(total % 8)
    return tuple(result)



def prime_factors(n):
    out = []
    p = 2
    while p*p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out


def is_squarefree(n):
    return all(n % (p*p) != 0 for p in prime_factors(n))


def cumulative_for(t):
    global T, NORM
    old_t, old_norm = T, NORM
    try:
        T, NORM = t, 1 << (t + 2)
        _, _, _, parity, *_ = norm_census()
        return parity
    finally:
        T, NORM = old_t, old_norm


def exact_parity_from_cumulative(t, cumulative):
    out = [0] * 8
    for d, vec in cumulative.items():
        if t % d == 0 and is_squarefree(t // d):
            for i, bit in enumerate(vec):
                out[i] ^= bit
    return tuple(out)


def main():
    # Small exact censuses test the affine cumulative vector and the prime /
    # squarefree-composite split in Mobius inversion.
    small_cumulative = {t: cumulative_for(t) for t in (1,3,5,7,9,15,17)}
    delta = (0,0,0,0,0,0,1,0)
    E = (1,1,1,0,0,1,0,0)
    A = (1,1,1,1,0,0,0,0)
    B = (1,1,1,1,1,1,1,1)
    for t in (3,5,7,9,15,17):
        a, b = int(t%8 in (3,7)), int(t%8 in (5,7))
        expected = tuple((delta[i]+E[i]+a*A[i]+b*B[i])%2 for i in range(8))
        assert small_cumulative[t] == expected, (t,small_cumulative[t],expected)
    exact_expected = {
        1: delta,
        3: tuple((E[i]+A[i])%2 for i in range(8)),
        5: tuple((E[i]+B[i])%2 for i in range(8)),
        7: tuple((E[i]+A[i]+B[i])%2 for i in range(8)),
        9: A,
        15: E,
        17: E,
    }
    for t, expected in exact_expected.items():
        actual = exact_parity_from_cumulative(t, small_cumulative)
        assert actual == expected, (t,actual,expected)
    # The manuscript's printed V(17)=V(1) (omitting E) and its single
    # squarefree branch at t=15 are both false; the corrected identities pass.
    assert small_cumulative[17] != delta
    exact15 = exact_parity_from_cumulative(15, small_cumulative)
    assert exact15 == E
    assert exact15 != tuple((E[i]+A[i]+B[i])%2 for i in range(8))
    print("Cumulative affine correction: V(t)=delta+E+aA+bB for t>1; checked t=3,5,7,9,15,17.")
    print("Exact-order Mobius cases: prime, squarefree composite, and prime powers checked through t=17.")

    rows, class_total, cumulative, prime_power, prime_power_counts, fundamental_counts, fundamental, sector_sums, seen = norm_census()
    exact = tuple((x + d) % 2 for x, d in zip(cumulative, DELTA))
    exact_prime_power = tuple((x + d) % 2 for x, d in zip(prime_power, DELTA))
    print("t=17 norm rows:", rows)
    print("sum of proper class numbers:", class_total)
    print("U_e(17) parity:", cumulative)
    predicted_mod8 = projected_sector_table_t17()
    direct_mod8 = tuple(n % 8 for n in sector_sums)
    print("Deuring/Hecke projected sector U_e(17) mod 8:", predicted_mod8)
    print("direct reduced-form sector sums mod 8:", direct_mod8)
    assert predicted_mod8 == direct_mod8, (predicted_mod8, direct_mod8)
    print("U_e(1) parity:", DELTA)
    print("exact-order parity R_e(17):", exact)
    print("cumulative omega(m)=1 sector counts:", prime_power_counts)
    print("cumulative omega(m)=1 parity:", prime_power)
    print("exact-order omega(m)=1 parity:", exact_prime_power)
    print("new prime fundamental fields with even a_D counts:", fundamental_counts)
    print("new prime fundamental fields with even a_D parity:", fundamental)
    print("first witnesses by sector:", {e: fundamental_examples[e][:3] for e in SECTORS})
    print("new prime fundamental fields with even a_D counts:", fundamental_counts)
    print("new prime fundamental fields with even a_D parity:", fundamental)
    assert rows == 381
    assert class_total == 131071
    assert exact == EXPECTED, (exact, EXPECTED)
    assert exact_prime_power == EXPECTED, (exact_prime_power, EXPECTED)
    assert fundamental == EXPECTED, (fundamental, EXPECTED)
    assert fundamental == EXPECTED, (fundamental, EXPECTED)

    D = NORM - 1
    assert D == 524287 and all(D % p for p in range(2, isqrt(D) + 1))
    assert D % 8 == 7 and seen[D] == (1, 1)
    sector = tuple(symbol(-D, p) for p in PRIMES)
    print("prime fundamental witness:", D, "norm row", seen[D], "sector", sector)
    assert sector == (-1, -1, -1)
    print("PASS: independent full t=17 class-number census and exact-order parity.")


if __name__ == "__main__":
    main()
