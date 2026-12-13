#!/usr/bin/env python3
"""Exact rational checks for the crude two-rate threshold bounds."""
from fractions import Fraction as Q
from math import factorial

def exp_bracket(x,n):
    partial=sum((x**j/factorial(j) for j in range(n+1)), Q(0))
    first=x**(n+1)/factorial(n+1)
    ratio=x/(n+2)
    assert ratio < 1
    return partial,partial+first/(1-ratio)

lo,hi=exp_bracket(Q(2),12)
assert hi<Q(37,5)
lo3,hi3=exp_bracket(Q(3),14)
assert 20<lo3<hi3<21
assert exp_bracket(Q(7,5),10)[0]>4
s=sum((Q(2**j,factorial(j)*(2*j+1)) for j in range(5)),Q(0))
assert s==Q(2203,945) and 4*s/Q(37,5)>Q(5,4)
j=3*sum((Q(3**(2*n+1),(2*n+1)*factorial(2*n+1)) for n in range(4)),Q(0))
assert j>Q(149,10)>Q(7,10)*21+Q(7,4)/20
C,D,B=Q(100),Q(100,101),Q(50)
e2=3*B*B-4*B*(C+D)+C*C+4*C*D+D*D
assert e2==Q(-23472500,10201)<0
print('PASS: exact threshold inequalities and negative tilted determinant')
