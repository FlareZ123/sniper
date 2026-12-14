#!/usr/bin/env python3
"""Exact min-sum reduction and finite diagnostics for punctured near-hooks."""
from functools import lru_cache
from fractions import Fraction
from math import comb, factorial

def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out

def add(a, b):
    out = [0] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, x in enumerate(b):
        out[i] += x
    return out

def near_hook_omega(t, a, b):
    if t <= 0:
        return 0
    total = 0
    for k in range(1, t + 1):
        top = comb(t + a - 2, a - 1) - comb(t - k + a - 2, a - 1)
        bot = comb(t + b, b + 1) - comb(t - k + b, b + 1)
        total += top * bot
    return total

def polynomial_from_values(values):
    diffs = list(values)
    deltas = []
    while diffs:
        deltas.append(diffs[0])
        diffs = [diffs[i + 1] - diffs[i] for i in range(len(diffs) - 1)]
    out = [Fraction(0)]
    falling = [Fraction(1)]
    fact = 1
    for k, delta in enumerate(deltas):
        if k:
            falling = [Fraction(x) for x in mul(falling, [-(k - 1), 1])]
            fact *= k
        out = add(out, [Fraction(delta, fact) * x for x in falling])
    return out

def divide_monic(poly, divisor):
    rem = [Fraction(x) for x in poly]
    div = [Fraction(x) for x in divisor]
    quotient = [Fraction(0)] * (len(rem) - len(div) + 1)
    while len(rem) >= len(div):
        c = rem[-1] / div[-1]
        k = len(rem) - len(div)
        quotient[k] = c
        for i, x in enumerate(div):
            rem[k + i] -= c * x
        while rem and rem[-1] == 0:
            rem.pop()
    return quotient, rem

def height_word(cap):
    out = [1]
    for shift in range(cap + 1):
        out = mul(out, [shift, 1])
    return out

def linear_extension_polynomial(a, b):
    # Row-major labels: A_1,...,A_(a-1), B_1, C, B_2,...,B_(b+1).
    cells = [*(('A', i) for i in range(a - 1)), ('B', 1), ('C', 0),
             *(('B', i) for i in range(2, b + 2))]
    n = len(cells)
    idx = {cell: i for i, cell in enumerate(cells)}
    pred = [0] * n
    for i in range(1, a - 1):
        pred[idx[('A', i)]] |= 1 << idx[('A', i - 1)]
    for i in range(2, b + 2):
        pred[idx[('B', i)]] |= 1 << idx[('B', i - 1)]
    pred[idx[('C', 0)]] |= 1 << idx[('A', 0)]
    pred[idx[('C', 0)]] |= 1 << idx[('B', 1)]

    @lru_cache(None)
    def dp(mask, last):
        if mask == (1 << n) - 1:
            return (1,)
        out = [0] * (n + 1)
        for k in range(n):
            if mask >> k & 1 or pred[k] & mask != pred[k]:
                continue
            descent = int(last >= 0 and last > k)
            tail = dp(mask | (1 << k), k)
            for d, count in enumerate(tail):
                if count:
                    out[d + descent] += count
        while len(out) > 1 and out[-1] == 0:
            out.pop()
        return tuple(out)

    descents = dp(0, -1)
    result = [0]
    for d, count in enumerate(descents):
        word = [1]
        for j in range(n):
            word = mul(word, [j - d, 1])
        result = add(result, [count * x for x in word])
    return result

def check():
    cases = independent = 0
    for a in range(3, 21):
        for b in range(0, 21):
            n = a + b + 1
            cap = max(a - 2, b)
            values = [near_hook_omega(t, a, b) for t in range(n + 1)]
            omega = polynomial_from_values(values)
            normalized = [x * factorial(n) for x in omega]
            quotient, remainder = divide_monic(normalized, height_word(cap))
            assert not remainder, (a, b, "height factor did not divide")
            assert all(x.denominator == 1 and x >= 0 for x in quotient), (a, b, quotient)
            assert len(quotient) - 1 == min(a, b + 2)
            if n <= 12:
                assert [Fraction(x) for x in linear_extension_polynomial(a, b)] == normalized
                independent += 1
            cases += 1
    print(f"PASS exact min-sum quotient diagnostic: {cases} pairs")
    print(f"PASS independent linear-extension reconstruction: {independent} pairs")
    print("Observed, not proved: every quotient coefficient is nonnegative.")

if __name__ == "__main__":
    check()
