"""Finite arithmetic remainder of the one-omitted-pair line lemma.

The accompanying analytic proof reduces all p >= 17, c >= 5 to
5 <= c <= 14, max(17, 2*c+1) <= p <= 6*c, and inverse multiplier
e in {-5,...,5} excluding 0 and -1. We check every unit e for every integer
modulus in that bounded range, a stronger finite claim than needed.
No inference about larger primes is made by this computation.
"""

from math import gcd


def check():
    cases = 0
    for c in range(5, 15):
        for p in range(max(17, 2*c + 1), 6*c + 1):
            for e in range(-5, 6):
                if e in (0, -1) or gcd(e, p) != 1:
                    continue
                # The forbidden interval is {-j: 1 <= j <= c}.
                # Count its elements whose preimages leave [1,c].
                outside = sum(not (1 <= (-e*j) % p <= c)
                              for j in range(1, c + 1))
                assert outside >= 3, (p, c, e, outside)
                cases += 1
    # The p=13 exception is real and must remain in the finite lane.
    for d in (4, 10):
        assert sum(1 <= d*x % 13 <= 6 for x in range(1, 7)) == 2
    print(f"PASS: {cases} bounded inverse-multiplier cases; p=13 exception retained")


def check_two_omitted():
    """Finite remainder for h=2: p>=19,c>=6 implies three line points."""
    cases = 0
    for c in range(6, 24):
        for p in range(max(19, 2*c+2), 7*(c+1)+1):
            for e in range(-6, 7):
                if e in (0, -1) or gcd(e, p) != 1:
                    continue
                outside = sum(not (1 <= (-e*j) % p <= c)
                              for j in range(1, c+2))
                assert outside >= 4, (p, c, e, outside)
                cases += 1
    # c=5 cannot be excluded uniformly: d=-2 gives just two points.
    assert sum(1 <= (-2*x) % 101 <= 94 for x in range(1, 6)) == 2
    print(f"PASS: {cases} two-omitted-pair cases; c=5 limitation retained")


if __name__ == "__main__":
    check()
    check_two_omitted()
