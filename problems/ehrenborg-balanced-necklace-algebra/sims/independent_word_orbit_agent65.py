"""Independent exact combinatorial replay for the Q8.1 additive-compound proof.

Checks the binary-weight / four-letter equal-frequency bijection, primitive
rotation classes, and the divisor-inversion factor-degree formula. This is
finite regression evidence, not a replacement for the general proof.
"""
from math import comb


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def mobius(n):
    if n == 1:
        return 1
    sign, p, x = 1, 2, n
    while p * p <= x:
        if x % p == 0:
            x //= p
            sign = -sign
            if x % p == 0:
                return 0
        p += 1
    return -sign if x > 1 else sign


def a060165(n):
    numerator = sum(mobius(n // e) * comb(2 * e, e) for e in divisors(n))
    assert numerator % n == 0
    return numerator // n


def digits4(word, n):
    out = []
    for _ in range(n):
        out.append(word & 3)
        word >>= 2
    return tuple(out)


def rotate4(word, n):
    return (word >> 2) | ((word & 3) << (2 * (n - 1)))


def canonical4(word, n):
    orbit, x = [], word
    for _ in range(n):
        orbit.append(x)
        x = rotate4(x, n)
    return min(orbit), len(set(orbit))


def binary_pair_image(ds):
    pairs = ((0, 0), (1, 1), (0, 1), (1, 0))
    return tuple(bit for digit in ds for bit in pairs[digit])


def check_pair_bijection(n):
    seen = set()
    for word in range(4**n):
        ds = digits4(word, n)
        bits = binary_pair_image(ds)
        assert len(bits) == 2 * n
        assert (sum(bits) == n) == (ds.count(0) == ds.count(1))
        packed = sum(bit << i for i, bit in enumerate(bits))
        assert packed not in seen
        seen.add(packed)
    assert len(seen) == 4**n


def check_rotation_intertwining(n):
    for word in range(4**n):
        bits = binary_pair_image(digits4(word, n))
        next_word = rotate4(word, n)
        next_bits = binary_pair_image(digits4(next_word, n))
        assert next_bits == bits[2:] + bits[:2]


def primitive_orbits(n):
    representatives, primitive_words = set(), 0
    for word in range(4**n):
        ds = digits4(word, n)
        if ds.count(0) != ds.count(1):
            continue
        rep, period = canonical4(word, n)
        if period == n:
            primitive_words += 1
            representatives.add(rep)
    assert primitive_words == n * len(representatives)
    return primitive_words, len(representatives)


def main():
    for n in range(1, 10):
        total_words = sum(
            1 for word in range(4**n)
            if digits4(word, n).count(0) == digits4(word, n).count(1)
        ) if n <= 8 else comb(2 * n, n)
        assert total_words == comb(2 * n, n)
        primitive_words, necklaces = primitive_orbits(n)
        expected_primitive = sum(
            mobius(n // e) * comb(2 * e, e) for e in divisors(n)
        )
        assert primitive_words == expected_primitive
        assert necklaces == a060165(n)
        f2 = {
            e: sum(mobius(e // h) * comb(2 * h, h) for h in divisors(e)) // (2 * e)
            for e in divisors(n)
        }
        f4 = {e: 2 * f2[e] for e in f2}
        assert all(f4[e] == a060165(e) for e in f4)
        assert sum((2 * e) * f2[e] for e in f2) == comb(2 * n, n)
        if n <= 7:
            check_pair_bijection(n)
            check_rotation_intertwining(n)
        print(
            f"d={n}: words={comb(2*n,n)}, primitive={primitive_words}, "
            f"F2-degrees={{{', '.join(f'{2*e}: {f2[e]}' for e in f2)}}}, "
            f"F4-counts={f4}, A060165={necklaces}"
        )


if __name__ == "__main__":
    main()
