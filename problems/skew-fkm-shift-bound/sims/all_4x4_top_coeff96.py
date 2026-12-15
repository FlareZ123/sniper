#!/usr/bin/env python3
"""Exact count of cap-one Y-shift obstructions from the top separated coefficient for all 4+4 fences."""
from math import factorial, prod

def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for x in range(n + 1):
        for tail in compositions(n - x, k - 1):
            yield (x,) + tail

def groups(profile, mask):
    out, m, k = [], 0, 0
    for i, a in enumerate(profile):
        m += a
        k += 1
        if i == 4 or (mask >> i) & 1:
            out.append((m, k))
            m = k = 0
    return out

def top_coefficient(profile):
    total = 0
    for mask in range(16):
        gs = groups(profile, mask)
        den = prod(factorial(m + k) for m, k in gs)
        assert factorial(9) % den == 0
        weight = (factorial(9) // den) * prod(factorial(k) for _, k in gs)
        total += (-1) ** (4 - mask.bit_count()) * weight
    return total

def main():
    profiles = list(compositions(4, 5))
    assert len(profiles) == 70
    values = {a: top_coefficient(a) for a in profiles}
    negative = [(a, v) for a, v in values.items() if v < 0]
    positive = [(a, v) for a, v in values.items() if v > 0]
    zero = [(a, v) for a, v in values.items() if v == 0]
    assert len(negative) == 39 and len(positive) == 31 and not zero
    assert values[(1, 1, 0, 1, 1)] == -1104
    assert all(values[a] == values[a[::-1]] for a in profiles)
    expected = [
      ((0,0,0,0,4),-96),((0,0,1,0,3),-96),((0,0,1,1,2),-1104),
      ((0,0,1,2,1),-1464),((0,0,1,3,0),-636),((0,0,2,0,2),-96),
      ((0,0,2,1,1),-1464),((0,0,2,2,0),-888),((0,0,3,1,0),-384),
      ((0,1,0,0,3),-600),((0,1,1,0,2),-432),((0,1,2,0,1),-288),
      ((0,1,3,0,0),-384),((0,2,0,0,2),-1104),((0,2,1,0,1),-960),
      ((0,2,2,0,0),-888),((0,3,0,0,1),-708),((0,3,1,0,0),-636),
      ((1,0,0,1,2),-72),((1,0,0,2,1),-1104),((1,0,0,3,0),-708),
      ((1,0,1,1,1),-1104),((1,0,1,2,0),-960),((1,0,2,1,0),-288),
      ((1,1,0,0,2),-744),((1,1,0,1,1),-1104),((1,1,1,0,1),-1104),
      ((1,1,2,0,0),-1464),((1,2,0,0,1),-1104),((1,2,1,0,0),-1464),
      ((2,0,0,1,1),-744),((2,0,0,2,0),-1104),((2,0,1,1,0),-432),
      ((2,0,2,0,0),-96),((2,1,0,0,1),-72),((2,1,1,0,0),-1104),
      ((3,0,0,1,0),-600),((3,0,1,0,0),-96),((4,0,0,0,0),-96),
    ]
    assert negative == expected, (negative, expected)
    print("PASS: all 70 compositions of 4 into 5 blocks")
    print("negative top coefficient:", len(negative), "positive:", len(positive), "zero:", len(zero))
    for a, v in negative:
        print(a, v)

if __name__ == "__main__":
    main()
