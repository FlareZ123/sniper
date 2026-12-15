"""Independent exact replay of the finite core in the public Chu C13 route.

The general large-span reduction is recorded in priority-adjudication-agent31.md.
This program checks its 1024 boundary instances, every original interval n<=24
(which contains every possible span<19 case when |A|>=n-6), the extremal
construction, and the distance-d matching formula used in the large-span step.
"""
from itertools import combinations


def sum_mask(mask: int) -> int:
    out = 0
    bits = mask
    while bits:
        bit = bits & -bits
        out |= mask << (bit.bit_length() - 1)
        bits ^= bit
    return out


def sum_pair_mask(left: int, right: int) -> int:
    out = 0
    bits = right
    while bits:
        bit = bits & -bits
        out |= left << (bit.bit_length() - 1)
        bits ^= bit
    return out


def diff_mask(mask: int, n: int) -> int:
    reverse = 0
    for x in range(n):
        if (mask >> x) & 1:
            reverse |= 1 << (n - 1 - x)
    return sum_pair_mask(mask, reverse)


def mstd(mask: int, n: int) -> bool:
    return sum_mask(mask).bit_count() > diff_mask(mask, n).bit_count()


def matching_number(m: int, d: int) -> int:
    q, r = divmod(m, d)
    return (d - r) * (q // 2) + r * ((q + 1) // 2)


def check_six_point_lemma() -> None:
    universe = (1 << 6) - 1
    cases = 0
    for x in range(64):
        if not (x & 1):
            continue
        for y in range(64):
            if not (y & 1):
                continue
            p = (sum_pair_mask(x, x) & universe).bit_count()
            q = (sum_pair_mask(y, y) & universe).bit_count()
            c = (sum_pair_mask(x, y) & universe).bit_count()
            assert p + q <= 2 * c, (x, y, p, q, c)
            cases += 1
    assert cases == 1024


def check_small_intervals() -> None:
    checked = 0
    for n in range(16, 25):
        full = (1 << n) - 1
        for holes in range(7):
            for removed in combinations(range(n), holes):
                mask = full
                for h in removed:
                    mask &= ~(1 << h)
                assert not mstd(mask, n), (n, removed)
                checked += 1
    assert checked > 0


def check_construction() -> None:
    for n in range(16, 41):
        mask = (1 << n) - 1
        for h in (3, 5, 6, n - 7, n - 6, n - 5, n - 3):
            mask &= ~(1 << h)
        assert mask.bit_count() == n - 7
        assert sum_mask(mask).bit_count() == 2 * n - 2
        assert diff_mask(mask, n).bit_count() == 2 * n - 3


def check_seven_disjoint_pairs() -> None:
    for m in range(19, 1001):
        for d in range(1, m - 6):
            assert matching_number(m, d) >= 7, (m, d, matching_number(m, d))


def main() -> None:
    check_six_point_lemma()
    check_small_intervals()
    check_construction()
    check_seven_disjoint_pairs()
    print("PASS: 1024 six-point cases; all n=16..24 sets with <=6 holes; construction n=16..40; all distance matchings m=19..1000.")


if __name__ == "__main__":
    main()
