#!/usr/bin/env python3
"""Independent arithmetic and finite set-family checks for SingletonTriangle115."""
from itertools import combinations

SOURCE_MAIN_REVISION = "82c9d9b9f20ac575a44ec1a53fc93099d2cc91ae"


def main():
    threshold_cases = 0
    for n in range(15, 2001):
        a = (n - 1) // 2
        b = (2 * n + 9) // 5
        if (n % 2 == 1 and n >= 15) or (n % 2 == 0 and n >= 20):
            assert 5 * a > 2 * n + 4, (n, a)
            assert b <= a, (n, a, b)
            assert 5 * b > 2 * n + 4, (n, b)
            threshold_cases += 1
    assert ((26 - 1) // 2) == 12
    assert ((2 * 26 + 9) // 5) == 12

    arm_cases = 0
    for n in range(6, 81):
        for la in range(n - 3):
            for lb in range(n - 3 - la):
                for lc in range(n - 3 - la - lb):
                    s = la + lb + lc
                    if s > n - 4:
                        continue
                    rmax = min(n - s, 3 + la + lb, 3 + la + lc, 3 + lb + lc)
                    assert 5 * rmax <= 2 * n + 9, (n, la, lb, lc, rmax)
                    arm_cases += 1

    family_cases = 0
    for m in range(3, 7):
        edges = list(combinations(range(m), 2))
        for mask in range(1 << len(edges)):
            family = [edges[i] for i in range(len(edges)) if mask & (1 << i)]
            if not family:
                family_cases += 1
                continue
            pairwise_intersecting = all(set(e) & set(f) for e, f in combinations(family, 2))
            if not pairwise_intersecting:
                family_cases += 1
                continue
            common = set(family[0])
            for edge in family[1:]:
                common.intersection_update(edge)
            if not common:
                vertices = sorted(set().union(*(set(e) for e in family)))
                assert len(vertices) == 3, (m, family)
                assert set(family) == set(combinations(vertices, 2)), (m, family)
            family_cases += 1

    print(
        f"PASS: {threshold_cases} threshold cases; {arm_cases} arm-length cases; "
        f"{family_cases} pair-family cases; order 26 gives A=12 and triangle bound 12; "
        f"source revision {SOURCE_MAIN_REVISION}."
    )


if __name__ == "__main__":
    main()
