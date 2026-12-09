"""Exact rational arithmetic for the biregular threshold corollary."""
from fractions import Fraction as F
from math import factorial
rows=[(3,17,F(27,20),F(9,2500)),(4,10,F(28,25),F(9,2000)),
      (5,8,F(28,25),F(9,1000)),(6,8,F(53,50),F(3,625)),
      (7,8,F(26,25),F(39,10000)),(8,8,F(207,200),F(1,250))]
for s,r,K,x in rows:
    p=factorial(s)*(K/r)**s
    rho=(1-x)**(-s*r)
    alpha=r*factorial(s-1)*(K/r)**(s-1)*rho
    q=1-(1-K/r)**s
    assert p<=x*(1-x)**(s*(r-1))
    assert alpha<=1-1/K
    assert rho*q<=1-F(1,s)
    assert rho*q**(s-1)<=F(1,s)
    C=x*s*r
    assert factorial(s)*(K/(r+1))**s*s*(r+1)<=C*(1-C)
    print(s,r,'exact checks pass')
K=F(207,200);C=F(32,125)
assert 9**2*factorial(9)*(K/9)**9<=C*(1-C)
assert K*F(8,9)**6<1
q=1-(1-K/8)**8
assert F(9,8)*q<1
print('unbounded degree continuation checks pass')
