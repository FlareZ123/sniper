#!/usr/bin/env python3
"""Exact obstruction to universal two-row deletion, not to the conjecture."""
from fractions import Fraction
from math import factorial

def count(n, m):
    F = [1]
    a = n - m
    for k in range(1, m + 1):
        z = a * F[k - 1]
        c = k - 1
        for j in range(2, k + 1):
            z += (n - 1) * c * (j if j > 2 else 1) * F[k - j]
            c = c * (k - j) // j
        F.append(z)
    return F[-1]

def main():
    n = 201
    numerator = count(n, n)
    denominator = (n - 1)**2 * count(n, n - 2)
    assert 1000 * numerator < 632 * denominator
    assert sum(Fraction(1, factorial(j)) for j in range(7)) > Fraction(125, 46)
    print("PASS n=201", float(Fraction(numerator, denominator)))

if __name__ == "__main__":
    main()
