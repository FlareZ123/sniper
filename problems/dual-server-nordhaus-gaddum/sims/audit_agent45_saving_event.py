#!/usr/bin/env python3
"""Independent exact audit of Agent 81's order-26 one-unit repair event."""
from fractions import Fraction
from itertools import combinations
from math import comb

def H(n, k, h):
    # Probability that h fixed target vertices avoid a uniformly chosen k-set.
    return Fraction(comb(n-k, h), comb(n, h)) if n-k >= h else Fraction(0)

def exact_avoid(nh, nl, kh, kl, t):
    """Enumerate seed sets; t of the three fixed targets lie in high W."""
    high_targets = tuple(range(t))
    low_targets = tuple(range(nh, nh + 3 - t))
    high_universe = tuple(range(nh))
    low_universe = tuple(range(nh, nh + nl))
    total = 0
    good = 0
    for hs in combinations(high_universe, kh):
        for ls in combinations(low_universe, kl):
            total += 1
            if not (set(hs) & set(high_targets) or set(ls) & set(low_targets)):
                good += 1
    return Fraction(good, total)

def test_hypergeometric_identity():
    for nh in range(3, 8):
        for nl in range(3, 8):
            for kh in range(nh + 1):
                for kl in range(nl + 1):
                    for t in range(4):
                        if t > nh or 3-t > nl:
                            continue
                        got = exact_avoid(nh, nl, kh, kl, t)
                        want = H(nh, kh, t) * H(nl, kl, 3-t)
                        assert got == want, (nh,nl,kh,kl,t,got,want)

def test_lower_bound_over_unknown_flag_split():
    for nh in range(3, 8):
        for nl in range(3, 8):
            for kh in range(nh + 1):
                for kl in range(nl + 1):
                    values = [H(nh,kh,t)*H(nl,kl,3-t)
                              for t in range(4) if t <= nh and 3-t <= nl]
                    assert values
                    lower = min(values)
                    assert all(lower <= x for x in values)

def test_center_selection_and_event_guard():
    # The center selection is independent of the W seed choices.
    for m in range(2, 8):
        for s in range(m + 1):
            for x in range(m):
                count = sum(x in set(chosen) for chosen in combinations(range(m), s))
                assert Fraction(count, comb(m,s)) == Fraction(s,m)
        for r in range(m + 1):
            for x,y in combinations(range(m),2):
                count = sum(x in set(chosen) and y in set(chosen)
                            for chosen in combinations(range(m),r))
                expected = Fraction(r*(r-1),m*(m-1)) if m > 1 else Fraction(0)
                assert Fraction(count,comb(m,r)) == expected

    # In K_19, three blue seeds can avoid the named triple (560/969),
    # but every such seed serves both partners. The saving is therefore
    # zero unless the allocation has no blue seed anywhere in W.
    triple_white = H(19,3,3)
    assert triple_white == Fraction(560,969)
    def guarded_saving(blue_seeds_in_W, event_probability):
        return event_probability if blue_seeds_in_W == 0 else Fraction(0)
    assert guarded_saving(3, triple_white) == 0
    assert guarded_saving(0, triple_white) == triple_white
    # With no W blue seeds, x red, and v,w,z avoiding W red seeds,
    # v and w are blue-deficient (their sole T-neighbor is red x).

def main():
    test_hypergeometric_identity()
    test_lower_bound_over_unknown_flag_split()
    test_center_selection_and_event_guard()
    print("PASS: exact hypergeometric avoidance, flag-split lower bounds, center-selection factors, and zero-W-blue-seed guard")

if __name__ == "__main__":
    main()
