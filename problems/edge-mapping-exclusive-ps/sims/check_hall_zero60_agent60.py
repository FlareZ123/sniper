#!/usr/bin/env python3
"""Exact integer regression for Agent 60's H1 Hall-deficiency consequences."""


def main() -> None:
    # Maximal rows q=4k: d=10k-2q=2k, hence d<14 for k<=6.
    for k in range(1, 7):
        q = 4 * k
        d = 10 * k - 2 * q
        assert d == 2 * k and d < 14
        for m in range(0, 25):
            for a in range(0, 40):
                if 14 * a <= d + 12 * m:
                    assert a <= m, (k, m, a, d)

    # The two nonmaximal K=6 rows have d=14 and d=16. H1 permits
    # at most one unmatched zero for arbitrary m, and none when m>=2.
    for k, q, expected_d in ((2, 3, 14), (3, 7, 16)):
        d = 10 * k - 2 * q
        assert d == expected_d
        for m in range(0, 25):
            for a in range(0, 40):
                if 14 * a <= d + 12 * m:
                    assert a - m <= 1, (k, q, m, a, d)
                    if m >= 2:
                        assert a <= m, (k, q, m, a, d)

    # Check the weighted-deletion algebra at scale: substitute the smallest
    # allowed h=q-a-o-m. This is the sharp boundary of the proof inequalities.
    for q in range(0, 30):
        for k in range(0, 15):
            for a in range(0, 20):
                for o in range(0, 2 * a + 1):
                    for m in range(0, 10):
                        h = max(0, q - a - o - m)
                        if h >= q - a - o - m and o <= 2 * a:
                            if 10 * (q + k) >= 30 * a + 10 * o + 12 * h:
                                assert 14 * a <= 10 * k - 2 * q + 12 * m
    print("H1 arithmetic and K=6 Hall thresholds: PASS")


if __name__ == "__main__":
    main()
