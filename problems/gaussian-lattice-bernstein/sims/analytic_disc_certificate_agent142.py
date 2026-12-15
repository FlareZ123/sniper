#!/usr/bin/env python3
"""Exact rational certificate for an analytic-disc upper bound K_* < 7931/10000."""
from fractions import Fraction as F
from math import sqrt

# w_m=(-1)^m a_(2m+1), f(z)=sum a_n z^n, f(i)=i.
W = [1197061, -290110, 150950, -99020, 72613, -56841, 46442, -39110, 33683, -29517, 26224, -23562, 21368, -19530, 17971, -16632, 15471, -14455, 13560, -12764, 12054, -11416, 10839, -10316, 9840, -9405, 9005, -8638, 8298, -7984, 7692, -7420, 7167, -6930, 6709, -6501, 6305, -6121, 5948, -5784, 5630, -5483, 5345, -5213, 5088, -4970, 4857, -4750, 4647, -4550, 4457, -4368, 4284, -4203, 4126, -4052, 3982, -3915, 3851, -3790, 3732, -3677, 3625, -3576, 3530, -3486, 3446, -3408, 3375, -3345, 3319, -3298, 3284, -3277, 3281, -3301, 3349, -3451, 3719, -1958]
N = len(W)
w = [F(a, 10**6) for a in W]
assert sum(w) == 1

def tails(a):
    return [sum(a[k:]) for k in range(len(a))]

v = [F(0)] * (2*N-1)
for i in range(N):
    for j in range(N):
        v[i+j] += w[i]*w[j]
C1 = 1 + 2*sum(t*t for t in tails(w)[1:])
C2 = 2*sum(t*t for t in tails(v))

# Represent sin((2m+1)theta) as an integer polynomial of s=sin(theta).
# sin(3theta)=3s-4s^3; p_(m+1)=2(1-2s^2)p_m-p_(m-1).
P = [[0, 1], [0, 3, 0, -4]]
for m in range(1, N-1):
    cur, old = P[-1], P[-2]
    nex = [0]*(len(cur)+2)
    for k, a in enumerate(cur):
        nex[k] += 2*a
        nex[k+2] -= 4*a
    for k,a in enumerate(old):
        nex[k] -= a
    P.append(nex)

# I_k=int_0^pi sin^k(theta)dtheta = alpha_k*pi+beta_k.
I = [(F(1), F(0)), (F(0), F(2))]
for k in range(2, 2*N):
    I.append(tuple(F(k-1,k)*c for c in I[k-2]))

# Integrate p(s)/(1+s) exactly using polynomial long division.
# Integral of 1/(1+sin theta) from 0 to pi is 2.
A,B = F(0),F(0)
for m, p in enumerate(P):
    rem = p[:]
    a,b = F(0),F(0)
    for k in range(len(rem)-1,0,-1):
        q = rem[k]
        rem[k] -= q
        rem[k-1] -= q
        a += q*I[k-1][0]
        b += q*I[k-1][1]
    assert all(x == 0 for x in rem[1:])
    b += 2*rem[0]
    A += (-1)**m*w[m]*a
    B += (-1)**m*w[m]*b

# Certified Machin interval: pi=16 atan(1/5)-4 atan(1/239).
def atan_bounds(q,n):
    s=sum((F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)), F(0))
    t=s+F((-1)**n,(2*n+1)*q**(2*n+1))
    return min(s,t),max(s,t)
a,b = atan_bounds(5,160)
c,d = atan_bounds(239,60)
lo,hi=16*a-4*d,16*b-4*c
Jlo=min(A*lo+B,A*hi+B)
Jhi=max(A*lo+B,A*hi+B)
assert Jlo > 0
K2=(F(4,3)*C1**3*C2)/(Jlo**4)
assert K2 < F(7931,10000)**2
# Exact rational auxiliary intervals make the check easy to audit.
assert F(1113340,10**6)<C1<F(1113341,10**6)
assert F(2751727,10**6)<C2<F(2751728,10**6)
assert F(1684406,10**6)<Jlo<=Jhi<F(1684407,10**6)
print(f'polynomial degree={2*N-1}, coefficients sum={sum(W)}')
print(f'C1={float(C1):.12f}, C2={float(C2):.12f}, J_linear={float(Jlo):.12f}')
print(f'K_bound={sqrt(float(K2)):.12f} < 0.7931 (exact rational squared check)')
