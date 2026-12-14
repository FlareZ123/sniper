#!/usr/bin/env python3
"""Exhaustive exact integer dual at N=2000; proves high four-hit count >=92.

No optimizer, third-party Python packages, floating-point arithmetic, or
SAT/UNSAT assumptions are used. The separate certified Agent104 localized
theorem forces all four nine-hit rows into modulus band 201..222.
"""
import json

N = 2000
SCALE = 1_000_000
LOW_NINE_CREDIT = 2_892_640
BIN_WIDTH = 5
# The 400 five-point-bin prices are this immutable 200-vector plus its reflection.
FIRST_HALF_BIN_PRICES = [
2457,3359,4268,5181,6112,7051,7998,8955,9929,10918,
11913,12934,13987,15057,16189,17356,18571,19837,21144,22508,
23914,25382,26916,28504,30163,31881,33666,35508,37406,39370,
41387,43475,45623,47846,50137,52503,54950,57482,60070,62752,
65511,68352,71256,74226,77257,80361,83532,86751,90019,93339,
96711,100150,103655,107217,110841,114518,118247,122032,125873,129762,
133700,137685,141718,145801,149929,154104,158326,162592,166907,171265,
175669,180119,184614,189131,193679,198252,202857,207483,212140,216805,
221499,226208,230923,235660,240397,245159,249943,254739,259564,264408,
269268,274132,279002,283852,288695,293513,298314,303099,307862,312606,
317309,321978,326589,331165,335698,340173,344590,348962,353331,357692,
362047,366385,370718,375010,379247,383437,387586,391675,395707,399685,
403616,407491,411307,415093,418828,422504,426119,429680,433189,436640,
440038,443410,446714,449991,453241,456428,459558,462630,465650,468623,
471555,474398,477205,479923,482560,485082,487540,489920,492234,494488,
496684,498818,500899,502931,504915,506852,508743,510587,512389,514146,
515844,517483,519044,520537,521965,523348,524687,525991,527261,528508,
529724,530902,532039,533136,534173,535191,536166,537108,537998,538841,
539621,540360,541076,541766,542420,543042,543627,544192,544738,545257,
545740,546059,546278,546442,546555,546629,546680,546703,546702,546686
]

def check():
    bins = FIRST_HALF_BIN_PRICES + FIRST_HALF_BIN_PRICES[::-1]
    assert len(bins) == N // BIN_WIDTH
    assert min(bins) >= 0
    point_price = [0] + [bins[(x - 1) // BIN_WIDTH] for x in range(1, N + 1)]
    assert sum(point_price) == 590_980_100

    tariff_total = 0
    row_count = 0
    for d in range(201, 667):
        tariff = 0
        for a in range(1, d + 1):
            # Literal full residue row; this is never an arbitrary partial row.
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
            row_count += 1
        tariff_total += tariff

    assert row_count == 141_420
    assert tariff_total == 488_001_446
    # Distinct moduli + disjoint full covering: the sum of all row weights is
    # the complete point budget, each nonnegative tariff charged at most once.
    # Exactly four low nine-hit and H high four-hit rows are charged separately.
    numerator = sum(point_price) - tariff_total - 4*LOW_NINE_CREDIT
    assert numerator == 91_408_094
    assert 91*SCALE < numerator <= 92*SCALE
    return {
        "n":N, "literal_full_rows_checked":row_count,
        "positive_integer_point_budget":sum(point_price),
        "nonnegative_modulus_tariff_budget":tariff_total,
        "low_nine_credit":LOW_NINE_CREDIT,
        "high_four_credit":SCALE,
        "exact_lower_H_numerator":numerator,
        "certified_H_min":92, "certified_M_min":592,
        "certified_M_over_m_min":"592/219"
    }

if __name__ == "__main__":
    print(json.dumps(check(), indent=2, sort_keys=True))
