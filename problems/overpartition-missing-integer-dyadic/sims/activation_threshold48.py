#!/usr/bin/env python3
"""Exact activation-threshold diagnostics for odd-ray determinant layers.

Uses integer comparisons in Z[sqrt(2)]; no floating point. This verifies
finite instances of the monotone activation theorem and its eight-window
threshold transform. It does not settle the infinite tail.
"""
from functools import lru_cache
from math import isqrt

@lru_cache(maxsize=None)
def odd_divisors(n):
    out = []
    for d in range(1, isqrt(n) + 1, 2):
        if n % d == 0:
            out.append(d)
            if d * d != n and (n // d) % 2:
                out.append(n // d)
    return tuple(out)

def sqrt2_gt(a, b):
    """Exact truth value of sqrt(2)*a > b for integer a,b."""
    if a >= 0:
        if b < 0:
            return True
        return 2 * a * a > b * b
    if b >= 0:
        return False
    return 2 * a * a < b * b

def in_cone(x, y, s, t):
    return x > 2 * y > 0 and x % 2 == 1 and \
        sqrt2_gt(s - y, x + 2 * t) and \
        sqrt2_gt(s + y, x - 2 * t)

@lru_cache(maxsize=None)
def product_tuples(r, sigma):
    H = 1 << r
    out = []
    for Q in range(1, H if sigma == 1 else 3 * H, 2):
        P = H - sigma * Q
        if P <= 0 or P * P <= 2 * Q * Q:
            continue
        for x in odd_divisors(P):
            c = P // x
            for a in odd_divisors(Q):
                b = Q // a
                out.append((x, c, a, b))
    return tuple(out)

def allocation_ok(x, c, a, b, i, q, sigma):
    if q <= i or (2 * a << i) >= x:
        return False
    return in_cone(x, a << i, c << q,
                   sigma * (b << (q - 1 - i)))

def stable_ok(x, c, a, b, i):
    return (2 * (c << i) ** 2) > b * b

def activation_threshold(x, c, a, b, i, sigma, qmax):
    """First q with the exact cone inequality; None if limit rejects."""
    if (2 * a << i) >= x or not stable_ok(x, c, a, b, i):
        return None
    for q in range(i + 1, qmax + 1):
        if allocation_ok(x, c, a, b, i, q, sigma):
            return q
    raise AssertionError((x, c, a, b, i, sigma, qmax))

def layer(r, q, sigma):
    return sum(allocation_ok(x, c, a, b, i, q, sigma)
               for x, c, a, b in product_tuples(r, sigma)
               for i in range(q) if (2 * a << i) < x)

def window_weight(Q, threshold):
    if threshold <= Q:
        return 8
    if threshold <= Q + 7:
        return Q + 8 - threshold
    return 0

def window_odd_offset(Q, threshold):
    return int(threshold in (Q + 1, Q + 3, Q + 5, Q + 7))

def truncated_weight(L, threshold):
    return max(0, L - threshold + 1)

def truncated_parity(L, threshold):
    return int(threshold <= L and (threshold - L) % 2 == 0)

def run(max_r=8):
    tuples_seen = allocations_seen = activations = windows = truncated_windows = 0
    for r in range(1, max_r + 1):
        qmax = 3 * r + 7
        for sigma in (1, -1):
            tuples = product_tuples(r, sigma)
            tuples_seen += len(tuples)
            all_activations = []
            for x, c, a, b in tuples:
                for i in range(r + 1):
                    if (2 * a << i) >= x:
                        continue
                    allocations_seen += 1
                    d = activation_threshold(x, c, a, b, i, sigma, qmax)
                    if d is not None:
                        activations += 1
                        all_activations.append(d)
                    seen_true = False
                    for q in range(i + 1, qmax + 1):
                        now = allocation_ok(x, c, a, b, i, q, sigma)
                        assert not seen_true or now
                        seen_true = seen_true or now
                    assert seen_true == stable_ok(x, c, a, b, i)
            for Q in range(1, qmax + 1):
                direct = sum(layer(r, Q + j, sigma) for j in range(8))
                transformed = sum(window_weight(Q, d) for d in all_activations)
                assert direct == transformed, (r, sigma, Q, direct, transformed)
                odd_offsets = sum(window_odd_offset(Q, d) for d in all_activations)
                assert direct % 2 == odd_offsets % 2, (r, sigma, Q, direct, odd_offsets)
                windows += 1
            for L in range(qmax + 1):
                direct = sum(layer(r, q, sigma) for q in range(1, L + 1))
                transformed = sum(truncated_weight(L, d) for d in all_activations)
                assert direct == transformed, (r, sigma, L, direct, transformed)
                parity_count = sum(truncated_parity(L, d) for d in all_activations)
                assert direct % 2 == parity_count % 2, (r, sigma, L, direct, parity_count)
                truncated_windows += 1
            vals = [layer(r, q, sigma) for q in range(1, qmax + 1)]
            assert vals == sorted(vals), (r, sigma, vals)
            assert vals[-1] == len(all_activations)
    print(f"PASS: r<= {max_r}; {tuples_seen} signed factor tuples; "
          f"{allocations_seen} allocations; {activations} finite activation "
          f"thresholds; {windows} exact eight-window transformations; "
          f"{truncated_windows} truncated-window transformations; "
          "odd-offset parity checks all pass")

if __name__ == "__main__":
    run()
