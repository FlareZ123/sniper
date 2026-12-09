"""Exact independent pairwise Hamming-distance check, no external libraries."""
from itertools import product
from collections import Counter

IDS = (2, 4, 13, 14, 16, 21, 25, 26, 35, 36, 39, 41, 50, 51, 58, 61, 65, 71, 72, 73, 79, 80, 90, 94, 97, 98, 102, 105, 112, 118, 119, 124, 127, 129, 130, 131, 136, 149, 155, 156, 158, 159, 163, 164, 166, 168, 181, 182, 187, 188, 198, 199, 200, 206, 208, 213, 215, 219, 232, 237, 238, 239, 241, 250, 251, 253)
def digits(i):
    return tuple(i // 4**k % 4 for k in range(4))

assert len(IDS) == len(set(IDS)) == 66
assert all(0 <= i < 256 for i in IDS)
C = {digits(i) for i in IDS}
assert len(C) == 66
counts = Counter(sum(sum(a != b for a, b in zip(v, c)) <= 1
                     for c in C)
                 for v in product(range(4), repeat=4))
assert counts == {0: 2, 1: 10, 2: 22, 3: 84, 4: 138}
assert sum(counts.values()) == 256
assert sum(k * v for k, v in counts.items()) == 66 * 13
print("PASS: 66 distinct words, all 256 radius-one balls, histogram", sorted(counts.items()))
