#!/usr/bin/env python3
"""Independent exact scalar checks for the high-excess restoration addendum.

This is not a support census or a full-table search.  The physical saturated
row lemma and the contradiction in the two surviving scalar cases are proved
in restoration-tail-agent101.md.
"""

import itertools
import json


PROFILES = {
    "A": (0, 1, 1, 2, 2, 2, 3, 3),
    "C": (1, 1, 1, 1, 2, 2, 2, 4),
}


def choose2(n):
    return n * (n - 1) // 2


def labelled_profiles():
    for name, profile in PROFILES.items():
        for star in sorted(set(profile)):
            tail = list(profile)
            tail.remove(star)
            yield name, (star, *tail)


def restorations(e, rescue, total):
    for selected in itertools.combinations_with_replacement(range(8), total):
        f = tuple(selected.count(z) for z in range(8))
        if all(f[z] <= e[z] - (rescue == z) for z in range(8)):
            yield f


def scalar_cost(name, e, rescue, f):
    phi = sum(f[z] * (6 - e[z] + (rescue == z)) + choose2(f[z])
              for z in range(8))
    forced_incoming_star = name == "A" or e[0] != 4
    sigma_min = int(forced_incoming_star and rescue != 0)
    rescue_min = 0 if rescue is None else 11 - e[rescue]
    return phi + f[0] + sigma_min, rescue_min, phi, sigma_min


def main():
    f2_checks = 0
    f1_checks = 0
    exceptions = set()
    labelled_exceptions = 0
    no_rescue_checks = 0

    for name, e in labelled_profiles():
        rescues = [None] + [z for z in range(8) if e[z] > 0]
        for rescue in rescues:
            for f in restorations(e, rescue, 2):
                cost, rescue_min, _, _ = scalar_cost(name, e, rescue, f)
                for excess in range(7, 13):
                    f2_checks += 1
                    assert excess < rescue_min or excess + cost > 12

            for f in restorations(e, rescue, 1):
                cost, rescue_min, phi, sigma_min = scalar_cost(name, e, rescue, f)
                for excess in range(10, 13):
                    f1_checks += 1
                    if excess >= rescue_min and excess + cost <= 12:
                        assert name == "C" and excess == 10
                        assert rescue == 0 and e[0] in (1, 2)
                        assert f[e.index(4)] == 1 and f[0] == 0
                        assert phi == 2 and sigma_min == 0
                        assert excess + cost == 12
                        labelled_exceptions += 1
                        exceptions.add((e[0], rescue_min, excess - rescue_min))

            if rescue is None:
                threshold_two = 6 if name == "A" or e[0] == 4 else 7
                threshold_one = 9 if name == "A" else 10
                for total, threshold in ((2, threshold_two), (1, threshold_one)):
                    for f in restorations(e, rescue, total):
                        cost, _, _, _ = scalar_cost(name, e, rescue, f)
                        for excess in range(threshold, 13):
                            no_rescue_checks += 1
                            assert excess + cost > 12

    assert exceptions == {(1, 10, 0), (2, 9, 1)}

    # Scalar core of the saturated-row source count.  If star is in S_b,
    # all zero-source targets lie outside S_b and hence are nonstar.  If
    # star is absent, at most k<=H_star zero-source cells target star.
    saturated_checks = 0
    for star_in_support in (0, 1):
        for star_mass in range(7):
            zero_floor = 2 + star_mass - int(star_in_support and star_mass > 0)
            for incoming_star in range(star_mass + 1):
                nonstar_floor = zero_floor if star_in_support else zero_floor - incoming_star
                assert nonstar_floor >= 2
                saturated_checks += 1

    result = {
        "status": "PASS",
        "labelled_profile_variants": sum(1 for _ in labelled_profiles()),
        "C_ge_7_two_restoration_checks": f2_checks,
        "C_ge_10_one_restoration_checks": f1_checks,
        "no_rescue_threshold_checks": no_rescue_checks,
        "saturated_row_scalar_checks": saturated_checks,
        "labelled_scalar_exceptions": labelled_exceptions,
        "scalar_exceptions_requiring_physical_lemma": [
            {"star_deficit": star, "star_rescue_excess": charge,
             "remaining_nonstar_excess": residual,
             "C": 10, "restored_deficit": 4, "restorations": 1,
             "sigma": 0, "D": 0}
            for star, charge, residual in sorted(exceptions)
        ],
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
