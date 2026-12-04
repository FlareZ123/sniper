#!/usr/bin/env python3
"""Exact critical stopping-at-first-column-sort brackets.

For rho = p/(1-p) a positive integer and lambda = ln(2), pattern j is
absent with exact probability 2**(-rho**popcount(j)).  Use an integer
weighted scan of unresolved adjacent row comparisons.  No floating point
probabilities are used.  A rigorous tail bound covers all higher pairs.
"""
from decimal import Decimal, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction


def bracket(rho, J):
    assert rho >= 1 and J >= 1
    A = 1 << (J + 1)
    dp = {(1 << J) - 1: 1}
    exponent = 0
    for k in range(A):
        good = bad = 0
        for j in range(1, J + 1):
            a, b = (k >> j) & 1, (k >> (j - 1)) & 1
            if (a, b) == (0, 1):
                good |= 1 << (j - 1)
            elif (a, b) == (1, 0):
                bad |= 1 << (j - 1)
        e = rho ** k.bit_count()
        occupied_weight = (1 << e) - 1
        exponent += e
        nxt = {}
        for mask, count in dp.items():
            nxt[mask] = nxt.get(mask, 0) + count
            if not (mask & bad):
                z = mask & ~good
                nxt[z] = nxt.get(z, 0) + count * occupied_weight
        dp = nxt
    assert exponent == (rho + 1) ** (J + 1)
    denominator = 1 << exponent
    resolved = Fraction(dp[0], denominator)
    unrejected = Fraction(sum(dp.values()), denominator)
    # Sum_{j>J} 2^(-rho*(1+rho)^(j-1)) < 2 * first term.
    tail = Fraction(2, 1 << (rho * (rho + 1) ** J))
    return resolved - tail, unrejected


def decimal_bound(x, places, rounding):
    scale = 10 ** places
    quotient, rem = divmod(x.numerator * scale, x.denominator)
    if rounding == ROUND_CEILING and rem:
        quotient += 1
    return f"{quotient // scale}.{quotient % scale:0{places}d}"


if __name__ == "__main__":
    for rho, J, places in [(1, 6, 20), (2, 5, 65), (3, 4, 65)]:
        lo, hi = bracket(rho, J)
        print(f"p={rho}/{rho+1}, lambda=ln(2), J={J}")
        print("lower", decimal_bound(lo, places, ROUND_FLOOR))
        print("upper", decimal_bound(hi, places, ROUND_CEILING))
        with localcontext() as ctx:
            ctx.prec = 10
            width = hi - lo
            print("width", Decimal(width.numerator) / Decimal(width.denominator))
        assert 0 < lo <= hi < 1
    lo, hi = bracket(1, 6)
    assert lo > Fraction("0.45216842480047849264")
    assert hi < Fraction("0.45216842480047849290")
    print("PASS: exact weighted occupancy brackets, including Director fair pin")
