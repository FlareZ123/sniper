#!/usr/bin/env python3
"""Exact 141420-row integer dual for full interval residue cover at N=2000.

Standalone Python 3 standard library; integer arithmetic only. Assumes the
separately established Agent104 theorem that exactly four nine-hit rows
forces those rows to be in the moduli 201..222.

The exhaustive row scan constructs the smallest nonnegative tariff at each
of all eligible 466 moduli for the displayed nonnegative point weights.
No LP solver output or floating-point computation enters acceptance.
"""
import json

N = 2000
SCALE = 1_000_000
LOW_NINE_CREDIT = 2_889_905

# Exact integer weights for ten-point bins 1..100, reflected for 101..200.
FIRST_HALF_BIN_PRICES = [
3178, 5303, 7471, 9728, 12007, 14315, 16711, 19315, 22104, 25108,
28325, 31805, 35551, 39587, 43891, 48432, 53289, 58425, 63860, 69629,
75721, 82137, 88844, 95829, 103008, 110379, 118011, 125843, 133903, 142185,
150647, 159274, 168077, 177038, 186159, 195433, 204792, 214214, 223699, 233236,
242811, 252413, 262036, 271680, 281345, 290998, 300631, 310204, 319602, 328790,
337780, 346518, 355009, 363208, 371143, 378989, 386770, 394310, 401597, 408551,
415209, 421612, 427798, 433713, 439360, 444749, 449871, 454816, 459525, 464004,
468195, 472120, 475708, 478939, 481889, 484585, 487055, 489343, 491472, 493447,
495269, 496820, 498137, 499394, 500565, 501705, 502698, 503578, 504376, 505121,
505733, 506281, 506803, 507304, 507784, 508244, 508288, 508216, 508108, 508028
]


def check():
    bins = FIRST_HALF_BIN_PRICES + FIRST_HALF_BIN_PRICES[::-1]
    assert len(bins) == 200 and min(bins) >= 0
    point_price = [0] + [bins[(x - 1) // 10] for x in range(1, N + 1)]
    assert sum(point_price) == 590_334_200
    tariffs = []
    legal_rows = 0

    for d in range(201, 667):
        # The zero tariff is allowed when all row surpluses are negative.
        tariff = 0
        for a in range(1, d + 1):
            # Literal full residue class, not a truncated or partial row.
            k = 1 + (N - a) // d
            if not (4 <= k <= 9):
                continue
            if d <= 222 and k != 9:
                continue
            if d >= 223 and k == 9:
                continue
            row = range(a, N + 1, d)
            assert len(row) == k
            price = sum(point_price[x] for x in row)
            if d <= 222:
                price -= LOW_NINE_CREDIT
            if d >= 501:
                price -= SCALE
            tariff = max(tariff, price)
            legal_rows += 1
        tariffs.append(tariff)

    assert len(tariffs) == 466
    assert min(tariffs) >= 0
    assert legal_rows == 141_420
    assert sum(tariffs) == 488_308_624

    # For every legal row: point-price sum <= tariff(d)
    #  +LOW_NINE_CREDIT*1{d<=222} + SCALE*1{d>=501}.
    # Summing over exact-cover rows, each point is charged once; each tariff
    # at most once (distinct moduli); there are four low-nine rows and H high.
    # Therefore SCALE * H >= sum(point prices) - sum(tariffs)
    #                                  - 4*LOW_NINE_CREDIT.
    numerator = sum(point_price) - sum(tariffs) - 4 * LOW_NINE_CREDIT
    assert numerator == 90_465_956
    assert 90 * SCALE < numerator <= 91 * SCALE

    return {
        "n": N,
        "eligible_literal_full_rows_checked": legal_rows,
        "minimum_point_price": min(point_price[1:]),
        "point_price_sum": sum(point_price),
        "modulus_tariff_sum": sum(tariffs),
        "low_nine_credit": LOW_NINE_CREDIT,
        "high_four_credit": SCALE,
        "lower_H_numerator": numerator,
        "integer_lower_H": 91,
        "integer_lower_M": 591,
        "integer_lower_M_over_m": "197/73",
    }


if __name__ == "__main__":
    print(json.dumps(check(), indent=2, sort_keys=True))
