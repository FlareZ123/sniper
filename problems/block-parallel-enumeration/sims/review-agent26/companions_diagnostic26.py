#!/usr/bin/env python3
"""Independent exact companion diagnostics; finite checks are not proof premises.

Direct partition weights are compared with the mask DP. Profile-first cyclic
rank blocks are checked against independently sorted weighted profile intervals.
"""
from functools import lru_cache
from math import comb, factorial, gcd, lcm
import json


def partitions(n, cap=None):
    if cap is None:
        cap = n
    if n == 0:
        yield ()
    for d in range(min(n, cap), 0, -1):
        for tail in partitions(n-d, d):
            yield (d,) + tail


def max_powers(L, n):
    remainder = L
    result = []
    for d in range(2, n+1):
        power = 1
        while remainder % d == 0:
            remainder //= d
            power *= d
        if power > 1:
            result.append(power)
    return None if remainder != 1 else tuple(result)


def profile(n, partition):
    return tuple(partition.count(j) for j in range(1, n+1))


def profile_period(multiplicities):
    result = 1
    for j, m in enumerate(multiplicities, 1):
        if m:
            result = lcm(result, j)
    return result


def direct_weight(n, multiplicities, family):
    denominator = 1
    for j, m in enumerate(multiplicities, 1):
        denominator *= factorial(m) ** (1 if family == "BP" else j)
    if family == "star":
        denominator *= profile_period(multiplicities)
    numerator = factorial(n)
    assert numerator % denominator == 0
    return numerator // denominator


class FixedPeriod:
    def __init__(self, n, L, family="zero"):
        self.n, self.L, self.family = n, L, family
        self.powers = max_powers(L, n)
        if self.powers is None:
            self.powers = ()
            self.valid = False
        else:
            self.valid = all(q <= n for q in self.powers)
        self.full = (1 << len(self.powers)) - 1
        self.masks = {d: sum(1 << i for i, q in enumerate(self.powers) if d % q == 0)
                      for d in range(1, n+1) if L % d == 0}

    def coefficient(self, s, j, m):
        exponent = 1 if self.family == "BP" else j
        return comb(s, j*m) * factorial(j*m) // (factorial(m) ** exponent)

    @lru_cache(None)
    def dp(self, j, s, mask):
        if not self.valid:
            return 0
        if j == 0:
            return int(s == 0 and mask == self.full)
        total = self.dp(j-1, s, mask)
        if j in self.masks:
            for m in range(1, s//j+1):
                total += self.coefficient(s, j, m) * self.dp(j-1, s-j*m, mask | self.masks[j])
        return total

    def total(self):
        return self.dp(self.n, self.n, 0)

    def cyclic_profile_unrank(self, rank):
        assert self.family == "zero"
        total = self.total()
        assert total % self.L == 0 and 0 <= rank < total // self.L
        s, mask, prefix_weight = self.n, 0, 1
        mult = [0] * self.n
        for j in range(self.n, 0, -1):
            for m in range(s//j+1):
                if m and j not in self.masks:
                    continue
                coefficient = self.coefficient(s, j, m)
                next_mask = mask | self.masks[j] if m else mask
                block = prefix_weight * coefficient * self.dp(j-1, s-j*m, next_mask)
                assert block % self.L == 0
                block //= self.L
                if rank >= block:
                    rank -= block
                    continue
                mult[j-1] = m
                s -= j*m
                mask = next_mask
                prefix_weight *= coefficient
                break
            else:
                raise AssertionError((j, s, mask, rank))
        assert s == 0 and mask == self.full
        assert prefix_weight == direct_weight(self.n, tuple(mult), "zero")
        assert rank < prefix_weight // self.L
        return tuple(mult), rank

    def cyclic_profile_rank(self, mult, inner_rank):
        assert profile_period(mult) == self.L
        s, mask, prefix_weight, result = self.n, 0, 1, 0
        for j in range(self.n, 0, -1):
            chosen = mult[j-1]
            for m in range(chosen):
                if m and j not in self.masks:
                    continue
                coefficient = self.coefficient(s, j, m)
                next_mask = mask | self.masks[j] if m else mask
                block = prefix_weight * coefficient * self.dp(j-1, s-j*m, next_mask)
                assert block % self.L == 0
                result += block // self.L
            prefix_weight *= self.coefficient(s, j, chosen)
            if chosen:
                mask |= self.masks[j]
            s -= j*chosen
        assert s == 0 and mask == self.full
        assert 0 <= inner_rank < prefix_weight // self.L
        return result + inner_rank


def main():
    count_checks = rank_checks = prefix_checks = local_telescopes = 0
    known = [(1, 1, 1), (3, 3, 2), (13, 13, 6), (73, 67, 24),
             (501, 471, 120), (4051, 3591, 795), (37633, 33573, 5565)]
    totals = []
    for n in range(0, 13):
        ps = list(partitions(n))
        profiles = [profile(n, p) for p in ps]
        periods = sorted({profile_period(p) for p in profiles})
        family_totals = [sum(direct_weight(n, p, f) for p in profiles) for f in ("BP", "zero", "star")]
        if 1 <= n <= 7:
            assert tuple(family_totals) == known[n-1]
        totals.append([n, *family_totals])
        for mult in profiles:
            previous, num, den = 1, 1, 1
            for j in range(n, 0, -1):
                m = mult[j-1]
                if not m:
                    continue
                a = gcd(j, previous)
                local = a * comb(j*m-1, m-1) * factorial((j-1)*m) // (factorial(m)**(j-1))
                local_zero = factorial(j*m) // (factorial(m)**j)
                assert local * j == a * local_zero
                num *= a
                den *= j
                previous = lcm(previous, j)
            assert den == num * profile_period(mult)
            local_telescopes += 1
        for L in range(1, max(periods)+4):
            matching = [p for p in profiles if profile_period(p) == L]
            for family in ("BP", "zero"):
                dp = FixedPeriod(n, L, family)
                assert dp.total() == sum(direct_weight(n, p, family) for p in matching)
                count_checks += 1
            dp = FixedPeriod(n, L, "zero")
            assert dp.total() % L == 0
            ordered = sorted(matching, key=lambda p: p[::-1])
            offset = 0
            for mult in ordered:
                weight = direct_weight(n, mult, "star")
                for inner in sorted({0, weight//2, weight-1}):
                    assert dp.cyclic_profile_unrank(offset+inner) == (mult, inner)
                    assert dp.cyclic_profile_rank(mult, inner) == offset+inner
                    rank_checks += 1
                offset += weight
            assert offset == dp.total() // L
            powers = max_powers(L, n)
            # Every divisor-only decreasing prefix is tested against an
            # independent exhaustive completion oracle on the remaining sum.
            def walk(s, cap, used_lcm):
                nonlocal prefix_checks
                if powers is None:
                    predicted = False
                else:
                    missing = [q for q in powers if used_lcm % q]
                    predicted = all(q <= cap for q in missing) and sum(missing) <= s
                actual = any(lcm(used_lcm, *tail) == L for tail in partitions(s, cap))
                assert predicted == actual, (n, L, s, cap, used_lcm, predicted, actual)
                prefix_checks += 1
                for d in range(1, min(s, cap)+1):
                    if L % d == 0:
                        walk(s-d, d, lcm(used_lcm, d))
            walk(n, n, 1)
    print(json.dumps({"status": "PASS", "orders": [0, 12], "count_checks": count_checks,
                      "weighted_profile_rank_checks": rank_checks, "prefix_completion_checks": prefix_checks,
                      "local_telescopes": local_telescopes, "totals": totals}, indent=2))


if __name__ == "__main__":
    main()
