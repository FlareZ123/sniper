#!/usr/bin/env python3
"""Exact rational negative-Hessian witness for F_{3/2,4} on M_2(C)."""
from sympy import Rational as Q, factor
p, q, r = Q(3, 2), Q(4), Q(8, 3)
s, c, rho, v = Q(4, 5), Q(98, 117), Q(1, 27), Q(1, 2)
assert (1-s)/(1+s) == Q(1, 9) and rho == Q(1, 9)**p
L = [((1+z*c)+(1-z*c)*rho)/2 for z in (1, -1)]
assert L == [Q(224, 243), Q(28, 243)] and L[1]/L[0] == v**3
weights = [1/(1+v**8), v**8/(1+v**8)]
assert weights == [Q(256, 257), Q(1, 257)]
sigma, tau = 1+s, 1-s
Ls = [p*((1+z*c)/sigma-(1-z*c)*rho/tau)/2 for z in (1, -1)]
Lc = [z*(1-rho)/2 for z in (1, -1)]
Lss = [p*(p-1)*((1+z*c)/sigma**2+(1-z*c)*rho/tau**2)/2 for z in (1, -1)]
Lsc = [z*p*(1/sigma+rho/tau)/2 for z in (1, -1)]
avg = lambda xs: sum(a*b for a,b in zip(weights,xs))
S = factor(avg([a/b for a,b in zip(Ls,L)])/p)
C = factor(avg([a/b for a,b in zip(Lc,L)])/p)
H = factor(avg([a/b+(r-1)*(z/b)**2 for a,b,z in zip(Lss,L,Ls)])/p+(1-q)*S**2)
I = factor(avg([a/b+(r-1)*z*v0/b**2 for a,b,z,v0 in zip(Lsc,L,Ls,Lc)])/p+(1-q)*S*C)
K = factor(avg([(r-1)*(z/b)**2 for b,z in zip(L,Lc)])/p+(1-q)*C**2)
D = 1-c**2
A0 = factor(1-s*S-c*C)
E1 = factor(A0+D*(K-I**2/H))
assert S == Q(49685, 93548) and C == Q(1209, 3598)
assert H == Q(4888210625, 52507369824) > 0
assert I == Q(18007635, 51782416) and K == Q(1002339, 25891208)
assert A0 == Q(20603, 70161)
assert E1 == -Q(4750213663583, 57617573270985) < 0
assert -I/H == -Q(3651948378, 977642125)
print("EXACT_COUNTEREXAMPLE_PASS")
print("E1 =", E1)
