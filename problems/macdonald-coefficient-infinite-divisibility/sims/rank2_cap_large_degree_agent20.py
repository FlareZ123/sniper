#!/usr/bin/env python3
"""Exact finite coefficient checks for the large-degree cap theorem."""
from fractions import Fraction as Q
from math import comb

def deficit(q, j, d):
    """A_(2j+d,j)/(j a_j), from paired elementary coefficients."""
    r = Q(1)
    s = Q(0)
    for h in range(1, d):
        r *= Q(j+h-1, j+d-h)
        s += r * q**h
    return 1+q**d-Q(d,j)*s

def F(q,n):
    return 1+q**n-Q(n,n-1)*sum(q**k/comb(n-2,k-1) for k in range(1,n))

cases = [(Q(2,3),9,16,1), (Q(3,4),18,25,2), (Q(4,5),30,64,3)]
for q,N,D,L in cases:
    count=0
    min_gap=None
    for d in range(2,D):
        for j in range(1,L*d+1):
            if 2*j+d<N:
                continue
            gap=deficit(q,j,d)
            assert gap>0,(q,j,d,gap)
            count+=1
            if min_gap is None or gap<min_gap[0]:min_gap=(gap,j,d)
    bad=[(j,deficit(q,j,N-1-2*j)) for j in range(1,(N-1+1)//2) if 2*j<N-1 and deficit(q,j,N-1-2*j)<0]
    assert bad
    print('q=',q,'N=',N,'finite checks=',count,'min gap=',min_gap,'preceding negative=',bad)

q=Q(2,3)
A=q+q**15+q*q/(1-q); B=Q(13,16)*q*q/(1-q)
assert A*A/(4*B)<1
q=Q(3,4)
assert Q(3,4)/Q(4,5)+q**24+q**23<1
q=Q(4,5)
assert Q(9,10)/Q(59,64)+q**63+q**62<1
for q,N0 in [(Q(2,3),10),(Q(3,4),18),(Q(4,5),30)]:
    bound=Q(N0,N0-1)*(q+q**(N0-1)+q*q/((N0-2)*(1-q)))
    assert bound<1
    print('q=',q,'geometric upper at n=',N0, '=',bound)
assert F(Q(2,3),9)>0
assert Q(2,3)**8<Q(1,8)
print('PASS exact finite positivity, preceding-order local obstructions, and rational analytic constants')
