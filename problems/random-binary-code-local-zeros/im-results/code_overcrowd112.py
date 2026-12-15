#!/usr/bin/env python3
"""Exact rational diagnostics for small-disk Gaussian zero constants.
The analytic covariance and Kac--Rice limit are not inferred from these tests.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, prod
from random import Random


def h(nodes, degree):
    a=[Q(1)]+[Q(0)]*degree
    for z in nodes:
        for k in range(1,degree+1):
            a[k]+=z*a[k-1]
    return a[degree]


def dd(coeff,nodes):
    j=len(nodes)-1
    return sum((c*h(nodes,m-j) for m,c in enumerate(coeff) if m>=j),Q(0))


def polyval(coeff,z): return sum((c*z**j for j,c in enumerate(coeff)),Q(0))
def deriv(coeff): return [j*c for j,c in enumerate(coeff) if j]


def times_linear(coeff,z):
    out=[Q(0)]*(len(coeff)+1)
    for i,c in enumerate(coeff):
        out[i]-=z*c
        out[i+1]+=c
    return out


def interpolant(coeff,nodes):
    p=[Q(0)]*len(nodes)
    q=[Q(1)]
    for i,z in enumerate(nodes):
        a=dd(coeff,nodes[:i+1])
        for j,c in enumerate(q): p[j]+=a*c
        q=times_linear(q,z)
    return p


rng=Random(513649112)
rem_checks=der_checks=0
for _ in range(256):
    coeff=[Q(rng.randrange(-8,9),rng.randrange(1,7)) for j in range(10)]
    nodes=[Q(rng.randrange(-3,4),rng.randrange(1,7)) for j in range(rng.randrange(1,7))]
    p=interpolant(coeff,nodes)
    for z in [Q(-1,5),Q(0),Q(3,8),*nodes]:
        assert polyval(coeff,z)-polyval(p,z)==prod(z-x for x in nodes)*dd(coeff,[*nodes,z])
        rem_checks+=1
    for i,z in enumerate(nodes):
        assert polyval(deriv(coeff),z)-polyval(deriv(p),z)==prod(z-x for j,x in enumerate(nodes) if j!=i)*dd(coeff,[*nodes,z])
        der_checks+=1
print(f'PASS: {rem_checks} exact divided-difference remainder and {der_checks} derivative identities, including repeated nodes')

for l in range(1,21):
    a=Q(prod(factorial(j) for j in range(1,l+1)),factorial(l+1)**l)
    b=Q(1,prod(j**(j-1) for j in range(2,l+2)))
    assert a==b
print('PASS: leading constant formula and product recurrence through order 20')

# Integration of the squared Vandermonde over the unit polydisk with
# normalized area: only matching permutations survive. Each surviving
# monomial has integral product_{j=0}^{l-1} 1/(j+1).
for l in range(1,9):
    assert sum((prod(Q(1,j+1) for j in perm) for perm in permutations(range(l))),Q(0))==1
print('PASS: exact orthogonal Vandermonde disk integral through order 8')

mu=[Q(0),Q(1,2),Q(1,12),Q(0)]
fac2=[Q(0),Q(0),Q(0),Q(1,9)]
conv=lambda a,b,j:sum(a[i]*b[j-i] for i in range(j+1))
for central,expected in [(False,[0,Q(1,6),0,Q(1,36)]),(True,[Q(2,9),Q(7,18),Q(1,27),Q(1,36)])]:
    mean=[(int(central and j==0)+mu[j])/3 for j in range(4)]
    second=[(int(central and j==0)+(3 if central else 1)*mu[j]+fac2[j])/3 for j in range(4)]
    assert [second[j]-conv(mean,mean,j) for j in range(4)]==expected
print('PASS: exact total and noncentral variance coefficients through r^6')
