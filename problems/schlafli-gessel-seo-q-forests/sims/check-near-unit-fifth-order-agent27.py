#!/usr/bin/env python3
"""Exact rational certificate for the critical Blaschke radial inequality.

Requires SymPy.  No floating point, optimization or discretization is used.
The tensor Bernstein basis is nonnegative on the entire parameter box.
"""
from math import comb
import sympy as S

R = S.Rational
z, r, u, v, w = S.symbols("z r u v w")
lo, hi = R(67, 500), R(27, 200)

# Rigorous log(2) interval from 2*atanh(1/3), and classical pi<22/7.
N = 5
log2lo = 2 * sum(R(1, (2*k+1)*3**(2*k+1)) for k in range(N))
log2hi = log2lo + 2 * R(1, (2*N+1)*3**(2*N+1)) / (1-R(1,9))
assert R(693,1000) < log2lo < log2hi < R(694,1000)
assert (1-lo)**2/(8*lo) > log2hi
assert (1-hi)**2/(8*hi) < log2lo

# P = positive denominator times the negated radial-derivative upper bound.
# l=(1-z)^2/(8z), beta=l*(1-z)/(1+z).  At the critical z, l=log(2).
Da = (r-z)**2 + 4*z*r*u
Db = (1-z*r)**2 + 4*z*r*u
Pa = r*r-z*z
Pb = 1-z*z*r*r
P = ((8*z*(1+z)*((1-r)*(1+r)**2+4*r*u)
      -2*(1+z)*(1-z)**2*(1+r)**2)*Da*Db
     +(1-z)**3*(1+r)**2*(Pa*Db+Pb*Da))
Pvu = S.Poly(S.expand(P.subs(r,z+(1-z)*v)), v,u)
assert Pvu.degree_list() == (7,3)
# Convert power basis to Bernstein basis on v,u in [0,1].
B = [[S.expand(sum(Pvu.coeff_monomial(v**a*u**b)*R(comb(i,a),comb(7,a))
                   *R(comb(j,b),comb(3,b))
                   for a in range(i+1) for b in range(j+1)))
      for j in range(4)] for i in range(8)]

# Certify each coefficient polynomial over z in [lo,hi] by another
# Bernstein conversion, with z=lo+(hi-lo)*w. All nonzero entries are strict.
zeros=[]; lowers={}; total=0
for i in range(8):
    for j in range(4):
        p = S.Poly(B[i][j].subs(z,lo+(hi-lo)*w),w)
        if p.is_zero:
            zeros.append((i,j))
            continue
        d = p.degree()
        bb = [sum(p.nth(a)*R(comb(k,a),comb(d,a)) for a in range(k+1))
              for k in range(d+1)]
        assert min(bb)>0,(i,j,min(bb))
        lowers[i,j]=min(bb)
        total+=len(bb)
assert zeros == [(0,0),(7,0),(7,1)]
assert all(lowers[6,j] > 0 for j in range(4))
# P>0 for 0<v<1, any 0<=u<=1 by the i=6 Bernstein row.
# Also P >= 7*v^6*(1-v)*min_j lowers[6,j].
print("Bernstein: 8 x 4, 29 strict coefficient polynomials,",total,
      "strict rational z-coefficients; zeros",zeros)
print("Uniform row-6 lower bound >= 1/100:", min(lowers[6,j] for j in range(4)) >= R(1,100))
assert min(lowers[6,j] for j in range(4)) >= R(1,100)

# For 0<=r<=z, H_r<=pi^2/6-2r+r^2/2 and max|b_z|=(r+z)/(1+rz).
# The resulting scalar upper bound increases in r; its endpoint is negative.
beta_lo = R(693,1000)*(1-hi)/(1+hi)
log_ratio_lo = 2*R(693,1000)-R(1,15)  # log(15/4)>2log(2)-1/15
assert (1+hi**2)/(2*hi)>R(15,4)
assert (1-hi**2)/(2*hi*(1+hi**2))>R(7,2)
assert 2*beta_lo*R(7,2)>2
endpoint_upper = R(22,7)**2/6-2*lo+hi**2/2-2*beta_lo*log_ratio_lo
assert endpoint_upper < -R(6,1000)
print("Inner disk bound < -0.006: PASS")
print("All exact certificate checks PASS.")
