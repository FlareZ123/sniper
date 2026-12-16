#!/usr/bin/env python3
"""Exact rational regressions for positive continued-fraction folding."""
from fractions import Fraction
from itertools import product


def cf(word):
    return Fraction(*list(convergents(word))[-1])


def convergents(word):
    p, u, q, v = 0, 1, 1, 0
    for a in word:
        p, u, q, v = a*p+u, p, a*q+v, q
        yield p, q


def fold(word, b):
    assert word[0]>=3 and word[-1]>=2 and b>=3
    return word+[b-1, 1, word[-1]-1]+word[-2::-1]


def test_folds():
    checks = 0
    for n in range(1,7):
        for middle in product((1,2,3), repeat=max(0,n-2)):
            word=[3] if n==1 else [3,*middle,2]
            for b in (3,4,9,27):
                f=cf(word); q=f.denominator
                extended=fold(word,b)
                g=cf(extended)
                assert extended[:len(word)]==word
                assert min(extended)>=1 and extended[-1]>=2
                assert g==f+Fraction((-1)**len(word),b*q*q)
                assert g.denominator==b*q*q
                assert list(convergents(extended))[-1]==(g.numerator,g.denominator)
                checks+=1
    return checks


def test_types():
    checks = 0
    for B in (2,3,5,7):
        k=2 if B==2 else 1
        start=k
        for T in (Fraction(1),Fraction(3,2),Fraction(2),Fraction(3)):
            k=start;word=[B**k]
            previous_b=0
            for _ in range(6):
                q=B**k
                x=(T-1)*k
                ell=3+(x.numerator+x.denominator-1)//x.denominator
                b=B**ell
                old=word;word=fold(old,b)
                assert b>=previous_b;previous_b=b
                assert max(word)<=max(B**start,b-1)
                pairs=list(convergents(word))
                p0,q0=pairs[len(old)-1]
                assert q0==q and pairs[-1][1]==b*q*q
                assert pairs[len(old)][1]>=(b-1)*q
                f=Fraction(*pairs[-1]);p=Fraction(p0,q0)
                assert abs(f-p)==Fraction(1,b*q*q)
                # Cantor example with c=1/12 and b>=27, wherever applicable.
                if b>=27:
                    N=(b-1)*q//12
                    assert N>=q and q*N*abs(f-p)<Fraction(1,12)
                k=2*k+ell
                checks+=1
    return checks


if __name__=='__main__':
    print('positive fold identities:',test_folds())
    print('nested power-denominator type checks:',test_types())
    print('PASS')
