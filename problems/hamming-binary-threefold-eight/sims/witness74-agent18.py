#!/usr/bin/env python3
"""Exact independent finite certificate: no search or solver needed."""
from collections import Counter

W73 = [0,4,6,11,13,16,19,21,24,27,33,38,43,46,53,55,56,60,62,65,66,71,74,76,82,89,93,94,95,100,101,106,107,108,112,115,119,121,131,138,141,142,147,149,150,158,160,162,167,169,173,180,185,186,187,193,199,200,204,207,209,210,213,214,216,224,226,239,244,250,252,253,255]
W74 = [0,5,10,11,14,17,28,29,31,37,38,43,45,46,48,50,51,52,64,69,71,72,73,82,86,90,91,92,98,102,119,121,123,124,125,130,134,135,137,146,148,152,153,154,159,160,167,168,171,172,179,180,183,190,195,196,201,204,206,209,211,212,223,224,226,229,235,237,239,241,245,248,250,254]

def verify(C, expected_n, expected_hist):
    assert len(C) == len(set(C)) == expected_n
    assert all(0 <= x < 256 for x in C)
    # First method: direct pairwise Hamming distances.
    a = [sum((x ^ y).bit_count() <= 1 for y in C) for x in range(256)]
    # Second method: explicit ball incidence from each selected word.
    b = [0] * 256
    for y in C:
        for x in [y] + [y ^ (1 << j) for j in range(8)]:
            b[x] += 1
    assert a == b
    assert max(a) <= 3 and sum(a) == 9 * expected_n
    hist = tuple(Counter(a)[j] for j in range(4))
    assert hist == expected_hist
    print(f"PASS: mass={expected_n}, ball histogram={hist}, incidences={sum(a)}")

if __name__ == "__main__":
    verify(W73, 73, (3, 21, 60, 172))
    verify(W74, 74, (2, 28, 40, 186))
