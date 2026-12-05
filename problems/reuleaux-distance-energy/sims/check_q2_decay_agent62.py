"""Exact rational weighted half-line resolvent norm bound."""
from fractions import Fraction as F
from math import isqrt

def sr(q):
    n=10**30
    k=isqrt(q.numerator*n*n//q.denominator)
    return F(k,n),F(k+1,n)

N=1024
# u=v**40, monomial integration exact. Round the cell bounds upward
# to dyadic multiples before summation to avoid massive denominator growth.
Q=2**45
sums=[F(0)]*4
for i in range(N):
    l=F(i,N);r=F(i+1,N);u=l**40;v=r**40
    p=1+u+u*u;q=1+v+v*v;L=sr(p)[0];U=sr(q)[1]
    A=(1+v)*(q+U+1)/(p*L*(L+1))
    D=1/(p*L)
    def up(x):return F(-(-x.numerator*Q//x.denominator),Q)
    for j,(b,e) in enumerate(((A,35),(A,50),(D,123),(D,134))):
        sums[j]+=40*up(b)*(r**(e+1)-l**(e+1))/(e+1)
print('upper integrals',list(map(float,sums)))
A,B,D,E=sums
c=F(3,8);beta=F(1,10)
norm=c*(D+beta/(c-beta)*A+2*B+c/(c-beta)*E)
print('decay PASS',float(norm))
assert norm<1
