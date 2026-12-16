from collections import Counter
from math import isqrt

TS = (1, 3, 5, 7, 9, 11, 13, 15, 17)


def factorization(n):
    factors = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            exponent = 0
            while n % p == 0:
                n //= p
                exponent += 1
            factors.append((p, exponent))
        p += 1
    if n > 1:
        factors.append((n, 1))
    return factors


def omega(n):
    return len(factorization(n))


def divisor_count(n):
    result = 1
    for _, exponent in factorization(n):
        result *= exponent + 1
    return result


def f_z(n, z):
    result = 1
    for _, exponent in factorization(n):
        if exponent % 2:
            result *= ((exponent + 1) // 2) * z
        else:
            result *= 1 + (exponent // 2) * z
    return result


def support_coefficients(n, degree=3):
    # [z^r] product_{p^(2s+1)||n} ((s+1)z)
    #              product_{p^(2s)||n} (1+s*z).
    coeff = [1] + [0] * degree
    for _, exponent in factorization(n):
        if exponent % 2:
            s = (exponent - 1) // 2
            factor = [0, s + 1] + [0] * (degree - 1)
        else:
            s = exponent // 2
            factor = [1, s] + [0] * (degree - 1)
        nxt = [0] * (degree + 1)
        for i, a in enumerate(coeff):
            for j, b in enumerate(factor):
                if i + j <= degree:
                    nxt[i + j] += a * b
        coeff = nxt
    return coeff


def norm_rows(t):
    rhs = 1 << (t + 2)
    rows = []
    for v in range(1, isqrt(rhs // 7) + 1, 2):
        vv = v * v
        for u in range(1, isqrt(rhs - 7 * vv) + 1, 2):
            rem = rhs - u * u
            if rem % vv:
                continue
            m = rem // vv
            if m >= 7 and m % 8 == 7:
                rows.append((m, u, v))
    assert len({m for m, _, _ in rows}) == len(rows), (t, "duplicate m")
    return rows


def cumulative_S(t):
    rhs = 1 << (t + 2)
    return sum(divisor_count(rhs - u * u)
               for u in range(1, isqrt(rhs - 7) + 1, 2))


def cumulative_support_counts(t):
    rhs = 1 << (t + 2)
    totals = [0, 0, 0, 0]
    for u in range(1, isqrt(rhs - 7) + 1, 2):
        local = support_coefficients(rhs - u * u)
        for r in range(1, 4):
            totals[r] += local[r]
    return totals


def odd_ray(n, z):
    rhs = 1 << n
    return sum(f_z(rhs - u * u, z)
               for u in range(1, isqrt(rhs - 1) + 1, 2))


def all_u_ray(n, z):
    rhs = 1 << n
    return sum(f_z(rhs - u * u, z)
               for u in range(0, isqrt(rhs - 1) + 1))


def check_even_u_convolution(n, z):
    lhs = all_u_ray(n, z)
    rhs = ((n + 1) // 2) * z
    rhs += sum((1 + k * z) * odd_ray(n - 2 * k, z)
               for k in range((n - 1) // 2 + 1))
    assert lhs == rhs, (n, z, lhs, rhs)


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


for n in range(3, 20, 2):
    for z in (0, 1, 2, 3):
        check_even_u_convolution(n, z)

cum_weight = {}
cum_counts = {}
H = {}
G = {}
exact_weight = {}
exact_counts = {}
for t in TS:
    rows = norm_rows(t)
    row_counts = Counter(omega(m) for m, _, _ in rows)
    poly_counts = cumulative_support_counts(t)
    assert tuple(poly_counts[r] for r in (1, 2, 3)) == tuple(row_counts[r] for r in (1, 2, 3)), (t, row_counts, poly_counts)
    cum_counts[t] = Counter({r: poly_counts[r] for r in (1, 2, 3)})
    cum_weight[t] = sum(1 << (omega(m) - 1) for m, _, _ in rows)
    S = cumulative_S(t)
    assert (S - 2) % 4 == 0, (t, S)
    H[t] = (S - 2) // 4
    G[t] = H[t] - sum(G[d] for d in divisors(t) if d < t)
    exact_weight[t] = cum_weight[t] - sum(exact_weight[d] for d in divisors(t) if d < t)
    exact_counts[t] = Counter()
    for r in (1, 2, 3):
        exact_counts[t][r] = cum_counts[t][r] - sum(exact_counts[d][r] for d in divisors(t) if d < t)
    if t > 1:
        assert (poly_counts[1] - 1) % 2 == 0, (t, poly_counts)
        h_hat = (poly_counts[1] - 1) // 2 + poly_counts[2] + 2 * poly_counts[3]
        assert H[t] % 4 == h_hat % 4, (t, H[t] % 4, h_hat % 4)
        assert exact_weight[t] == 2 * G[t], (t, exact_weight[t], G[t])
        n1, n2, n3 = (exact_counts[t][r] for r in (1, 2, 3))
        assert n1 % 2 == 0, (t, n1)
        rhs_mod4 = (n1 // 2 + n2 + 2 * n3) % 4
        assert G[t] % 4 == rhs_mod4, (t, G[t] % 4, rhs_mod4)
    print(t, "rows", len(rows), "exact omega1/2/3",
          tuple(exact_counts[t][r] for r in (1, 2, 3)), "G mod4", G[t] % 4)

print("PASS: support-polynomial coefficients match explicit norm rows; even-u convolution and exact Mobius/genus identities pass for odd t<=17.")
