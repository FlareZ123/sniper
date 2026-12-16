"""Exact rational bounds for the weighted signed corner resolvent."""
from fractions import Fraction as Q
from math import isqrt

N = 1024
S = 10**12
n40 = N**40
n80 = n40*n40
v = [i**40 for i in range(N+1)]
d = [n80+u*n40+u*u for u in v]
rt = [isqrt(x*S*S//n80) for x in d]

def ceil(x):
    return -(-x.numerator//x.denominator)

powers = [36,51,124,135]
vals = [0]*4
for i in range(N):
    dlo = Q(d[i], n80)
    dhi = Q(d[i+1], n80)
    slo = Q(rt[i], S)
    shi = Q(rt[i+1]+1, S)
    a = ceil(S*(1+Q(v[i+1],n40))*(dhi+shi+1)/(dlo*slo*(slo+1)))
    b = ceil(S/(dlo*slo))
    for j,k in enumerate(powers):
        vals[j] += (a if j<2 else b)*((i+1)**k-i**k)
bounds = [Q(40*x,S*k*N**k) for x,k in zip(vals,powers)]
upper = [Q(1332,1000),Q(894,1000),Q(99,1000),Q(89,1000)]
assert all(x<=y for x,y in zip(bounds,upper))
a,b,d,e = upper
c = Q(3,8)
beta = Q(1,10)
q = c*(d+beta/(c-beta)*a+2*b+c/(c-beta)*e)
assert q == Q(4113,4400) < 1
print("PASS", *upper, "contraction bound", q)
