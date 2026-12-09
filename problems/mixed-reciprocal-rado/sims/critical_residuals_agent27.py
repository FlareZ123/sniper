#!/usr/bin/env python3
"""Exact finite residual constants for the bounded-ratio divisibility theorem."""
from fractions import Fraction
from math import lcm

EXPECTED = [
    (2,1,1,1),(3,2,1,2),(4,6,1,6),(5,12,1,12),
    (6,60,1,60),(7,60,1,60),(8,420,2,210),(9,840,4,210),
    (10,2520,1,2520),(11,2520,1,2520),(12,27720,7,3960),
    (13,27720,7,3960),(14,360360,5,72072),(15,360360,5,72072),
    (16,360360,5,72072),(17,720720,7,102960),
    (18,12252240,7,1750320),(19,12252240,7,1750320),
    (20,232792560,110,2116296),(21,232792560,68,3423420),
    (22,232792560,68,3423420),
]

def residual(b):
    L = lcm(*range(1,b))
    mask = (1 << L) - 1
    bits = 1
    for x in range(2,b):
        s = L // x
        while s < L:
            bits |= (bits << s) & mask
            s *= 2
    r = L - (bits.bit_length() - 1)
    return b, L, r, Fraction(L,r)

def main():
    for expected in EXPECTED:
        result = residual(expected[0])
        assert result == expected, (expected,result)
        print(*result, flush=True)
    witness = [11]*4 + [13,14,15,18] + [19]*6 + [20]
    assert 1-sum(Fraction(1,x) for x in witness) == Fraction(1,3423420)
    assert 1848*(1848+3) < EXPECTED[-1][-1]
    print("PASS exact residual table and 1848 ratio cutoff")

if __name__ == "__main__":
    main()
