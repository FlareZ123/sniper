#!/usr/bin/env python3
"""Exact rational primal/dual certificates for the Agent 4 profile LP."""
from fractions import Fraction
from itertools import combinations
from agent4_nonzero_singleton_profiles import PROFILES, check_profile, SHAPES

FRACTIONAL = [
    ((4,5,8,12),(5,8),4,12,{6:1,7:1,10:1,11:1,12:1,13:3,14:1,15:1}),
    ((4,5,8,12),(5,8),12,4,{6:1,7:1,10:1,11:1,12:1,13:3,14:1,15:1}),
    ((4,5,8,12),(5,12),4,8,{6:1,7:1,8:1,9:3,10:1,11:1,14:1,15:1}),
    ((4,5,8,12),(5,12),8,4,{6:1,7:1,8:1,9:3,10:1,11:1,14:1,15:1}),
]
DUALS = [
    ((4,5,6,8),(4,5),6,8,(2,8,10),2),
    ((4,5,6,8),(4,5),8,6,(2,8,10),2),
    ((4,5,6,8),(4,6),5,8,(1,8,9),2),
    ((4,5,6,8),(4,6),8,5,(1,8,9),2),
    ((4,5,6,8),(5,6),4,8,(7,8,15),2),
    ((4,5,6,8),(5,6),8,4,(7,8,15),2),
    ((4,5,8,10),(4,5),8,10,(2,8,10),2),
    ((4,5,8,10),(4,5),10,8,(2,8,10),2),
    ((4,5,8,10),(8,10),4,5,(1,4,5),2),
    ((4,5,8,10),(8,10),5,4,(1,4,5),2),
    ((4,5,8,12),(4,5),8,12,(2,8,10),1),
    ((4,5,8,12),(4,5),12,8,(2,8,10),1),
    ((4,5,8,14),(4,5),8,14,(2,8,10),2),
    ((4,5,8,14),(4,5),14,8,(2,8,10),2),
]

UPPER_DUALS = [
    ((4,5,8,12),(5,8),4,12,(1,3,5,7)),
    ((4,5,8,12),(5,8),12,4,(1,3,5,7)),
    ((4,5,8,12),(5,12),4,8,(1,3,13,15)),
    ((4,5,8,12),(5,12),8,4,(1,3,13,15)),
]

AFFINE_CASES = [
    ((4,5,8,12),(5,8),4,12,{6:1,7:1,10:1,11:1,12:1,13:3,14:1,15:1},[
      ((4,6,7,12,15),1),((4,6,7,14,15),-2),((4,6,10,11,14),-1),
      ((4,6,11,14,15),2),((6,7,11,12,14),1),((7,12,13,14,15),1),
      ((9,10,11,12,13),3),((9,10,11,12,15),-2),((9,10,12,13,15),2),
      ((9,10,12,14,15),-1),((9,11,12,13,14),-2),((10,11,12,13,15),-3),
      ((10,11,12,14,15),1),((10,11,13,14,15),2)]),
    ((4,5,8,12),(5,12),4,8,{6:1,7:1,8:1,9:3,10:1,11:1,14:1,15:1},[
      ((4,6,7,8,11),-1),((4,6,7,9,10),2),((4,6,7,9,11),-1),
      ((4,6,8,9,11),1),((4,7,8,9,11),1),((4,7,9,10,11),-2),
      ((4,8,9,10,11),-2),((4,9,10,11,13),2),((7,8,9,10,11),2),
      ((8,9,10,11,13),-2),((8,9,10,11,15),1),((8,9,10,13,14),1),
      ((8,9,10,14,15),-1),((8,9,11,14,15),1),((9,10,11,14,15),1),
      ((9,10,13,14,15),-1)])
]

def hit(w, g):
    return (w & g).bit_count() % 2 == 1

def placement_set():
    return {(E, C, s, next(g for g in E if g not in C and g != s))
            for E in SHAPES for C in combinations(E, 2) for s in E if s not in C}

def verify_fractional(item):
    E, C, singleton, five, d2 = item
    assert len(C) == 2 and singleton not in C and five not in C and singleton != five
    assert set(C) | {singleton, five} == set(E)
    assert all(v >= 0 for v in d2.values()) and sum(d2.values()) == 10
    for w in range(16):
        H = [g for g in range(4, 16) if hit(w, g)]
        gap2 = (2 * len(H) + 4 * sum(hit(w, g) for g in C)
                - 2 * sum(d2.get(g, 0) for g in H if g not in C))
        bad = any(hit(w, g) for g in C) or (hit(w, singleton) and hit(w, five))
        assert gap2 >= 0
        if bad:
            assert gap2 >= 4, (item, w, gap2)

def verify_dual(item):
    E, C, singleton, five, W, lam = item
    assert len(W) == 3 and lam > 0
    assert len(C) == 2 and singleton not in C and five not in C and singleton != five
    assert set(C) | {singleton, five} == set(E)
    bad_count = sum(any(hit(w, g) for g in C) or
                    (hit(w, singleton) and hit(w, five)) for w in W)
    for g in range(4, 16):
        if g not in C:
            assert sum(hit(w, g) for w in W) >= 2, (item, g)
    rhs = sum((Fraction(sum(hit(w, g) for g in range(4, 16)), 2)
               + sum(hit(w, g) for g in C)) for w in W)
    assert rhs == 10, (item, rhs)
    assert Fraction(bad_count * lam, 2) >= 1
    assert lam * rhs - 10 * lam == 0

def compositions(total, parts):
    """Yield every weak composition of total into parts nonnegative entries."""
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in compositions(total - first, parts - 1):
            yield (first,) + rest

def verify_integer_profile(E, C, singleton, five, values, other_types):
    delta = {g: (-1 if g in C else values[other_types.index(g)])
             for g in range(4, 16)}
    assert sum(delta.values()) == 3
    for w in range(16):
        H = [g for g in range(4, 16) if hit(w, g)]
        gap = sum(1 - 2 * delta[g] for g in H)
        if gap < 0:
            return False
        if gap == 0 and (any(hit(w, g) for g in C) or
                         (hit(w, singleton) and hit(w, five))):
            return False
    return True

def verify_upper_dual(item):
    E, C, singleton, five, W = item
    assert len(W) == 4 and set(C) | {singleton, five} == set(E)
    assert all(any(hit(w, g) for g in C) or
               (hit(w, singleton) and hit(w, five)) for w in W)
    for g in range(4, 16):
        if g not in C:
            assert sum(hit(w, g) for w in W) >= 2
    rhs = sum((Fraction(sum(hit(w, g) for g in range(4, 16)), 2)
               + sum(hit(w, g) for g in C)) for w in W)
    assert rhs == 14

def profile_gap(common, P, w):
    return sum(1 - 2 * (-1 if g in common else 1 if g in P else 0)
               for g in range(4, 16) if hit(w, g))

def verify_affine_combo(item):
    E, C, singleton, five, d2, terms = item
    assert sum(c for P, c in terms) == 2
    assert sum(d2.values()) == 10
    assert all(len(P) == 5 and not (set(P) & set(C)) for P, c in terms)
    for g in range(4, 16):
        if g not in C:
            assert sum(c for P, c in terms if g in P) == d2.get(g, 0), (C, g)
    for w in range(16):
        H = [g for g in range(4, 16) if hit(w, g)]
        affine_gap2 = sum(c * profile_gap(C, P, w) for P, c in terms)
        fractional_gap2 = (2 * len(H) + 4 * sum(hit(w, g) for g in C)
                           - 2 * sum(d2.get(g, 0) for g in H if g not in C))
        assert affine_gap2 == fractional_gap2, (C, w, affine_gap2, fractional_gap2)
        bad = any(hit(w, g) for g in C) or (hit(w, singleton) and hit(w, five))
        if bad:
            assert sum(c for P, c in terms if profile_gap(C, P, w) == 0) == 0, (C, w)

def main():
    integral = set()
    for E, C, singleton, five, plus in PROFILES:
        assert check_profile(E, C, singleton, five, plus, require_three=False)
        integral.add((E, C, singleton, five))
    fractional = set()
    for item in FRACTIONAL:
        verify_fractional(item)
        fractional.add(item[:4])
    dual = set()
    for item in DUALS:
        verify_dual(item)
        dual.add(item[:4])
    for item in UPPER_DUALS:
        verify_upper_dual(item)
    for item in AFFINE_CASES:
        verify_affine_combo(item)
    all_placements = placement_set()
    assert len(all_placements) == 48
    # Exhaust every nonnegative integer shift vector, not only 0/1 five-subsets.
    integer_vectors = 0
    integer_covered = set()
    for E, C, singleton, five in all_placements:
        other_types = [g for g in range(4, 16) if g not in C]
        for values in compositions(5, len(other_types)):
            if verify_integer_profile(E, C, singleton, five, values, other_types):
                integer_vectors += 1
                integer_covered.add((E, C, singleton, five))
    assert integer_vectors == 42 and integer_covered == integral
    assert len(integral) == 30 and len(fractional) == 4 and len(dual) == 14
    assert not (integral & fractional or integral & dual or fractional & dual)
    assert integral | fractional | dual == all_placements
    print("PASS: 30 integral profiles, 4 half-integral profiles, 14 exact dual obstructions.")
    print("PASS: 96,096 nonnegative integer compositions give exactly 42 certificates on 30 placements.")
    print("PASS: four matching dual upper bounds prove the half-integral LP optimum is exactly 2.")
    print("PASS: two signed affine combinations match fractional marginals and cancel forbidden zero-gap incidence.")
    print("PASS: exhaustive disjoint 30+4+14 partition of all 48 ordered placements.")

if __name__ == "__main__":
    main()
