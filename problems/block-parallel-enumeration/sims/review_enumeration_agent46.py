"""Focused independent checks of Agent42's prescribed-period companions.

This does not rerun the author's raw schedule/trace census. It compares the
prime-power feasibility test with an independent attainable-LCM recurrence,
and the mask DP/profile unranking with exact integer-partition sums.
"""

from functools import lru_cache
from math import comb, factorial, gcd, lcm, prod


def prime_powers(value):
    result = []
    p = 2
    while p * p <= value:
        power = 1
        while value % p == 0:
            value //= p
            power *= p
        if power > 1:
            result.append(power)
        p += 1
    if value > 1:
        result.append(value)
    return tuple(result)


def partitions(total, cap):
    if total == 0:
        yield ()
    else:
        for part in range(1, min(total, cap) + 1):
            for tail in partitions(total - part, part):
                yield (part,) + tail


def check_feasibility():
    cases = 0
    for period in range(1, 121):
        powers = prime_powers(period)
        divisors = tuple(d for d in range(1, period + 1) if period % d == 0)

        @lru_cache(None)
        def attainable(total, cap):
            if total == 0:
                return frozenset((1,))
            values = set()
            for d in divisors:
                if d > min(total, cap):
                    break
                values.update(lcm(d, rest) for rest in attainable(total - d, d))
            return frozenset(values)

        for cap in range(1, 13):
            for total in range(13):
                tails = attainable(total, cap)
                for prior_lcm in divisors:
                    missing = tuple(q for q in powers if prior_lcm % q)
                    proposed = all(q <= cap for q in missing) and sum(missing) <= total
                    actual = any(lcm(prior_lcm, tail) == period for tail in tails)
                    assert proposed == actual, (period, cap, total, prior_lcm)
                    cases += 1
    return cases


def profile(partition, n):
    return tuple(partition.count(j) for j in range(n, 0, -1))


def profile_count(multiplicities, kind):
    n = len(multiplicities)
    denominator = prod(
        factorial(m) ** (1 if kind == "BP" else j)
        for j, m in zip(range(n, 0, -1), multiplicities)
    )
    return factorial(n) // denominator


def check_counts_and_profile_unranking():
    count_cases = unrank_cases = 0
    for n in range(13):
        grouped = {}
        for partition in partitions(n, n):
            period = lcm(*partition) if partition else 1
            grouped.setdefault(period, []).append(profile(partition, n))
        for rows in grouped.values():
            rows.sort()
        for period in sorted(set(range(1, 81)) | set(grouped)):
            powers = prime_powers(period)
            full_mask = (1 << len(powers)) - 1
            masks = {
                j: sum(1 << i for i, q in enumerate(powers) if j % q == 0)
                for j in range(1, n + 1)
            }
            for kind in ("BP", "BP0"):
                def local(j, m):
                    return factorial(j * m) // factorial(m) ** (1 if kind == "BP" else j)

                @lru_cache(None)
                def dp(j, remaining, mask):
                    if j == 0:
                        return int(remaining == 0 and mask == full_mask)
                    result = 0
                    for m in range(remaining // j + 1):
                        if m and period % j:
                            continue
                        next_mask = mask | masks[j] if m else mask
                        result += comb(remaining, j * m) * local(j, m) * dp(
                            j - 1, remaining - j * m, next_mask
                        )
                    return result

                rows = grouped.get(period, [])
                expected = sum(profile_count(row, kind) for row in rows)
                assert dp(n, n, 0) == expected, (n, period, kind)
                count_cases += 1
                if kind != "BP0" or not rows:
                    continue
                assert expected % period == 0

                def unrank_profile(rank):
                    remaining = n
                    mask = 0
                    prefix = 1
                    chosen = []
                    for j in range(n, 0, -1):
                        for m in range(remaining // j + 1):
                            if m and period % j:
                                continue
                            next_mask = mask | masks[j] if m else mask
                            multiplier = comb(remaining, j * m) * local(j, m)
                            raw_block = prefix * multiplier * dp(
                                j - 1, remaining - j * m, next_mask
                            )
                            assert raw_block % period == 0
                            block = raw_block // period
                            if rank >= block:
                                rank -= block
                                continue
                            chosen.append(m)
                            prefix *= multiplier
                            remaining -= j * m
                            mask = next_mask
                            break
                        else:
                            raise AssertionError((n, period, j, rank))
                    assert remaining == 0 and mask == full_mask
                    assert 0 <= rank < prefix // period
                    return tuple(chosen), rank

                offset = 0
                for row in rows:
                    raw = profile_count(row, "BP0")
                    assert raw % period == 0
                    width = raw // period
                    for within in sorted({0, width // 2, width - 1}):
                        assert unrank_profile(offset + within) == (row, within)
                        unrank_cases += 1
                    offset += width
                assert offset == expected // period
    return count_cases, unrank_cases


if __name__ == "__main__":
    feasible = check_feasibility()
    counts, ranks = check_counts_and_profile_unranking()
    print("independent prescribed-period feasibility cases:", feasible)
    print("mask-DP versus partition-sum count cases:", counts)
    print("weighted star-profile unrank boundary/interior cases:", ranks)
    print("PASS")
