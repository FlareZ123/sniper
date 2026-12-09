"""Exact-integer checks for the balanced-path recurrence and its O(sqrt(s)) bound.

This is a finite reproducibility check, not the proof of the all-s theorem.
The analytic dyadic-band argument is in ../im-results/sublinear-path-baranyai-agent103.md.
"""
from math import isqrt


def ceil_sqrt(n: int) -> int:
    r = isqrt(n)
    return r if r * r == n else r + 1


def ceil_log2(n: int) -> int:
    return (n - 1).bit_length()


def recurrence(s: int):
    q = 4 * s
    k = 3 * s - 1
    above = 0
    below = 0
    while k > s:
        d = q * s // k
        e_raw = q * s // (q - d)
        e = min(q - 1, e_raw)
        k_next = q - 1 - e
        assert 0 <= k_next < k, (s, k, d, e, k_next)
        if k > 2 * s:
            u = k - 2 * s
            a = u - u * u // (2 * s + u)
            b = a - a * a // (2 * s + a)
            assert k_next == 2 * s + b - 1, (s, k, k_next, a, b)
            assert u - (b - 1) == 1 + u * u // (2 * s + u) + a * a // (2 * s + a)
            assert u - (b - 1) >= max(1, u * u // (3 * s))
            above += 1
        else:
            v = 2 * s - k
            a = v + v * v // (2 * s - v)
            b = a + a * a // (2 * s - a)
            v_next = min(2 * s, 1 + b)
            assert k_next == 2 * s - v_next, (s, k, k_next, a, b, v_next)
            assert v_next - v >= max(1, v * v // (2 * s))
            below += 1
        k = k_next
    return above, below, 2 * (above + below) + 2


def main():
    max_s = 20_000
    worst_ratio = (0.0, None)
    for s in range(1, max_s + 1):
        above, below, length = recurrence(s)
        m3, m2, j = ceil_sqrt(3 * s), ceil_sqrt(2 * s), ceil_log2(s)
        bound = min(4 * s, 6 * (m3 + m2) + 4 * j + 6)
        assert length <= bound, (s, above, below, length, bound)
        ratio = length / (s ** 0.5)
        if ratio > worst_ratio[0]:
            worst_ratio = (ratio, s)
    print(f"verified s=1..{max_s}")
    print("largest observed L_s/sqrt(s):", round(worst_ratio[0], 6), "at s=", worst_ratio[1])
    for s in (1, 2, 3, 10, 100, 1000, 10000, max_s):
        above, below, length = recurrence(s)
        m3, m2, j = ceil_sqrt(3 * s), ceil_sqrt(2 * s), ceil_log2(s)
        bound = min(4 * s, 6 * (m3 + m2) + 4 * j + 6)
        print(f"s={s:6d}  above={above:4d}  below={below:4d}  L={length:5d}  bound={bound:5d}")


if __name__ == "__main__":
    main()
