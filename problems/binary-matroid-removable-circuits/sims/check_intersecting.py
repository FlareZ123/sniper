#!/usr/bin/env python3
"""Exact finite certificate, using only Python's standard library."""
from collections import Counter
from itertools import combinations
from fractions import Fraction

COLS = (33,258,483,324,997,742,135,840,809,106,203,300,973,174,655,464,
        593,722,403,788,533,694,887,88,921,378,635,444,253,574,959)

def mul(x, y):
    z = 0
    while y:
        if y & 1:
            z ^= x
        y >>= 1
        x <<= 1
        if x & 32:
            x ^= 37
    return z

def xor(xs):
    result = 0
    for x in xs:
        result ^= x
    return result

def verify(cols):
    n = len(cols)
    assert all(0 < c < 1024 for c in cols)
    sums = list(cols) + [a ^ b for a,b in combinations(cols, 2)]
    assert 0 not in sums and len(sums) == len(set(sums))
    words = [sum(1 << j for j,c in enumerate(cols) if (u&c).bit_count()%2)
             for u in range(1,1024)]
    assert 0 not in words and len(set(words)) == 1023
    histogram = Counter(w.bit_count() for w in words)
    assert max(histogram) < 2*min(histogram)
    assert min(histogram) >= 3 and n-max(histogram) >= 2
    assert all(a&b for a,b in combinations(words,2))
    witness = next(T for T in combinations(range(n),5) if xor(cols[i] for i in T)==0)
    print(n, 'columns; weight distribution', sorted(histogram.items()),
          'five-column dependency (zero-based)', witness)
    return words

def main():
    assert tuple(x | (mul(mul(x,x),x)<<5) for x in range(1,32)) == COLS
    words=verify(COLS)
    assert Counter(w.bit_count() for w in words) == {12:310,16:527,20:186}
    punctured=verify(COLS[1:])
    assert Counter(w.bit_count() for w in punctured)=={11:120,12:190,15:272,16:255,19:120,20:66}
    overlaps={a&b for a,b in combinations(words,2) if (a&b).bit_count()==2}
    assert overlaps == {(1<<i)|(1<<j) for i,j in combinations(range(31),2)}
    assert Fraction(243,256)**8 < Fraction(2,3)
    assert Fraction(2,3)**2+Fraction(1,2)**2 < 1
    print('PASS: full and punctured codes, exact dependencies, and pair-puncture obstruction')

if __name__ == '__main__':
    main()
