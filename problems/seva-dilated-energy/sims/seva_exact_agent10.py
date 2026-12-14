#!/usr/bin/env python3
"""Independent exact finite-modulus verification (stdlib only).
B consists of the cells 0 and 17,...,30. A_{m,r} uses those cells of
length m in Z/(48m+r). No floating-point or integration.
"""
from collections import Counter
from itertools import product
from math import comb

B = (0, *range(17, 31))
D = Counter(i-j-2*k+2*l for i,j,k,l in product(B, repeat=4))

def unrestricted(n):
    if n < 0: return 0
    h = n // 2
    return (h+1)*(h+2)*(2*h+3)//6 if n % 2 == 0 else (h+1)*(h+2)*(h+3)//3

def offset_count(m, s):
    return sum((-1)**(x+y)*comb(2,x)*comb(2,y)*unrestricted(s+3*(m-1)-(x+2*y)*m) for x,y in product(range(3),repeat=2))

def finite_count(m, r):
    p = 48*m+r
    return sum(v*offset_count(m,j*p-c*m) for c,v in D.items() for j in (-1,0,1))

def closed12(m,r):
    assert 0 < r < 48 and r % 2 == 1 and m >= r+3
    common = 17052*m**3-75*m*m*r-3*m*r*r+r**3
    return common + (69*m-r if m % 2 == 0 else 75*m+2*r)

def direct_count(m,r):
    p=48*m+r
    A=tuple(i*m+u for i in B for u in range(m))
    hist=Counter((a-b)%p for a in A for b in A)
    return sum(v*hist[2*d%p] for d,v in hist.items())

def weights(j, cs):
    W=Counter()
    for c in cs:
        for x,y in product(range(3),repeat=2):
            a=48*j-c+3-x-2*y
            if a>=0: W[a]+=D[c]*(-1)**(x+y)*comb(2,x)*comb(2,y)
    return tuple(W[a] for a in range(max(W)+1))

if __name__ == '__main__':
    assert [D[c] for c in range(-2,3)] == [1190,1190,1207,1190,1190]
    assert [D[c] for c in range(45,52)] == [118,120,113,114,107,107,101]
    assert weights(0,range(-2,3))==(-2312,1173,2346,-2363,-1190,1190)
    assert weights(1,range(45,52))==(1,-125,128,240,-245,-116,118)
    for m in range(1,12):
        hist=Counter(u-v-2*w+2*z for u,v,w,z in product(range(m),repeat=4))
        for s in range(-3*m,3*m+1):
            assert hist[s] == offset_count(m,s)
    num=0
    for r in range(1,48,2):
        for m in range(r+3,r+30):
            N=finite_count(m,r)
            assert 12*N == closed12(m,r)
            assert 12*N-5*(15*m)**3 >= 99*m**3
            num+=1
    pairs=[(4,1),(5,1),(6,3),(7,3),(10,7),(11,7),(50,47),(51,47),(50,1),(51,1),(80,23)]
    for m,r in pairs:
        assert direct_count(m,r)==finite_count(m,r)
    print(f'PASS: exact cell aggregation, offset histograms m=1..11, {num} polynomial comparisons, {len(pairs)} direct finite-modulus counts')
    for p in (2411, 2423, 2441, 2503, 10007):
        m,r=divmod(p,48)
        N=finite_count(m,r)
        print(f'p={p}, |A|={15*m}, N={N}, excess numerator 12N-5|A|^3={12*N-5*(15*m)**3}')
