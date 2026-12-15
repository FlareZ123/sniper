"""Independent exact regression for the pointwise XOR representation formula."""
from itertools import accumulate


def multiplicity(s, z):
    if z == 0:
        return s
    b = 1 << (z.bit_length() - 1)
    u = s % (2 * b)
    return s - u + 2 * max(0, u - b)


def threshold(s, h):
    if h == 0:
        return 0
    b = 1 << (h.bit_length() - 1)
    u = s % (2 * b)
    v = max(0, u - b)
    g = u * u if u <= b else b * b + v * v + 2 * v * (h - b)
    return (s - u) * h + g


def main():
    # Independently enumerate the literal ordered pairs, not the recurrence.
    N = 1024
    pointwise = cumulative = extremal = 0
    for s in range(257):
        hist = [0] * N
        for x in range(s):
            for y in range(s):
                hist[x ^ y] += 1
        assert sum(hist) == s * s
        for z, count in enumerate(hist):
            assert multiplicity(s, z) == count, (s, z, count)
            pointwise += 1
        assert all(a >= b for a, b in zip(hist, hist[1:]))
        prefix = [0] + list(accumulate(hist))
        for h, count in enumerate(prefix):
            assert threshold(s, h) == count, (s, h, count)
            cumulative += 1
        # All t-element target sets have sums between the two monotone ends.
        for t in (0, 1, 7, 64, 257, 1024):
            chosen = [(i * 193 + 17) % N for i in range(t)]
            assert len(set(chosen)) == t
            total = sum(hist[z] for z in chosen)
            assert s * s - prefix[N - t] <= total <= prefix[t]
            extremal += 1
    # Extra arbitrary-scale boundary checks; x range remains genuinely small.
    for s in (0, 1, 2, 63, 64, 65, 257, 4095):
        for k in (0, 1, 7, 8, 11, 12, 31, 63, 127):
            b = 1 << k
            for z in sorted({b, b + (b // 2), 2 * b - 1}):
                expected = sum((x ^ z) < s for x in range(s))
                assert multiplicity(s, z) == expected, (s, z, expected)
                pointwise += 1
    print(f'PASS pointwise={pointwise} cumulative={cumulative} extremal={extremal}')


if __name__ == '__main__':
    main()
