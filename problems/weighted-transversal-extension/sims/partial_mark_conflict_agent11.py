#!/usr/bin/env python3
"""Exact local diagnostic for the partial-mark conflict theorem."""
from fractions import Fraction as F
from math import prod

def run():
    count = 0
    for den in range(2, 31):
        for num in range(1, den):
            x = F(num, den)
            y = 1 - x
            q = (x, y, x)
            c3 = x*y*y/(x+y**3)
            for M in range(8):
                ratios = []
                for B in range(8):
                    if B & ~M:
                        continue
                    Z = sum(prod(q[i]/(1-q[i]) for i in range(3) if R >> i & 1)
                            for R in range(8)
                            if not R & ~B and R & 3 != 3 and R & 6 != 6)
                    a = sum(q[i] for i in range(3) if (M & ~B) >> i & 1)
                    ratios.append(max(F(0), 1-a)/Z)
                if M == 0:
                    c = F(1)
                elif M.bit_count() == 1:
                    c = 1-q[M.bit_length()-1]
                elif M == 5:
                    c = y*y
                elif M.bit_count() == 2:
                    c = x*y/(1-x*y)
                else:
                    c = c3
                assert max(ratios) == c, (x, M, max(ratios), c)
                count += 1
            lam = 1/(1-x*y)
            C = (y**4-y*y+1)/((1-x*y)*(x+y**3))
            assert C >= lam
            assert C-lam == y*x*x*(y+1)/((1-x*y)*(x+y**3))
            assert -C*x*x*y == c3-2*x*y/(1-x*y)-y*y+2*y+x-1
    assert count == 3480
    print("PASS:", count, "exact local constant cases")

if __name__ == "__main__":
    run()
