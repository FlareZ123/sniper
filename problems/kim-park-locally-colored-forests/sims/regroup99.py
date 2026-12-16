#!/usr/bin/env python3
"""Exact sharp crossover for three-group regrouping, upper for unlimited groups."""
from fractions import Fraction as Q
from growth99 import counts
assert 5*801*100*10**13*Q(25,39)**100<1
checks=0
minimum=None
for m in range(3,100):
    f,t=counts(99,m)
    f2=[sum(f[j]*f[n-j] for j in range(n+1)) for n in range(100)]
    # exact unrestricted regrouping by the Euler derivative recurrence.
    b=[1]+[0]*45
    p=[0]*46
    for n in range(1,46):
        for j in range(n,46,n): p[j]+=n*f[n]
        v=sum(p[j]*b[n-j] for j in range(1,n+1))
        assert v%n==0
        b[n]=v//n
    assert all(b[n]<3*f[n] for n in range(46)),m
    threshold=11 if m==3 else 12 if m==4 else 13
    for n in range(100):
        v=sum(f2[j]*f[n-j] for j in range(n+1))+3*sum(f[j]*f[(n-j)//2] for j in range(n+1) if (n-j)%2==0)+(2*f[n//3] if n%3==0 else 0)
        assert v%6==0
        b3=v//6
        if n>=threshold:
            assert 500*b3>1001*f[n],(m,n,b3,f[n])
            record=(Q(b3,f[n]),m,n)
            if minimum is None or record<minimum:minimum=record
        else: assert b3<2*f[n],(m,n)
        checks+=1
print('regrouping exact checks',checks,'PASS; min positive ratio',minimum,'approx',float(minimum[0]))
