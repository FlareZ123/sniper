#!/usr/bin/env python3
"""Replay enlarged asymmetric carry ranges using the original exact DP."""
from variable_parity_layers import primitive_blocks, allocates

def main():
    W = tuple(primitive_blocks(18))
    assert len(W) == len(set(W)) == 6823
    assert sum(w[0] >= -13 for w in W) == 6662
    for lo, hi, expected, odd in [
        (-5, 7, (2118, 1, 24), 1076),
        (-3, 9, (1911, 0, 0), 971),
    ]:
        U = [w for w in W if w[0] >= -13
             and all(x % 2 == 0 or lo <= x <= hi for x in w)]
        F = [w for w in U if not allocates(w, 3)]
        G = [w for w in U if not allocates(w, 2)] if F else []
        assert (len(U), len(F), len(G)) == expected
        assert sum(len(w) % 2 for w in U) == odd
        assert not set(F) & set(G)
        if F:
            assert F == [(-5, -5, -5, 3, 3, 3, 3, 3)]
        for f in F:
            for g in G:
                v = tuple(sorted(f + g))
                assert allocates(v, 3) and allocates(v, 2), (f, g)
        print("PASS odd interval", lo, hi, expected, "odd blocks", odd)
    for a, b, A, k in [(1,17,1,17),(2,16,1,116),(3,15,3,345),(4,14,3,726)]:
        U = [w for w in W if w[0] >= -a and w[-1] <= b]
        assert len(U) == k and all(allocates(w, A) for w in U)
        print("PASS range", -a, b, A, k)
    assert all(allocates((0,), A) for A in (1, 2, 3))

if __name__ == "__main__":
    main()
