#!/usr/bin/env python3
"""Independent exact finite checks supporting the rank-nine terminal audit.

This program does not validate the upstream cover-to-profile reduction.
It uses no imported project code, numerical solver, or floating point.
"""
from collections import Counter
from itertools import combinations, product
import json


def walsh(values):
    out = list(values)
    half = 1
    while half < len(out):
        for start in range(0, len(out), 2 * half):
            for j in range(half):
                a, b = out[start + j], out[start + j + half]
                out[start + j], out[start + j + half] = a + b, a - b
        half *= 2
    return out


def quadratic_tables():
    monomials = [lambda x: 1]
    monomials += [lambda x, i=i: (x >> i) & 1 for i in range(4)]
    monomials += [lambda x, i=i, j=j: ((x >> i) & 1) * ((x >> j) & 1)
                  for i, j in combinations(range(4), 2)]
    truth_masks = []
    for coefficients in range(1 << len(monomials)):
        bits = [sum(m(x) for i, m in enumerate(monomials)
                    if (coefficients >> i) & 1) % 2 for x in range(16)]
        truth_masks.append(sum(bit << x for x, bit in enumerate(bits)))
    assert len(set(truth_masks)) == 2048
    weights = Counter(mask.bit_count() for mask in truth_masks)
    assert weights == {0: 1, 4: 140, 6: 448, 8: 870, 10: 448, 12: 140, 16: 1}
    planes = {sum(1 << x for x in (a, a ^ b, a ^ c, a ^ b ^ c))
              for a in range(16) for b in range(1, 16)
              for c in range(1, 16) if b != c}
    assert len(planes) == 140
    assert {mask for mask in truth_masks if mask.bit_count() == 4} == planes
    caps = [mask for mask in truth_masks if mask.bit_count() == 6]
    signed_checked = 0
    signed_integral = 0
    for mask in caps:
        support = [x for x in range(16) if (mask >> x) & 1]
        assert all(not (plane & mask == plane) for plane in planes)
        assert all(sum(((mask >> x) & 1) * ((mask >> (x ^ t)) & 1)
                       for x in range(16)) == 2 for t in range(1, 16))
        parity_subsets = []
        for subset in range(64):
            points = [x for i, x in enumerate(support) if (subset >> i) & 1]
            xor = 0
            for x in points:
                xor ^= x
            if len(points) % 2 == 0 and xor == 0:
                parity_subsets.append(subset)
        assert parity_subsets == [0, 63]
        for signs in range(64):
            values = [0] * 16
            for i, x in enumerate(support):
                values[x] = -1 if (signs >> i) & 1 else 1
            transformed = walsh(values)
            integral = all(v % 4 == 0 for v in transformed)
            assert integral == (signs.bit_count() % 2 == 1)
            signed_checked += 1
            if integral:
                signed_integral += 1
                normalized = [v // 4 for v in transformed]
                assert max(map(abs, normalized)) == 1
                assert sum(v * v for v in normalized) == 6
                support_mask = sum((v != 0) << x for x, v in enumerate(normalized))
                assert support_mask in caps
    return {"quadratics": len(truth_masks), "weight_distribution": dict(sorted(weights.items())),
            "affine_planes": len(planes), "six_point_caps": len(caps),
            "signed_cap_vectors_checked": signed_checked, "integral_transforms": signed_integral}


def scalar_checks():
    biases = (0, 16, -16, 32, -32, 64, -64, 128, -128)
    counts = {}
    for weight in (28, 32, 36):
        rows = [(a, b, c) for a, b, c in product(biases, repeat=3)
                if b <= a and a + b - c == 256 - 4 * weight]
        for a, b, c in rows:
            rank_two = a == 128 or b == 128 or c == -128
            if weight == 28:
                assert rank_two or (a, b, c) in ((64, 16, -64), (64, 64, -16))
            else:
                assert rank_two or a == 64 or b == 64 or c == -64
        counts[weight] = len(rows)
    pair_rows = 0
    for e, d, b, c in product(range(5), range(5), range(2), range(2)):
        if abs(e - b - d + c) <= 1:
            pair_rows += 1
            assert (e - d) ** 2 - (b - c) * (e - d) <= e % 2 + d % 2 + 2 * ((e == 2) - (d == 2)) ** 2
    gap_rows = 0
    for m in range(2, 9):
        for r in range(2, m):
            distance = 1 << (m - r)
            for excess in range(1, (distance + 1) // 2):
                gap_rows += 1
                assert (distance + excess) ** 2 + ((1 << m) - 1) * excess ** 2 != (1 << m) * (distance + excess)
    assert [n for n in range(7) if (6 * n - 36) % 8 == 0] == [2, 6]
    assert [n for n in range(4, 7) if (6 * n - 36) % 8 == 0] == [6]
    forbidden = []
    for u, v in ((5, 6), (5, -6), (-7, 4), (-7, -4), (9, 4), (9, -4)):
        z = u * v
        minimum = min(abs(u * t + v) for t in range(z - 16, z + 9))
        assert minimum > 60
        forbidden.append(minimum)
    assert forbidden == [76, 116, 144, 88, 184, 256]
    return {"bias_rows_by_weight": counts, "pair_rows": pair_rows,
            "RM_gap_arithmetic_rows": gap_rows, "forbidden_type_minima": forbidden}


def main():
    report = {"status": "PASS", "scope": "Terminal finite identities only; upstream profile coverage not certified",
              "scalars": scalar_checks(), "four_variable_quadratics": quadratic_tables()}
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
