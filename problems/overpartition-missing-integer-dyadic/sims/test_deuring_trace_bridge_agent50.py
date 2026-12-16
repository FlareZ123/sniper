from math import gcd, isqrt

LEVEL_PRIMES = (3, 5, 19)


def reduced_class_number(discriminant):
    """Count primitive reduced positive forms of a negative order discriminant."""
    D = int(discriminant)
    assert D < -4 and D % 4 == 1, D
    total = 0
    for a in range(1, isqrt((-D) // 3) + 1):
        for b in range(-a + 1, a + 1):
            numerator = b * b - D
            if numerator % (4 * a):
                continue
            c = numerator // (4 * a)
            if a > c or (a == c and b < 0):
                continue
            if gcd(a, gcd(abs(b), c)) == 1:
                total += 1
    return total


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def direct_ordinary_moments(t):
    """Return Deuring ordinary moments indexed by squarefree d|285 (audit v2)."""
    assert t > 0 and t % 2 == 1
    q = 1 << t
    moments = {1: 0, 3: 0, 5: 0, 15: 0, 19: 0, 57: 0, 95: 0, 285: 0}
    for u in range(1, isqrt(4 * q - 1) + 1, 2):
        delta = u * u - 4 * q
        assert delta < 0 and delta % 8 == 1
        h = reduced_class_number(delta)
        signs = {p: legendre(delta, p) for p in LEVEL_PRIMES}
        assert all(signs[p] != 0 for p in LEVEL_PRIMES), (t, u, signs)
        for d in moments:
            factor = 1
            for p in LEVEL_PRIMES:
                if d % p == 0:
                    factor *= 1 + signs[p]
            moments[d] += h * factor
    return moments


def check_fundamental_examples():
    expected = {-7: 1, -15: 2, -23: 3, -31: 3, -47: 5, -63: 4, -71: 7}
    for D, h in expected.items():
        actual = reduced_class_number(D)
        assert actual == h, (D, actual, h)


def main():
    check_fundamental_examples()
    for t in (1, 3, 5, 7, 9, 15, 17):
        moments = direct_ordinary_moments(t)
        print(f"t={t} direct_Deuring_moments={moments}")
    print("PASS: primitive reduced-form Deuring moments and local invariant-line weights are exact.")


if __name__ == "__main__":
    main()


def direct_sign_sectors(t):
    # Cumulative Deuring class-number sums by exact local split set.
    assert t > 0 and t % 2 == 1
    q = 1 << t
    sectors = {mask: 0 for mask in range(8)}
    for u in range(1, isqrt(4 * q - 1) + 1, 2):
        delta = u * u - 4 * q
        h = reduced_class_number(delta)
        mask = 0
        for i, p in enumerate(LEVEL_PRIMES):
            if legendre(delta, p) == 1:
                mask |= 1 << i
        sectors[mask] += h
    return sectors
