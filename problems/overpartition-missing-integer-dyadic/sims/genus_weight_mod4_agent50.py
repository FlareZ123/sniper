from collections import Counter
from math import isqrt

TS = (1, 3, 5, 7, 9, 11, 13, 15, 17)

def omega(n):
    count = 0
    p = 2
    while p * p <= n:
        if n % p == 0:
            count += 1
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        count += 1
    return count

def divisor_count(n):
    result = 1
    p = 2
    while p * p <= n:
        if n % p == 0:
            exponent = 0
            while n % p == 0:
                n //= p
                exponent += 1
            result *= exponent + 1
        p += 1
    if n > 1:
        result *= 2
    return result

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

def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]

cum_weight = {}
cum_counts = {}
H = {}
G = {}
exact_weight = {}
exact_counts = {}
for t in TS:
    rows = norm_rows(t)
    counts = Counter(omega(m) for m, _, _ in rows)
    cum_counts[t] = counts
    cum_weight[t] = sum(1 << (omega(m) - 1) for m, _, _ in rows)
    S = cumulative_S(t)
    assert (S - 2) % 4 == 0, (t, S)
    H[t] = (S - 2) // 4
    G[t] = H[t] - sum(G[d] for d in divisors(t) if d < t)
    exact_weight[t] = cum_weight[t] - sum(exact_weight[d] for d in divisors(t) if d < t)
    exact_counts[t] = Counter()
    for r in set(cum_counts[t]) | {1, 2, 3}:
        exact_counts[t][r] = cum_counts[t][r] - sum(exact_counts[d][r] for d in divisors(t) if d < t)
    if t > 1:
        assert exact_weight[t] == 2 * G[t], (t, exact_weight[t], G[t])
        weighted = sum(exact_counts[t][r] * (1 << (r - 1)) for r in exact_counts[t])
        assert exact_weight[t] == weighted, (t, exact_weight[t], weighted)
        n1, n2, n3 = (exact_counts[t][r] for r in (1, 2, 3))
        assert n1 % 2 == 0, (t, n1)
        rhs_mod4 = (n1 // 2 + n2 + 2 * n3) % 4
        assert G[t] % 4 == rhs_mod4, (t, G[t] % 4, rhs_mod4)
    print(t, "rows", len(rows), "exact omega1/2/3",
          tuple(exact_counts[t][r] for r in (1, 2, 3)), "G mod4", G[t] % 4)

print("PASS: direct norm-row / divisor-sum census verifies 2G=sum 2^(omega-1) and the omega<=3 mod-4 reduction for all odd t<=17.")
