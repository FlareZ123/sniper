#!/usr/bin/env python3
"""Independent finite regressions for rank-switch bundle/payment lemmas."""
from fractions import Fraction
from itertools import product


def ordered_unit_bundles(stock, base=2):
    """Return disjoint ordered groups, each of total dyadic mass 2^-base."""
    carry = []
    for rank in range(len(stock) - 1, base, -1):
        groups = carry + [(rank,)] * stock[rank]
        carry = [groups[i] + groups[i + 1]
                 for i in range(0, len(groups) - 1, 2)]
    return carry + [(base,)] * stock[base]


def expand(stock):
    out = [0] * (len(stock) + 1)
    for rank, count in enumerate(stock):
        out[rank] += count
        out[rank + 1] += count
    return out


def pay(stock, units, threshold=6):
    bundles = ordered_unit_bundles(stock)
    high_units = sum((Fraction(stock[r], 2 ** (r - 2))
                      for r in range(threshold, len(stock))), Fraction())
    selected = [0] * len(stock)
    if high_units >= units:
        for bundle in bundles[:units]:
            for rank in bundle:
                selected[rank] += 1
        return selected, True
    remaining = units
    if stock[0] and remaining >= 4:
        selected[0] = 1
        remaining -= 4
    z = min(remaining, len(bundles))
    if (remaining - z) % 2:
        z -= 1
    assert z >= 0 and (remaining - z) % 2 == 0
    for bundle in bundles[:z]:
        for rank in bundle:
            selected[rank] += 1
    selected[1] += (remaining - z) // 2
    assert all(selected[r] <= stock[r] for r in range(len(stock)))
    return selected, False


def mass_units(stock):
    return (4 * stock[0] + 2 * stock[1]
            + sum((Fraction(stock[r], 2 ** (r - 2))
                   for r in range(2, len(stock))), Fraction()))


def test_ordered_bundle_prefixes():
    profiles = 0
    for max_rank in range(2, 8):
        for counts in product(range(4), repeat=max_rank - 1):
            stock = [0, 0, *counts]
            bundles = ordered_unit_bundles(stock)
            assert all(sum((Fraction(1, 2 ** r) for r in b), Fraction())
                       == Fraction(1, 4) for b in bundles)
            total = sum((Fraction(stock[r], 2 ** (r - 2))
                         for r in range(2, len(stock))), Fraction())
            assert len(bundles) == total.numerator // total.denominator
            for threshold in range(2, max_rank + 1):
                tail = sum((Fraction(stock[r], 2 ** (r - 2))
                            for r in range(threshold, len(stock))), Fraction())
                prefix = tail.numerator // tail.denominator
                assert all(min(bundle) >= threshold
                           for bundle in bundles[:prefix]), (
                               stock, threshold, bundles, prefix)
            profiles += 1
    return profiles


def test_payment_and_axis_invariant():
    cases = 0
    for max_parent_rank in range(2, 7):
        for tail in product(range(3), repeat=max_parent_rank - 1):
            for axis in (0, 1):
                parent = (axis,) + tail
                if axis and not any(tail):  # sole-axis exact-Parikh case
                    continue
                if axis and tail[0] == 0:  # no rank-one survivor
                    continue
                stock = expand(list(parent))
                for units in range(int(mass_units(stock)) + 1):
                    selected, high = pay(stock, units)
                    assert mass_units(selected) == units
                    assert all(selected[r] <= stock[r]
                               for r in range(len(stock)))
                    if high:
                        assert all(selected[r] == 0
                                   for r in range(min(6, len(selected))))
                    if stock[0] and units < 4:
                        assert stock[1] - selected[1] >= 1
                    cases += 1
    return cases


def test_sole_axis_next_level():
    # At bias t=1/4, relative to the sole a^k cylinder, B=0,1,2,3
    # next-level words have weights 1,3,9,27 in quarter units.
    cases = 0
    for n0, n1, n2, n3 in product(range(2), range(5), range(2), range(2)):
        if n0 + 3*n1 + 9*n2 + 27*n3 <= 4:
            assert n2 == 0 and n3 == 0 and n1 <= 1
            # At depth k+1, the sole axis expands to one rank-0
            # coin (4 units) and one rank-1 coin (2 units).
            assert 4*n0 + 2*n1 <= 6
            cases += 1
    assert cases == 4  # empty, pure-a, one rank-one, or both
    return cases



def test_first_defect_axis_payment():
    # J_{e-1}=0 and J_e=H_e-v_e=h>0 imply H_e>=1.
    for h in range(1,8):
        for v in range(8):
            H = h + v
            assert H >= 1
    # Axis + one pre-existing rank-one root expands to n1>=2 and U>=1.
    # Every demand w<4 is payable with at most one rank-one coin,
    # leaving a rank-one survivor.
    cases = 0
    for n1 in range(2,8):
        for U in range(1,8):
            for w in range(4):
                if w == 0:
                    z, t = 0, 0
                elif w == 1:
                    z, t = 1, 0
                elif w == 2:
                    z, t = 0, 1
                else:
                    z, t = 1, 1
                assert z <= U and t <= n1
                assert z + 2*t == w
                assert n1 - t >= 1
                cases += 1
    return cases

def test_reflected_deletion():
    cases = 0
    for H, v, previous, rank_two in product(
            range(-8, 9), range(9), range(9), range(9)):
        deleted_one = max(0, -(H + previous))
        remaining_one = H + previous + deleted_one
        deleted_two = max(0, v - remaining_one - rank_two)
        assert deleted_one + deleted_two <= max(0, v - H)
        cases += 1
    return cases


if __name__ == "__main__":
    a = test_ordered_bundle_prefixes()
    b = test_payment_and_axis_invariant()
    c = test_sole_axis_next_level()
    d = test_first_defect_axis_payment()
    e = test_reflected_deletion()
    print(f"PASS: {a} ordered-bundle profiles; {b} exact-payment cases; "
          f"{c} sole-axis cases; {d} first-defect payment cases; {e} reflected-deletion cases")
