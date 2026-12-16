#!/usr/bin/env python3
"""Exact arithmetic regression for the F17 double-bearing-normal packing bound."""

def bounds(e):
    if not 0 <= e <= 8:
        raise ValueError(e)
    T = 12 + 18 * e
    zero_point_cap = 307 - (T + 3) // 4
    packing = zero_point_cap // (12 - e)
    collision = 53 - 4 * e
    return zero_point_cap, packing, collision, min(packing, collision)

def run():
    expected = [25, 27, 29, 32, 35, 33, 29, 25, 21]
    for e, answer in enumerate(expected):
        z, p, c, k = bounds(e)
        assert k == answer, (e, z, p, c, k, answer)
        assert k * (12 - e) <= z
        assert 2 * k <= 106 - 8 * e
    print("PASS: exact zero-set and collision packing bounds for e=0..8")

if __name__ == "__main__":
    run()
