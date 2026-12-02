#!/usr/bin/env python3
"""Exact screen for the necessary degree/order window in the accompanying proof."""
import argparse

def ln2_bounds(max_degree):
    # L = 2 atanh(1/3); scale by a power of two. All operations exact.
    scale = 1 << (2 * max_degree + 64)
    terms = max_degree + 64
    low = 0
    power3 = 3
    for j in range(terms):
        low += (2 * scale) // ((2 * j + 1) * power3)
        power3 *= 9
    # Positive omitted tail <= (9/4) / 3**(2*terms+1).
    assert 9 * scale < 4 * power3
    return low, low + terms + 1, scale

def ceil_div(a, b):
    return -((-a) // b)

def screen(max_degree):
    assert max_degree >= 32
    low, high, scale = ln2_bounds(max_degree)
    den = 2 * scale
    raw, parity = [], []
    for d in range(32, max_degree + 1):
        a = (1 << (d + 1)) - d - 1
        radius_num = 4600 * d * d * (den >> d)
        nmin = ceil_div(low * a - radius_num, den)
        nmax = (high * a + radius_num) // den
        if nmin <= nmax:
            raw.append((d, nmin, nmax))
            # d*n even, and a simple d-regular graph requires n>=d+1.
            first = max(nmin, d + 1)
            if d % 2:
                first += first % 2
            if first <= nmax:
                parity.append((d, first, nmax))
    return raw, parity

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-degree", type=int, default=4096)
    args = parser.parse_args()
    raw, parity = screen(args.max_degree)
    print("screened degrees:", args.max_degree - 31)
    print("integer windows:", raw)
    print("windows after order/parity tests:", parity)
    if args.max_degree == 4096:
        assert not raw and not parity
