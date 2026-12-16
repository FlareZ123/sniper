#!/usr/bin/env python3
"""Illustrative (non-certificate) numerical value of the high-color Poisson constant."""
import mpmath as mp
from growth99 import counts
mp.mp.dps=60
N=90
# cap N stabilizes all coefficients through N.
f,t=counts(N,N)
F=lambda x:mp.polyval(list(reversed(f)),x)
T=lambda x:mp.polyval(list(reversed(t)),x)
H=lambda x:sum(T(x**k)/k for k in range(2,100))
K=lambda x:sum((F(x**k)-1)/k for k in range(2,100))
phi=lambda x,w:mp.exp(mp.exp(w+H(x))-1+K(x))
rho,tau=mp.findroot(lambda x,w:(w-x*phi(x,w),1-x*mp.exp(w+H(x))*phi(x,w)),(mp.mpf('.239'),mp.mpf('.554')))
Y=mp.exp(tau+H(rho));D=phi(rho,tau)+rho*mp.diff(lambda x:phi(x,tau),rho)
logQ=(Y-1-rho)/rho+sum(sum(mp.mpf(f[n])*rho**(k*(n-1)) for n in range(2,N+1))/k for k in range(2,100))
Q=mp.exp(logQ); C=rho**2*Q/((1-rho)*D); c=C/rho
for label,x in [('rho',rho),('tau',tau),('Y',Y),('D',D),('Q',Q),('C',C),('c',c)]:print(label,mp.nstr(x,30))
