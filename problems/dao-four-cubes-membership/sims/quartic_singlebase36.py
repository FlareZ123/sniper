#!/usr/bin/env python3
"""Independent integer checks for the ruled-surface weighted-basepoint exclusion."""
from fractions import Fraction

def main():
    n = 0
    for d in range(17):
        for mu in range(d-4, 17):
            for c in range(1, 21):
                for m in range(c+1):
                    for q in range(4):
                        for e in (1, 3):
                            if d < 16:
                                assert (34-2*d)*c+(2*mu-9)*m >= 4*c
                            if e == 1 and q == 0 and c % 3:
                                continue
                            if e*((34-2*d)*c+(2*mu-9)*m+4*q) <= 6:
                                assert d == 16 and m == 0
                                assert (e,c,q) in ((3,1,0),(1,3,0),(1,1,1))
                                assert 25*c+Fraction(6,e)-3*q >= 27*c
                            n += 1
    assert 27*(Fraction(23,3)**2-7**2) == 264
    assert 27*4-18*8+12*42 == 468
    assert 27*(2-4)+9*4 == -18
    assert 27*Fraction(2,3)**2 == 12
    assert 3*468-264 == 1140
    for t in range(43):
        for q in range(8):
            assert 3*(468-9*t-27*q)-(264-3*t-12*q) == 1140-24*t-69*q
            assert 24*t+69*q-6*(t+q) == 18*t+63*q
    for a in range(26):
        for b in range(a,26):
            for c in range(b,26):
                if a+b+c >= 43:
                    assert 3*(b+c) >= 86
                    assert 81*(b+c) > 1140
    print(f'PASS: {n} branch/residue candidates, reference BMY budget 1140, minimum simple cost 2322')

if __name__ == '__main__':
    main()
