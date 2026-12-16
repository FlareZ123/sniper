#!/usr/bin/env python3
"""Independent exact graph polynomial, Gaussian Taylor, and Schur checks."""
from math import gcd, comb
from functools import reduce

E = []
for i in range(3):
    s, t, a, b = range(4*i, 4*i+4)
    E.extend([(s,a),(a,t),(s,b),(b,t),(t,4*((i+1)%3))])
P = [0]*13
for mask in range(1 << len(E)):
    d = list(range(12))
    k = 12
    def find(i):
        while d[i] != i:
            i = d[i]
        return i
    for j,(u,v) in enumerate(E):
        if mask >> j & 1:
            a,b = find(u),find(v)
            if a != b:
                d[a] = b
                k -= 1
    P[k] += (-1)**mask.bit_count()
Y = [sum(P[k]*comb(k,j) for k in range(j,13)) for j in range(13)]
assert Y == [0,1,-6,12,-8,0,1,-3,6,-7,6,-3,1]
print('Whitney: 32768 subsets, P(q) =', P)
print('P(y+1) =', Y)

# Exact independent check of the author's Taylor coefficients.
p = Y[1:]
def mul(a,b):
    return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
cs = [(1,0)]
for i in range(11):
    cs.append(mul(cs[-1], (10166,11545)))
for j in range(12):
    re,im = (sum(p[l]*comb(l,j)*cs[l-j][s]*10000**(11-l)
                 for l in range(j,12)) for s in [0,1])
    den = 10000**(11-j)
    if j == 0:
        assert 1000*(abs(re)+abs(im)) < 3*den
    elif j == 1:
        assert abs(re) > 112*den
    else:
        assert abs(re)+abs(im) <= 4000*den
assert 10166**2+11545**2 == 236634581 > 1531**2*100
assert 3*999+4000 < 112*999
assert 100*10000 < 43*153**2
print('All Gaussian Taylor and rational comparison checks PASS')

# Closed-disk necessary and open-disk sufficient Schur reductions.
def schur(p):
    n = len(p)-1
    q = [p[i]*153**i*100**(n-i) for i in range(n+1)]
    signs = []
    while len(q) > 1:
        g = reduce(gcd,q)
        q = [v//g for v in q]
        a,b = q[-1],q[0]
        sign = (abs(a)>abs(b))-(abs(a)<abs(b))
        signs.append(sign)
        if sign != 1:
            return signs
        q = [a*q[j]-b*q[-1-j] for j in range(1,len(q))]
    assert q[0] != 0
    return signs
assert schur(p) == [1]*9+[-1]
assert schur([-1,3,-2,1]) == [1]*3
print('Exact Schur signs: ring +++++++++-, theta +++')
