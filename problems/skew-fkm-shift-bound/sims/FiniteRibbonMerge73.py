"""Exact checks for the finite-size ribbon merge inequality.

For adjacent atoms with row counts u,v and horizontal step sums s,t, the
finite interval-weight quotient in the A73 cube certificate is

  Lambda(u,v;s,t) = C(u+v-1,u) (s+1)...(s+u) (t+1)...(t+v)
                                    / ((s+t+1)...(s+t+u+v)).

The proof note establishes Lambda <= C(2u,u)/4**u for s>=u,t>=v.
The certificate's finite-B prefix correction multiplies this by 1+u/B.
This program independently checks exact rational instances and the resulting
path-matching reserve; it is supporting computation, not the general proof.
"""
from fractions import Fraction
from math import comb, factorial


def merge_weight(u: int, v: int, s: int, t: int) -> Fraction:
    assert u >= 1 and v >= 1 and s >= u and t >= v
    numerator = comb(u + v - 1, u)
    numerator *= factorial(s + u) // factorial(s)
    numerator *= factorial(t + v) // factorial(t)
    denominator = factorial(s + t + u + v) // factorial(s + t)
    return Fraction(numerator, denominator)


def finite_b_weight(u: int, v: int, s: int, t: int, B: int) -> Fraction:
    return merge_weight(u, v, s, t) * Fraction(B + u, B)


def central_binomial(u: int) -> Fraction:
    return Fraction(comb(2 * u, u), 4**u)


def matching_ratios(edges: list[Fraction]) -> list[Fraction]:
    """Ratios Z_j/Z_(j-1), with first edge <=801/1600 and later <=50463/204800."""
    previous, current = Fraction(1), Fraction(1)
    ratios = [current]
    for index, edge in enumerate(edges):
        cap = Fraction(801, 1600) if index == 0 else Fraction(50463, 204800)
        assert 0 <= edge <= cap
        nxt = current - edge * previous
        assert nxt > 0
        previous, current = current, nxt
        ratios.append(current / previous)
        if index == 0:
            assert ratios[-1] >= Fraction(799, 1600)
        elif index == 1:
            assert ratios[-1] >= Fraction(51809, 102272)
        else:
            assert ratios[-1] > Fraction(1, 2)
    return ratios


def check() -> None:
    checked = 0
    for u in range(1, 25):
        for v in range(1, 25):
            corner = merge_weight(u, v, u, v)
            cap = central_binomial(u)
            for s in range(u, u + 9):
                for t in range(v, v + 9):
                    value = merge_weight(u, v, s, t)
                    assert value <= corner, (u, v, s, t, value, corner)
                    assert value <= cap, (u, v, s, t, value, cap)
                    checked += 1
    for u in range(1, 80):
        assert central_binomial(u + 1) < central_binomial(u)
    assert central_binomial(1) == Fraction(1, 2)
    assert central_binomial(5) == Fraction(63, 256)
    assert central_binomial(5) < Fraction(1, 4)
    assert all(central_binomial(u) <= Fraction(63, 256) for u in range(5, 80))

    finite_b_cases = 0
    for m in range(2, 25):
        B = 200 * m**3
        for u in range(1, m + 1):
            for v in range(1, m + 1):
                for s in range(u, u + 5):
                    for t in range(v, v + 5):
                        value = finite_b_weight(u, v, s, t, B)
                        if u >= 5:
                            assert value <= Fraction(50463, 204800) < Fraction(1, 4)
                        else:
                            assert value <= Fraction(801, 1600)
                        finite_b_cases += 1

    # First left atom arbitrary; every later left atom has at least five rows.
    edges = [Fraction(801, 1600), Fraction(50463, 204800)] * 250
    ratios = matching_ratios(edges)
    assert min(ratios[1:]) >= Fraction(799, 1600)
    print(f"PASS exact base merge grid: {checked} rational cases")
    print(f"PASS finite-B merge grid: {finite_b_cases} rational cases")
    print("PASS central-binomial tail: C(2u,u)/4^u <= 63/256 for u>=5")
    print(f"PASS 500-edge path reserve: minimum ratio={float(min(ratios[1:])):.12f}")


if __name__ == "__main__":
    check()
