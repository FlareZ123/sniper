#!/usr/bin/env python3
"""Exact rational checks for the joint spherical/ellipsoid construction.
The determinant formula in the manuscript is proved for all r; these tests
check the matrix and geometric constants, not any probabilistic simulation.
"""
from fractions import Fraction as F
from itertools import combinations
from math import factorial


def det(a):
    a = [[F(x) for x in row] for row in a]
    n = len(a)
    z = F(1)
    for i in range(n):
        pivot = next((j for j in range(i, n) if a[j][i]), None)
        if pivot is None:
            return F(0)
        if pivot != i:
            a[i], a[pivot] = a[pivot], a[i]
            z = -z
        q = a[i][i]
        z *= q
        for j in range(i + 1, n):
            c = a[j][i] / q
            for k in range(i + 1, n):
                a[j][k] -= c * a[i][k]
            a[j][i] = 0
    return z


def coeffs(c, j):
    C = sum(c)
    return [F((C * (c[v] if u == j else c[u] if v == j else 0))
              - c[u]*c[v], C*C)
            for u, v in combinations(range(len(c)), 2)]


def exp_lower(x, terms):
    return sum((x**j / factorial(j) for j in range(terms+1)), F(0))


# Center-radius constants and exact residual bound.
for weights, sums, absums, residual in [
    ((1,1,1), (F(1,3),)*3, (F(5,9),)*3, 8),
    ((1,2,1), (F(7,16),F(3,16),F(7,16)),
     (F(11,16),F(5,16),F(11,16)), 13),
]:
    s = sum(weights)
    a = [coeffs(weights, j) for j in range(3)]
    assert tuple(sum(x) for x in a) == sums
    assert tuple(sum(map(abs,x)) for x in a) == absums
    assert s*sum(w*z for w,z in zip(weights,absums)) + sum(
        weights[i]*weights[j] for i,j in combinations(range(3),2)) == residual

# Exact 4-level constants. All exp upper bounds below use e^x <= 1/(1-x).
R = 10**6
eta, delta, alpha = F(79,2000), F(159,500), F(113,200)
kappa, gamma, tau = F(19,100000), F(3,50000), F(1,10000)
assert 8*eta < delta
assert F(563915,10**6)**2 > delta
assert (F(563915,10**6)+F(1,2*R))/alpha < 1-F(1,600)
assert F(1765928,10**6)**2 > 3+3*eta
assert alpha*(F(1765928,10**6)+F(1,2*R))/(1-2*kappa/3) < 1-F(1,500)
assert alpha/(1-2*kappa/3-F(1,2*R)) < F(566,1000)
assert ((eta-2*tau)/2-F(1,R)-F(1,4*R*R))/(1+F(1,2*R))**2 > F(49,2500)
assert F(49,2500)**2/2-F(1,R)-kappa > F(1,10**6)
assert kappa/3-F(1,R) > gamma
assert (1-kappa/3)/alpha > F(17,10)
assert exp_lower(F(143,250), 5) > 1/alpha
assert F(999,1000)*gamma/F(143,250) > F(1,10000)
assert F(999,1000)*F(1,1000)/F(143,250)-F(1,1000) > F(1,10000)
assert exp_lower(F(7,10), 4) > 2
assert exp_lower(F(7,3), 7) > 10  # separate rough scale checks below
# log(10)>2.3 follows from e^2.3<10, certified by a geometric tail.
x = F(23,10)
assert exp_lower(x,20) + x**21/factorial(21)/(1-x/22) < 10
assert F(143,250)*10**6/F(23,10)+12 < 250000
# At d=10^6, p<=10^10, e^63>2^90: independent-pair expectation <10^-7.
assert F(10**20,2**90) < F(1,10**7)
assert F(6000,2**89) < F(1,10**20)
assert F(10**30)*F(566,1000)**1000 < F(1,10**20)
assert F(10**10)*F(10,17)**1000 < F(1,10**20)
assert F(10**20,2**1000) < F(1,10**20)
assert 2*F(94,100) > F(3,16)*F(301,100)**2+F(301,200)/100+F(1,10000)

# Matrix determinant and complementary minors: exact integer checks for r<=14.
for r in range(3,15):
    t=r-2
    B=[[int(j==i)+2*int(j==i+1)+int(j==i+2) for j in range(r)] for i in range(t)]
    G=[[sum(x*y for x,y in zip(u,v)) for v in B] for u in B]
    P2=F(r*r*(r*r-1),12)
    assert det(G)==P2
    for i,j in combinations(range(r),2):
        assert abs(det([[row[k] for k in range(r) if k not in (i,j)] for row in B]))==j-i
    eta=1/(128*P2); kappa=eta*eta/32
    assert 13*eta < 1/(8*P2)
    assert r*eta < F(1,100)
    assert r*r*eta/2 + r*kappa/3 < F(1,100)
    assert kappa < F(1,100)
print('PASS: exact radius/residual identities, all special constants, explicit witness bound, 12 Gram determinants and complementary-minor families')
