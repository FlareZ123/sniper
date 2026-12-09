#!/usr/bin/env python3
"""Exhaustive 3^12 boundary-word and chord certificate, order-20 residue."""
from itertools import product, combinations

B = 12
expected = {
    "012112112112": (((0, 6), (0, 10)), [(), ((0, 10),)]),
    "021121121121": (((0, 2), (0, 6)), [(), ((0, 2),)]),
    "111112112112": ((), [()]),
}
found = {}

def add(A, i, j):
    A[i] |= 1 << j
    A[j] |= 1 << i

def fns_k4free(A):
    for i, j in combinations(range(len(A)), 2):
        c = A[i] & A[j]
        if (A[i] >> j) & 1:
            while c:
                x = (c & -c).bit_length() - 1
                if A[x] & c:
                    return False
                c &= c - 1
        else:
            if c.bit_count() > 2:
                return False
            if c.bit_count() == 2:
                x = (c & -c).bit_length() - 1
                if not A[x] & c:
                    return False
    return True

for w in product(range(3), repeat=B):
    if sum(w) != 15 or any(sum(w[(i+j) % B] for j in range(3)) > 4
                           for i in range(B)):
        continue
    if w != min(w[i:] + w[:i] for i in range(B)):
        continue
    if w.count(2) > 5 or w.count(0) > 2:
        continue
    p, centers, zeros, arcs = 0, [], [], []
    for l in w:
        if l == 2:
            centers.append((p+1) % 5)
        if l == 0:
            zeros.append(p % 5)
        arcs.append({(p+j) % 5 for j in range(l+1)})
        p += l
    if len(set(centers)) != len(centers) or len(set(zeros)) != len(zeros):
        continue
    if not set(zeros) <= set(centers):
        continue
    A = [0] * (5+B)
    for i in range(5):
        add(A, i, (i+1) % 5)
    for i, arc in enumerate(arcs):
        add(A, 5+i, 5+(i+1) % B)
        for v in arc:
            add(A, v, 5+i)
    opts = tuple((i,j) for i,j in combinations(range(B), 2)
                 if not (A[5+i] >> (5+j)) & 1
                 and not any((u-v) % 5 in (0,1,4)
                             for u in arcs[i] for v in arcs[j]))
    good = []
    for bits in range(1 << len(opts)):
        AA = A.copy()
        chords = tuple(e for k,e in enumerate(opts) if (bits >> k) & 1)
        for i,j in chords:
            add(AA, 5+i, 5+j)
        if fns_k4free(AA):
            good.append(chords)
    key = ''.join(map(str, w))
    found[key] = (opts, good)

assert found == expected, found
for w, (opts, good) in sorted(found.items()):
    print(w, "chord options", opts, "surviving sets", good)
print("PASS: 3 cyclic words; 5 compatible chord sets")
