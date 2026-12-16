#!/usr/bin/env python3
"""Exact certificates for the all-order Kim-Park lower inequality."""
from fractions import Fraction as Q
from math import comb
from growth99 import counts, exp_upper, H_upper

# Poisson(k) raw moments: E[X^(n+1)] = k E[(X+1)^n].
for k in range(36,60):
    a=[1]
    for n in range(k-1):
        a.append(k*sum(comb(n,j)*a[j] for j in range(n+1)))
    n=k-1
    moments=lambda s: sum(comb(n,j)*s**(n-j)*a[j] for j in range(n+1))
    assert 200*moments(3)>=601*moments(1),k
q=Q(1743,1000)
assert (1+1/(60*q+1))**59>q
assert q*q-q/60>Q(601,200)
print('Poisson bounds: k=36..59 exact, k>=60 Jensen PASS')

# T_infinity(1/5)<=7/20 and first coefficients 1,1,3,8.
a=(Q(1),Q(1),Q(3),Q(8),Q(915,4))
assert Q(7,20)-sum(a[j-1]*Q(1,5)**j for j in range(1,5))==a[-1]*Q(1,5)**5
R=Q(2,5)
Ht=sum(a[j-1]*(sum(R**(j*k)/k for k in range(2,5))+R**(5*j)/(5*(1-R**j))) for j in range(1,6))
assert Ht<Q(3,20)
assert H_upper(R)<Q(1,5)
assert exp_upper(Q(3,20))<Q(7,6)
assert exp_upper(Q(1,2))<Q(5,3)
assert exp_upper(Q(103,90))<Q(16,5)
C=Q(7,6)*(1+Q(5,6)*sum(Q(64,25)**k/k for k in range(1,36)))
assert C<10**13
assert 801*100*10**13*Q(25,39)**100<1
print('low-degree bound F_low(2/5)<10^13; ratio cutoff 100 PASS')

# Bootstrap lower bound f_n >= (39/10)^n/100.
N=100
r=Q(39,10)
f,t=counts(N,3)
assert 2*sum(Q(f[j],1)/r**(j+1) for j in range(28))>1
assert all(100*Q(f[j],1)>=r**j for j in range(N))
print('growth bootstrap J=27, c=1/100 PASS')

# Verify original lower inequality at n=11,...,99 for every relevant cap.
# m>=99 stabilizes needed coefficients. Upper bound already separately proved.
checks=0
for m in range(3,N):
    f,t=counts(N-1,m)
    for n in range(11,N):
        assert t[n+1]>2*f[n],(m,n)
        checks+=1
print('finite lower comparisons',checks,'PASS')
