#!/usr/bin/env python3
"""Independent differential audit of the exponent-seven adjacent support census."""
from dyadic7_adjacent45 import PROFILES, cover, special
from dyadic_exact6_agent49 import twist, exclude
from dyadic_fastcheck45 import FastCheck, expand_bits
from dyadic_residual62 import check as inherited_check

def main(new_engine, reference_engine):
    total = 0
    structural_extras = {}
    for profile in PROFILES:
        b, p, a, q, target = profile
        t1, n1, minima1 = cover.search(b, p, a, q, target, new_engine)
        t2, n2, minima2 = cover.search(b, p, a, q, target, reference_engine)
        assert t1 == t2 == target, (profile, t1, t2)
        direct = cover.expand(b, p, a, q, target, minima1)
        reference = cover.expand(b, p, a, q, target, minima2)
        assert direct == reference, (profile, len(direct), len(reference))
        fc = FastCheck(b, p, a, q)
        bit_masks = expand_bits(b, p, a, q, target, minima1, fc)
        decoded = {frozenset(fc.tuple(m)) for m in bit_masks}
        assert decoded == direct, (profile, len(decoded), len(direct))
        for support in direct:
            exact_status = exclude(support, b, p, a, q)
            if exact_status == "surviving":
                exact_status = special(support, b, p, a, q) or exact_status
            fast_status = fc.structural(fc.tobits(support)) or "surviving"
            if exact_status not in ("surviving", "linear"):
                assert fast_status != "surviving", ("missing structural exclusion", profile, sorted(support), exact_status)
            elif exact_status == "surviving" and fast_status != "surviving":
                structural_extras[fast_status] = structural_extras.get(fast_status, 0) + 1
            assert twist(support) in direct, ("twist closure", profile, sorted(support))
            assert frozenset(fc.tuple(fc.twist(fc.tobits(support)))) == twist(support)
        # Compare the optimized integer eliminator with the original Fraction
        # eliminator on a deterministic, evenly spaced sample of every profile.
        ordered = sorted(direct, key=lambda s: tuple(sorted(s)))
        sample_count = min(128, len(ordered))
        indices = sorted({i * (len(ordered) - 1) // max(1, sample_count - 1)
                          for i in range(sample_count)}) if ordered else []
        for i in indices:
            support = ordered[i]
            mask = fc.tobits(support)
            fast = fc.check(mask)
            exact = inherited_check(support, b, p, a, q)
            assert fast == bool(exact), ("linear differential", profile, sorted(support), fast, exact)
        total += len(direct)
        print("PASS", profile, "new_nodes", n1, "reference_nodes", n2,
              "minimal", len(minima1), "strict_masks", len(direct),
              "linear_samples", len(indices), flush=True)
    print("STRUCTURAL EXTRA EXCLUSIONS", structural_extras, flush=True)
    print("ADJACENT DIFFERENTIAL PASS; strict masks", total, flush=True)

if __name__ == "__main__":
    import sys
    main(sys.argv[1], sys.argv[2])
