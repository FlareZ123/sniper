#!/usr/bin/env python3
"""Exact scalar and small-core certificate for the dense clique theorem."""
from fractions import Fraction as Q
from math import comb, factorial

# log(x) = 2 atanh((x-1)/(x+1)); exact rational enclosure.
def log_interval(x, n=64):
    if x < 1:
        l, u = log_interval(1/x,n)
        return -u,-l
    q = (x-1)/(x+1)
    s = 2*sum(q**(2*j+1)/Q(2*j+1) for j in range(n))
    return s,s+2*q**(2*n+1)/(Q(2*n+1)*(1-q*q))

alpha = {2:Q(431,2000),3:Q(7,50),4:Q(31,1000),5:Q(1,200)}
c = {2:Q(1,2),3:Q(1,2),4:Q(1,6),5:Q(1,24)}
assert sum(j*alpha[j] for j in alpha)==1
A=sum(alpha.values()); gamma=1-2*A
assert gamma==Q(217,1000)
g={j:log_interval(c[j]/alpha[j]) for j in alpha}
phi_lo=-1+A+sum(alpha[j]*g[j][0] for j in alpha)
assert phi_lo >= -Q(187,1000)
for j in (3,4,5):
    lo=Q(j,2)*g[2][0]-g[j][1]
    hi=Q(j,2)*g[2][1]-g[j][0]
    assert -Q(1,20)<lo<=hi<Q(1,20)
assert sum(d*d/alpha[j] for j,d in zip((2,3,4,5),(Q(15,2),Q(2),Q(1),Q(1))))<530
assert Q(1,5)+Q(530,400)<2
# Tangent to t log t at 7/8. log(7/8) >= -15/112.
assert -Q(187,1000)+gamma*Q(97,112)>0
assert gamma*Q(7,8)<Q(19,100)
# Binomial mode scaling: u=2(1-t)/(t(n-1)) <= 2/(.39*99).
assert 2*Q(101,99)/(1-Q(2)/(Q(39,100)*99))<3
# Log(.82) <= -.198 via first three log(1-.18) terms.
z=Q(18,100)
assert -z-z*z/2-z**3/3<=-Q(198,1000)
# Analytic cutoff n>=3300: use log(81/64)<17/64, log(3301)<33/4.
assert sum(Q(33,4)**j/factorial(j) for j in range(25))>3301
assert Q(8,1000)*3300>5+Q(19,100)+Q(17,64)+Q(5,2)*Q(33,4)
assert Q(8,1000)>Q(5,2*3301)
# Small odd n and geometric-mean loss 49/50.
P=Q(632121,10**6); rho=Q(49,50)
# e < finite Taylor sum plus geometric upper tail.
assert sum(Q(1,factorial(j)) for j in range(11))+Q(12,11*factorial(11))<1/(1-P)
assert (Q(41,50)*rho)**23>P**11
assert (Q(41,50)*rho)**2>P
cnt=0
for n in range(3,23,2):
    for a in range(100):
        D=100*(n-1); B=(99-a)*(n-1)
        f=[1]
        for m in range(1,n+1):
            f.append(B*f[m-1]+sum(D*a**(j-1)*comb(m-1,j-1)*(1 if j==2 else j)*f[m-j] for j in range(2,min(m,5)+1)))
        assert Q(f[n],D**n)*rho**n>P**((n-1)//2),(n,a)
        cnt+=1
print('PASS rational analytic constants and',cnt,'small odd core intervals')
