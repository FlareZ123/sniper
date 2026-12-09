#!/usr/bin/env python3
"""Exact C<5.4 arithmetic from the independently checked n=601 witness."""
from fractions import Fraction as F
from lewis_won_bethe_agent16 import layered,logbounds,M

n,K=601,10**6
N,p=2*n-2,n+2
V=185364897470736366
L,m=layered(n)
assert m==92
E=V-K*(sum(logbounds(i)[0] for i in range(1,N+1))-
       N*logbounds(N)[1]-logbounds(L)[1])
assert E==8893208329277736366
Hbits=F(E,M*K)
a=F(1,3)
ln2upper=2*sum((a**(2*j+1)/F(2*j+1) for j in range(8)),F(0)) + 2*a**17/(17*(1-a*a))
assert ln2upper < F(694,1000)
Dbit=2*F(logbounds(p)[1],M)-Hbits/p
assert Dbit>=0
bound=2+Dbit*F(694,1000)+(6*F(logbounds(p)[1],M)*F(694,1000)+25)/p
assert bound < F(54,10)
print('PASS: C upper <', (bound.numerator*1000000+bound.denominator-1)//bound.denominator, '/10^6')
