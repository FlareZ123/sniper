#!/usr/bin/env python3
"""Exact compatibility test for the 13 one-sided MAK candidates and mirrors.

The candidates are the all-order left-anchored functions in
singly-anchored-mak-agent17.md, Section 3. This tests additive superpositions
with their positional-reversal mirrors. It does NOT classify arbitrary
simultaneous corrections.
"""
from collections import Counter
from itertools import permutations

def inv(w):
    return sum(w[i] > w[j] for i in range(len(w)) for j in range(i + 1, len(w)))

def mak(w):
    n = len(w)
    q = 0
    for i in range(n - 1):
        if w[i] > w[i + 1]:
            q += sum(w[j] < w[i] for j in range(i + 2, n))
            q += sum(w[j] < w[i + 1] for j in range(i))
    return q + sum(w[i] > w[i + 1] for i in range(n - 1))

def q_kernel(w):
    n = len(w)
    q = 0
    for i in range(n - 1):
        if w[i] > w[i + 1]:
            q += sum(w[j] < w[i] for j in range(i + 2, n))
            q += sum(w[j] < w[i + 1] for j in range(i))
    return q

def left_table(w):
    n = len(w)
    a, b = w[0], w[1]
    v = w[1:]
    L, H = a, n - 1 - a
    I = int(b < a)
    ch_l = ch_lh = d_h = d_l = 0
    for x, y in zip(v, v[1:]):
        if x >= a and y < a:
            ch_l += 1
        if x < a and y >= a:
            ch_lh += 1
        if x >= a and y >= a and x > y:
            d_h += 1
        if x < a and y < a and x > y:
            d_l += 1
    k_l = d_l + ch_l
    k = k_l + d_h
    return [
        L,
        L * I + ch_l,
        L * I + ch_lh,
        L if I == 0 else H + b + 1,
        k_l + (H + 1) * I,
        L - ch_l + d_h,
        L * I + d_h,
        b - a - 1 if I == 0 else L,
        k - L + (L + 1) * I + ch_l,
        I + 2 * ch_l + d_h,
        k - L + (L + 1) * I + ch_lh,
        b - a - 1 if I == 0 else H + b + 1,
        (2 * L + 1) * I + H - L - 1 - d_h,
    ]

def left_candidate(w, index):
    return mak(w[1:]) + left_table(w)[index]

def target(n):
    return Counter(inv(w) for w in permutations(range(n)))

def evaluate_order_four():
    words = list(permutations(range(4)))
    target_hist = target(4)
    survivors = []
    min_histogram_defect = 10**9
    for i in range(13):
        for j in range(13):
            scores = [
                left_candidate(w, i)
                + left_candidate(tuple(reversed(w)), j)
                - q_kernel(w)
                for w in words
            ]
            histogram = Counter(scores)
            defect = sum(abs(histogram[k] - target_hist[k]) for k in range(7))
            min_histogram_defect = min(min_histogram_defect, defect)
            if histogram == target_hist:
                survivors.append((i + 1, j + 1))
    return survivors, min_histogram_defect

if __name__ == "__main__":
    survivors, defect = evaluate_order_four()
    assert not survivors
    assert defect == 9
    print("S4 additive-superposition survivors:", survivors)
    print("minimum L1 histogram defect:", defect)
