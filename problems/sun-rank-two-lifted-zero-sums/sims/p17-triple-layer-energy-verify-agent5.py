"""Independent Python verifier for Agent 5's p=17 triple-only profile bound.

This reimplements the finite certificate with memoized integer subset-sum
states rather than the C++ bitset recursion. It checks only the triple-only
case (28 support points, each occurring three times).
"""
from collections import Counter
from functools import lru_cache

# Quotient excess for selecting q of n layers, balanced across three quotient
# coordinate groups, exactly as in the six-term rigidity certificate.
Q = {}
for n in range(52):
    a, b, c = (n + 2) // 3, (n + 1) // 3, n // 3
    table = {}
    for i in range(a + 1):
        for j in range(b + 1):
            for k in range(c + 1):
                q = i + j + k
                value = min(16, i * (a - i) + j * (b - j) + k * (c - k))
                table[q] = max(table.get(q, 0), value)
    Q[n] = table


def top_six_gain(nonorigin_layers, origin_layers):
    gains = [w for s in nonorigin_layers for w in range(s - 1, 0, -2)]
    gains += [w for s in origin_layers for w in range(s, 0, -2)]
    return sum(sorted(gains, reverse=True)[:6])


def has_certificate(nonorigin_layers, origin_layers):
    """Independent memoized search for the sufficient disjoint-pool certificate."""
    classes = sorted(Counter(nonorigin_layers).items(), reverse=True)

    @lru_cache(None)
    def choose_classes(i, terms, parallel, quotient, subset_sums):
        if terms > 17:
            return False
        if parallel >= 33 and quotient >= 16:
            if any((subset_sums >> a) & 1 for a in range(17, parallel - 15)):
                return True
        if i == len(classes) or terms == 17:
            return False
        size, count = classes[i]
        if choose_classes(i + 1, terms, parallel, quotient, subset_sums):
            return True
        for r in range(1, max(1, size // 2) + 1):
            gain = r * (size - r)
            mask = subset_sums
            for q in range(1, min(count, (17 - terms) // r) + 1):
                mask |= mask << gain
                if choose_classes(
                    i + 1,
                    terms + q * r,
                    parallel + q * gain,
                    min(16, quotient + Q[count][q]),
                    mask,
                ):
                    return True
        return False

    @lru_cache(None)
    def choose_origin(i, terms, parallel, subset_sums):
        if terms > 17:
            return False
        if i == len(origin_layers):
            return choose_classes(0, terms, parallel, 0, subset_sums)
        if choose_origin(i + 1, terms, parallel, subset_sums):
            return True
        size = origin_layers[i]
        for r in range(1, (size + 1) // 2 + 1):
            gain = r * (size + 1 - r)
            if choose_origin(
                i + 1,
                terms + r,
                parallel + gain,
                subset_sums | (subset_sums << gain),
            ):
                return True
        return False

    return choose_origin(0, 0, 0, 1)


def partitions(total, max_parts=16, max_part=8):
    def rec(remaining, cap, parts):
        if remaining == 0:
            yield tuple(parts)
            return
        if len(parts) == max_parts:
            return
        for size in range(min(cap, max_part, remaining), 0, -1):
            yield from rec(remaining - size, size, parts + [size])

    yield from rec(total, max_part, [])


expected = {
    0: (1620, 50, 24, 69),
    1: (1395, 54, 21, 66),
    2: (1203, 48, 28, 60),
    3: (1024, 21, 19, 51),
}
raw, surviving, rejected, best_energy = {}, {}, {}, {}
for origin_size in range(4):
    raw[origin_size] = surviving[origin_size] = rejected[origin_size] = 0
    best_energy[origin_size] = -1
    for profile in partitions(28 - origin_size):
        raw[origin_size] += 1
        # Each support point appears in all three multiplicity layers.
        nonorigin = tuple(size for size in profile for _ in range(3))
        origin = (origin_size,) * 3 if origin_size else ()
        if top_six_gain(nonorigin, origin) > 16:
            continue
        if has_certificate(nonorigin, origin):
            rejected[origin_size] += 1
            continue
        surviving[origin_size] += 1
        energy = 3 * sum(size * (size - 1) // 2 for size in profile)
        best_energy[origin_size] = max(best_energy[origin_size], energy)

    got = (
        raw[origin_size],
        surviving[origin_size],
        rejected[origin_size],
        best_energy[origin_size],
    )
    assert got == expected[origin_size], (origin_size, got, expected[origin_size])

pair_bounds = [best_energy[s] // 3 for s in range(4)]
assert pair_bounds == [23, 22, 20, 17]

# Global exact integer optimization over the 18 origin lines.
dp = [-10**9] * 29
dp[0] = 0
for _ in range(18):
    nxt = [-10**9] * 29
    for used, value in enumerate(dp):
        if value < 0:
            continue
        for origin_size in range(4):
            if used + origin_size <= 28:
                nxt[used + origin_size] = max(
                    nxt[used + origin_size], value + pair_bounds[origin_size]
                )
    dp = nxt
assert dp[28] == 376

maximizers = []
for n0 in range(19):
    for n1 in range(19 - n0):
        for n2 in range(19 - n0 - n1):
            n3 = 18 - n0 - n1 - n2
            if (
                n1 + 2 * n2 + 3 * n3 == 28
                and 23 * n0 + 22 * n1 + 20 * n2 + 17 * n3 == 376
            ):
                maximizers.append((n0, n1, n2, n3))
assert maximizers == [(0, 8, 10, 0)]
assert 28 * 27 // 2 == 378

print("origin-size raw surviving rejected best-energy pair-bound")
for s in range(4):
    print(s, raw[s], surviving[s], rejected[s], best_energy[s], pair_bounds[s])
print("global pair-energy upper bound:", dp[28], "< required", 28 * 27 // 2)
print("unique maximizing direction counts:", maximizers[0])
