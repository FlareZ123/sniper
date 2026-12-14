"""Exact diagnostics of rank-deficiency inequality; not the proof."""
from fractions import Fraction
from itertools import product
from random import Random
from signed_binary115 import weights


def rank(vectors):
    pivots = {}
    for v in vectors:
        while v:
            j = v.bit_length()-1
            if j in pivots:
                v ^= pivots[j]
            else:
                pivots[j] = v
                break
    return len(pivots)


def check(z, scales):
    s = sum(z)
    r = rank(g for g,v in enumerate(z) if v)
    if s <= r: return 0
    n = len(z)
    w = weights(z)
    equality = (s == r+1 and
                ((r == 1 and sum(v == 2 for v in z) == 1 and s == 2 and sum(bool(v) for v in z) == 1)
                 or (all(v in (0,1) for v in z) and
                     rank(g for g,v in enumerate(z) if v) == s-1 and
                     xor_support(z) == 0)))
    for x in scales:
        a, d = (1+x)/2, (1-x)/2
        actual = sum((x**v for v in w), Fraction(0))/n
        K = 1 << (s-r)
        exponent = max(r+1, (K*s+2*(K-1)-1)//(2*(K-1)))
        expected = a**s + (K-1)*d**s
        stronger = a**s * (1+(K-1)*(d/a)**exponent)
        assert actual >= stronger, (z,x,r,s,actual,stronger)
        if r>=2 and s>r+1: assert actual > stronger
        assert actual >= expected, (z,x,r,s,actual,expected)
        assert (actual == expected) == equality, (z,x,r,s)
    return len(scales)


def xor_support(z):
    gsum=0
    for g,v in enumerate(z):
        if v: gsum ^= g
    return gsum


def main():
    scales = [Fraction(1,13),Fraction(2,5),Fraction(7,8)]
    cases = tests = 0
    for r,k in [(1,8),(2,3),(3,1)]:
        for a in product(range(-k,k+1), repeat=(1<<r)-1):
            c=check((0,)+a,scales)
            if c: cases+=1;tests+=c
    rng=Random(1152026121402)
    for r in range(2,9):
        n=1<<r
        for _ in range(300):
            s,k=r+rng.randrange(1,5),rng.randrange(0,12)
            z=[0]*n
            for i in range(s+k): z[rng.randrange(1,n)]+=1
            for i in range(k): z[rng.randrange(1,n)]-=1
            c=check(z,scales)
            if c: cases+=1;tests+=c
        z=[0]*n
        for j in range(r): z[1<<j]=1
        z[n-1]=1
        c=check(z,scales);cases+=1;tests+=c
    print(f'{cases} rank-deficient signed vectors, {tests} exact inequalities/equality tests: PASS')

if __name__=='__main__': main()
