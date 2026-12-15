"""Exact recurrence/inclusion-exclusion cross-check for Li's largest-part counts.
Finite checks only; see manuscript for all-fixed-c eventual unimodality/mode proof.
"""
from math import comb
from fractions import Fraction

def capped_dp(n, m, q):
    a = [1] + [0]*m
    for _ in range(n):
        b = []
        w = 0
        for k in range(m+1):
            w += a[k]
            if k >= q:
                w -= a[k-q]
            b.append(w)
        a = b
    return a[m]

def capped_ie(n, m, q):
    if q == 0:
        return 0
    return sum((-1)**j*comb(n,j)*comb(m-j*q+n-1,n-1)
               for j in range(min(n,m//q)+1))

def row(n,c):
    return [capped_ie(n,n*c,q)-capped_ie(n,n*c,q-1)
            for q in range(1,n*c+2)]

assert row(6,1)==[0,1,140,195,90,30,6]
for n in range(2,13):
    for c in range(1,8):
        for q in range(1,c*n+2):
            assert capped_dp(n,c*n,q)==capped_ie(n,c*n,q)
        a=row(n,c)
        assert min(a)>=0 and sum(a)==comb((c+1)*n-1,n-1)

# Exact rational lower bounds on exp(1/2)+exp(-1)>2.
assert Fraction(79,48)+Fraction(11,30)>2
# These are distinct finite counterexamples; the infinite claim is analytic.
for n in [3,6,7,13,14,15,28,29,30,31,63,127]:
    a=row(n,1)
    L=n.bit_length()-1
    assert a[L+1]>max(a[L-1:L+1]), (n,L,a)
print('PASS: independent exact counts and counterexamples; rational gap')
