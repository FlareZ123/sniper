#!/usr/bin/env python3
"""Exact finite arithmetic for the Director's positive-power disproof.

No large DP, random sampling, floating point, or third-party dependencies.
The manuscript supplies the semigroup and analytic all-offset arguments.
"""

from math import gcd


def check(condition, message):
    if not condition:
        raise RuntimeError(message)


def member_h(u):
    if u < 0:
        return False
    c = (4 * u) % 9  # 4*1168 == 1 mod 9
    return u >= 1168 * c


def main():
    # Exponent 11: forced-coefficient lower bound.
    p11 = lambda b: b**11 - 1
    target = 1102388438
    check(target == 22 * p11(5) + 23 * 1224770, "lower target")
    check(target < min(p11(7), 23 * p11(5)), "lower base cutoff")
    check([p11(b) % 23 for b in range(2, 7)] == [0, 0, 0, 21, 0], "lower residues")
    check(gcd(gcd(p11(2), p11(3)), p11(5)) == 1, "exponent-11 cofinite core")
    check(target - 22 * p11(5) == 28169710 < p11(6), "lower remainder")
    check([p11(b) // 23 for b in (2, 3, 4)] == [89, 7702, 2049 * 89], "lower coins")
    check(gcd(7702, 89) == 1, "lower invertibility")
    check((1224770 - 88 * 7702) % 89 == 0, "lower forced 88")
    check(1224770 // 7702 == 159 < 88 + 89, "lower coefficient bound")
    check(1224770 - 88 * 7702 == 6146 * 89, "lower residual")
    check(6146 == 2 * 2049 + 2048 < 3 * 2049, "lower optimum")
    lower = 22 + 88 + 2 + 2048
    check(lower == 2160, "lower count")

    # Exponent 12: canonical membership without a residue-pair census.
    k, d = 12, 455
    p = lambda b: b**k - 1
    check(gcd(9, 1168) == 1, "core gcd")
    f = 9 * 1168 - 9 - 1168
    check(f == 9335, "core Frobenius")
    forced = (5, 7, 13)
    x_max = sum((prime - 1) * p(prime) for prime in forced)
    check(x_max == 279661045755456, "canonical maximum")
    for prime in forced:
        check(p(prime) % prime == prime - 1, "own prime residue")
        for other in forced:
            if other != prime:
                check(p(prime) % other == 0, "cross prime residue")
        carry, remainder = divmod(prime * p(prime), d)
        check(remainder == 0 and carry > f and member_h(carry), "canonical carry")
    for b in range(2, 16):
        w = sum(p(prime) for prime in forced if b % prime == 0)
        u, remainder = divmod(p(b) - w, d)
        check(remainder == 0 and member_h(u), f"small generator {b}")
    check(p(16) > x_max + d * f, "all larger generators")
    check([p(b) // d for b in (2, 3, 4)] == [9, 1168, 4097 * 9], "upper three coins")

    # Eight interval endpoints, rather than a scan of 10 million values.
    intervals = [
        (0, 574, 0), (575, 1167, 4), (1168, 1742, 1),
        (1743, 2335, 5), (2336, 2910, 2), (2911, 3503, 6),
        (3504, 4078, 3), (4079, 4096, 7),
    ]
    previous = -1
    costs = []
    for lo, hi, j in intervals:
        h, residue = divmod(1168 * j, 4097)
        check(lo == previous + 1 and lo == residue and lo <= hi, "interval partition")
        check(0 <= j <= 7 and 0 <= h <= 1, "interval coefficient")
        costs.append(9 * j - h + hi - residue)
        previous = hi
    check(previous == 4096 and max(costs) == 645, "eight-interval maximum")
    check(7 * 1168 == 8176 and 8 + 6 * 9 + 1167 == 1229, "short range")
    lo, hi, cost = 100000, 10_000_000, 924
    check(hi // (9 * 4097) == 271 and 8 + 271 + 645 == cost, "seed length")
    check(lo - 8 * 1168 > 9 * 8176, "seed lower boundary")
    check(lo > f, "seed membership")

    extensions = [
        (6,30),(8,4),(9,10),(11,2),(12,31),(16,2),
        (17,1),(18,1),(19,5),(22,1),(23,1),(24,3),(27,2),
        (29,1),(31,1),(32,1),(34,1),(36,1),(38,2),(41,1),
        (43,1),(46,1),(48,1),(51,1),(54,1),(57,1),(59,1),
        (62,1),(66,1),(69,1),(73,1),(76,1),(81,1),(86,1),
        (89,1),(94,1),(99,1),(103,1),(109,1),(116,1),
        (123,1),(129,1),(137,1),(144,1),(153,1),(162,1),
        (171,1),(181,1),
    ]
    for b, q in extensions:
        generator, remainder = divmod(p(b), d)
        check(remainder == 0 and gcd(b, d) == 1, "normalized generator")
        check(generator <= hi - lo + 1, f"interval overlap at base {b}")
        hi += q * generator
        cost += q
    check(len(extensions) == 48 and sum(q for _, q in extensions) == 129, "extension count")
    check(hi == 5541289530167775962193864 and cost == 1053, "extended endpoint")
    a = x_max + d * lo
    width = d * hi - a + 1
    check(a == 279661091255456, "ordinary seed start")
    check(width == 2521286736226058401706952665 >= (16 * k)**k, "ordinary seed width")
    check(cost + 22 == 1075, "ordinary seed length")
    check(2 * k * k**220 > (446 * k**6 + 1) * (k - 1)**220, "analytic ascent count")
    # log 12 < 5/2, log 6 < 9/5 implies the exact rational bound < 300.
    check(6 * k * 25 + (3 * 18 + 40) * k < 3000, "Bennett term bound")
    upper = max(1229 + 22, cost + 22 + 220, cost + 22 + 300)
    check(upper == 1375 < lower, "strict decrease")
    print("PASS: g(1,11) >= 2160 > 1375 >= g(1,12)")
    print(f"Canonical maximum X={x_max}; core Frobenius={f}")
    print(f"Eight residue intervals: maximum extra cost={max(costs)}")
    print(f"48 extensions add 129 terms; normalized endpoint R={hi}")
    print(f"Ordinary seed A={a}, width={width}, length<=1075")
    print("All finite arithmetic obligations passed; analytic coverage is in the manuscript.")


if __name__ == "__main__":
    main()
