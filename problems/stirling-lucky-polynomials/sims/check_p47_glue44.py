#!/usr/bin/env python3
"""Exact index/threshold regression checks for the P47 eventual-unimodality gluing.

This is not a proof of any cited coefficient theorem; it checks that the
integer comparisons partition without gaps and that each cited theorem is
invoked only inside its stated index band.
"""
LOWER_DEN = 13
INTERIOR_NUM, INTERIOR_DEN = 8191, 16384
A148_NUM, A148_DEN = 4095, 8192


def ceil_half(n: int) -> int:
    return (n + 1) // 2


def classify(n: int, k: int) -> str:
    """Return the boundary/interior theorem used for a_k > a_(k+1)."""
    if LOWER_DEN * k <= n:
        return "A47-lower"
    if INTERIOR_DEN * k <= INTERIOR_NUM * n:
        return "interior"
    if k < ceil_half(n):
        return "A148-upper"
    if n % 2 == 0 and k == n // 2:
        return "A32-even-midpoint"
    return "A100-upper"


def check_one(n: int) -> dict[str, int]:
    counts: dict[str, int] = {}
    for k in range(1, n):
        region = classify(n, k)
        counts[region] = counts.get(region, 0) + 1

        if region == "A47-lower":
            assert 13 * k <= n
            if n >= 156:
                assert 12 * (k + 1) <= n

        elif region == "interior":
            assert 13 * k > n and 16384 * k <= 8191 * n

        elif region == "A148-upper":
            # A148 uses delta=2^-13 and index r=k+1.
            r = k + 1
            assert 16384 * k > 8191 * n
            assert k < ceil_half(n)
            assert 8192 * r >= 4095 * n
            assert r <= (n + 1) // 2

        elif region == "A32-even-midpoint":
            assert n % 2 == 0 and k == n // 2

        elif region == "A100-upper":
            # For j=n-k-1, n-2j is 3 at odd defect-three,
            # and at least 4 in all remaining cases.
            j = n - k - 1
            defect = n - 2 * j
            assert k >= ceil_half(n)
            assert not (n % 2 == 0 and k == n // 2)
            assert defect >= 3
            if defect == 3:
                assert n % 2 == 1 and k == ceil_half(n)
            else:
                assert defect >= 4
        else:
            raise AssertionError(region)

    assert sum(counts.values()) == n - 1
    return counts


def main() -> None:
    total: dict[str, int] = {}
    for n in range(8, 2001):
        for name, count in check_one(n).items():
            total[name] = total.get(name, 0) + count

    # The global cutoff includes all fixed theorem thresholds:
    # A47 plain regime, A148 delta=2^-13, and the even midpoint.
    assert 2**8192 >= 2_000_000
    assert 2**8192 >= 156
    assert 4095 * 16384 < 8191 * 8192

    # Boundary cases immediately adjacent to each partition point.
    for n in (8192, 8193, 16384, 16385, 2000000):
        for k in (1, max(1, n // 13), max(1, n // 2 - n // 16384 - 1),
                  max(1, n // 2 - 1), n // 2, min(n - 1, n // 2 + 1), n - 1):
            if 1 <= k < n:
                check_one(n)

    print("PASS: exact P47 coefficient-index partition for n=8..2000")
    for name in sorted(total):
        print(f"  {name}: {total[name]} comparisons")
    print("PASS: A47 lower, A148 shifted index, A32 even midpoint,")
    print("      A100 defect-three and defect-four index implications")


if __name__ == "__main__":
    main()
