from fractions import Fraction
from itertools import product
from math import factorial


def A(x, t):
    return Fraction(factorial(t + 1), factorial(x + t + 1))


def B(x, y, t):
    return Fraction(factorial(t + 2), factorial(x + y + t + 2))


def C(x, y, z, t):
    return Fraction(factorial(t + 3), factorial(x + y + z + t + 3))


def F(a, b, c, u, v):
    return (
        A(a, u) * A(b, 0) * A(c, v)
        - B(a, b, u) * A(c, v)
        - A(a, u) * B(b, c, v)
        + C(a, b, c, u + v)
    )


def full_cut_coefficient(profile):
    q = len(profile) - 1
    total = sum(profile) + q + 1
    dp = [Fraction(0) for _ in range(q + 2)]
    dp[0] = Fraction(1)
    prefix = [0]
    for value in profile:
        prefix.append(prefix[-1] + value)
    for j in range(1, q + 2):
        for i in range(1, j + 1):
            length = j - i + 1
            mass = prefix[j] - prefix[i - 1]
            dp[j] += dp[i - 1] * (-1) ** (length - 1) * Fraction(
                factorial(length), factorial(mass + length)
            )
    value = dp[-1] * factorial(total)
    assert value.denominator == 1
    return value.numerator, total


def main():
    mixed = endpoint = profiles = 0
    for a, b, c in product(range(1, 9), repeat=3):
        for u, v in product(range(1, 9), repeat=2):
            value = (
                F(a, b, c, u, v)
                - F(a, b, c, u - 1, v)
                - F(a, b, c, u, v - 1)
                + F(a, b, c, u - 1, v - 1)
            )
            assert value > 0, (a, b, c, u, v, value)
            mixed += 1
        for v in range(1, 9):
            value = F(a, b, c, 0, v) - F(a, b, c, 0, v - 1)
            assert value < 0, (a, b, c, v, value)
            endpoint += 1

    for a, b, c in product(range(1, 7), repeat=3):
        for r, s in product(range(6), repeat=2):
            if r + s == 0:
                continue
            q = 3 + r + s - 1
            profile = [0] * r + [a, b, c] + [0] * s
            value, total = full_cut_coefficient(profile)
            if r and s:
                reduced = (-1) ** (r + s) * (
                    F(a, b, c, r, s)
                    - F(a, b, c, r - 1, s)
                    - F(a, b, c, r, s - 1)
                    + F(a, b, c, r - 1, s - 1)
                )
                assert (value > 0) == ((r + s) % 2 == 0)
            elif r == 0:
                reduced = (-1) ** s * (
                    F(a, b, c, 0, s) - F(a, b, c, 0, s - 1)
                )
                assert (value > 0) == ((s - 1) % 2 == 0)
            else:
                reduced = (-1) ** r * (
                    F(a, b, c, r, 0) - F(a, b, c, r - 1, 0)
                )
                assert (value > 0) == ((r - 1) % 2 == 0)
            assert Fraction(value, factorial(total)) == reduced, (
                profile, value, total, reduced
            )
            profiles += 1

    print(f"PASS: {mixed} strict mixed-difference checks (1<=a,b,c,u,v<=8)")
    print(f"PASS: {endpoint} strict endpoint one-sided-difference checks")
    print(f"PASS: {profiles} full-DP vs boundary-reduction profile checks")
    print("NOTE: finite arithmetic replay only; the manuscript contains the unbounded proof")


if __name__ == "__main__":
    main()
