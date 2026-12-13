"""Exact small-state verification of the profile Fourier bound.

For all probability measures with small integer masses on {+/-1}^w,
check the convolution inequality
  mu^{*r}(tau) <= 2^-w + rho^(r-2) (Coll(mu) - 2^-w)
for r >= 4, and the collision bound for r=2.
All arithmetic is rational and every target tau is checked.
"""

from fractions import Fraction


def compositions(total, parts):
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in compositions(total - first, parts - 1):
            yield (first,) + rest


def xor_convolution(mu, r):
    n = len(mu)
    cur = [Fraction(0) for _ in range(n)]
    cur[0] = Fraction(1)
    for _ in range(r):
        nxt = [Fraction(0) for _ in range(n)]
        for a, pa in enumerate(cur):
            if pa:
                for b, pb in enumerate(mu):
                    if pb:
                        nxt[a ^ b] += pa * pb
        cur = nxt
    return cur


def check_measure(counts, r):
    n = len(counts)
    mu = [Fraction(c, sum(counts)) for c in counts]
    fourier = []
    for mask in range(n):
        value = sum(
            mu[g] * (-1 if (mask & g).bit_count() % 2 else 1)
            for g in range(n)
        )
        fourier.append(value)
    rho = max((abs(fourier[a]) for a in range(1, n)), default=Fraction(0))
    collision = sum(p * p for p in mu)
    if r == 2:
        bound = collision
    else:
        bound = Fraction(1, n) + rho ** (r - 2) * (
            collision - Fraction(1, n)
        )
    conv = xor_convolution(mu, r)
    assert all(value <= bound for value in conv), (
        counts, r, rho, collision, conv, bound
    )


if __name__ == "__main__":
    checked = 0
    for w in (1, 2, 3):
        n = 1 << w
        for mass in (1, 2, 3):
            for counts in compositions(mass, n):
                for r in (2, 4, 6):
                    check_measure(counts, r)
                    checked += 1
    print(f"PASS: {checked} exact rational distribution/r combinations")
