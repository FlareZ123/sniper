#!/usr/bin/env python3
"""Exact scalar margins for the uniform last-index Szego bound."""
from fractions import Fraction as F
from math import factorial

s=F(20,21); q=tau=F(2,7); Q=q/s; T=(q+tau)/s
assert (2*q+2*q*tau+tau*tau)/s**2 < 1
assert (3*q*q+2*((q+tau)**3-q**3))/s**3 < 1
assert F(5,4)*Q < 1 and F(4,3)*T < 1
assert 4*Q**3/s+3*T**4 < 1
assert (q+tau)*F(21,20) < 1
assert 1/(F(7,2)-1-F(1,6)) == F(3,7)
assert 1/(1-F(3,7))+F(1,2)/(1-F(1,2)) == F(11,4)
assert F(11,4)**2 < 2*21
def exp_bounds(x,N=24):
    s=sum((x**j/factorial(j) for j in range(N+1)),F(0))
    return s,s+x**(N+1)/factorial(N+1)/(1-x/F(N+2))
assert exp_bounds(1+F(2,7))[0] > F(7,2)
assert exp_bounds(1+F(5,18))[1] < F(18,5)
for a in [7,10,20,50,100,120]:
    B=4*a if a>=120 else 5*a
    old=sum(5*(a+b-1)-b-1 for b in range(a+1,B))
    new=sum((18*(a+b-1)-1)//5-b for b in range(a+1,B))
    assert 0<new<old
    print(f'a={a}: pairs old={old}, new={new}, saved={old-new}')
print('PASS: all exact scalar margins')
