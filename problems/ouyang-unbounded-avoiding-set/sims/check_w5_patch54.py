#!/usr/bin/env python3
"""Exact abstract graph check for W5 D=10 geometric-patch obstruction."""
from itertools import product

def majority(cols):
    D = len(cols)
    for u in range(1 << D):
        free = 0
        private = 0
        for c in cols:
            v = u & c
            if not v:
                free += 1
            elif not v & (v - 1):
                private |= v
        if u.bit_count() + free + private.bit_count() > D:
            return u
    raise AssertionError("no majority occupation")

def no_c4(cols):
    return all((a & b).bit_count() <= 1
               for i, a in enumerate(cols) for b in cols[:i])

def cycle_cols(k, length):
    return [(1 << (i * length + j)) |
            (1 << (i * length + (j + 1) % length))
            for i in range(k) for j in range(length)]

def two_cycles():
    # Physical base-cycle indices 2j=L_j, 2j+1=R_j.
    count = 0
    for m in product(range(3), repeat=10):
        if any(m[i] and m[(i+1)%10] for i in range(10)):
            continue
        cols = cycle_cols(2, 5)
        for i, v in enumerate(m):
            if not v:
                continue
            j = (i+1) % 10
            a, b = 0, 1
            if v == 2:
                a, b = b, a
            if i % 2:
                i2, j2, a, b = j, i, b, a
            else:
                i2, j2 = i, j
            cols[5*b+j2//2] |= 1 << (5*a+i2//2)
        majority(cols)
        count += 1
    assert count == 1025, count
    return count

def one_cycle():
    base = cycle_cols(1, 10)
    opts = [[None, (i,(i+4)%10),(i,(i+5)%10),
             (i+5,(i+9)%10),(i+5,i)] for i in range(5)]
    count = 0
    for choices in product(*opts):
        cols = base.copy()
        for ch in choices:
            if ch is not None:
                i,j = ch
                cols[j] |= 1 << i
        if no_c4(cols):
            majority(cols)
            count += 1
    assert count == 1025, count
    return count

def rotation_check():
    for n,B in ((10,{0,1,3,4,6,7}),
                (20,{0,1,3,4,6,7,9,10,12,13,15,16,18})):
        assert all(not all((i+j)%n in B for j in range(3)) for i in range(n))
        for i in range(n):
            assert sum((i-t)%n in B for t in range(n)) == len(B)
        if n == 20:
            for d in (9,11):
                assert sum((i+d)%n in B for i in B) == 10

if __name__ == "__main__":
    rotation_check()
    print("EXACT PASS two-cycle masks",two_cycles(),
          "one-cycle masks",one_cycle(), "rotation counts verified")
