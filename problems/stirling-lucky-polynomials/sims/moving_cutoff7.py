#!/usr/bin/env python3
"""Exact rational constants for the moving-cutoff entropy expansion."""
from fractions import Fraction as Q
s=[6,5,5,5,5,4,4,4,4]
a=[40,39,56,70,83,54,61,68,75]
last=C=W=E=Q(0)
for i,(t,b) in enumerate(zip(s,a),1):
    e=Q(i,200)
    assert (200+(2**t-1)*i)**100<=200**100*2**b
    beta=(Q(b,100)+1+Q(1,50))/t
    c=1-2*e-2*beta
    f=e/(1-e);D=f-last;last=f
    C+=D*c;W+=D;E+=D*e
    print(i,t,b,beta,c)
assert C==Q(10299816265384343,942942180978557760)>Q(109,10000)
assert W==Q(9,191)<Q(6,125)
assert E<=W*Q(9,200)<Q(3,1000)
assert Q(109,10000)*188-Q(6,125)>2
assert Q(109,10000)*280-Q(6,125)>3
print('PASS nine integer powers, exact integrated constants, both thresholds')
