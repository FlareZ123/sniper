#!/usr/bin/env python3
"""Exact rational certificate for the 544-variable four-local SOS obstruction."""
from fractions import Fraction as Q
from itertools import product

H = list(product(range(17), range(16), range(2)))
e = (0, 0, 0)
A, B, C = (0, 1, 0), (1, 0, 0), (0, 0, 1)
eps, h = Q(1, 320), Q(1, 4800)
delta, eta = Q(1, 7**12), Q(1, 10**18)


def mul(g, k):
    u, d, b = g
    v, j, c = k
    return ((u + pow(3, d, 17)*v) % 17, (d+j) % 16, (b+c) % 2)


def inv(g):
    u, d, b = g
    return ((-pow(3, -d, 17)*u) % 17, (-d) % 16, b)


assert len(H) == 544 and len(set(pow(3, i, 17) for i in range(16))) == 16
assert all(mul(g, inv(g)) == mul(inv(g), g) == e for g in H)
w = {pow(3, i, 17): Q(15-i, 16) for i in range(16)}
w[0] = Q(0)
t = {g: (Q(g[0] == 0) + eps*w[g[0]])*(g[2] == 0) for g in H}
labels = [inv(C), inv(A), inv(B), e]
local = [[t[mul(g, k)] for g in labels] for k in H]
S = sum(z*z for z in t.values())
assert all(z[0]*z[j] == 0 for z in local for j in (1, 2, 3))
assert all(sum(z[j]**2 for z in local) == S for j in range(4))
R = sum((z[1]+eps*z[2]-z[3])**2 for z in local)
assert S/16 == Q(655391, 655360)
assert R/16 == Q(42799, 67108864000)
# Independently expand the local F=t0*(-h*t0+t1+eps*t2-t3)^2.
coeff = (-h, Q(1), eps, Q(-1))
F = {}
for i,j in product(range(4), repeat=2):
    a = [1,0,0,0]
    a[i] += 1
    a[j] += 1
    a = tuple(a)
    F[a] = F.get(a, Q(0)) + coeff[i]*coeff[j]

def value(exponents, z):
    v = Q(1)
    for a,x in zip(exponents,z):
        v *= x**a
    return v

def lap(z):
    total = Q(0)
    for a,c in F.items():
        for i,k in enumerate(a):
            if k:
                b = list(a)
                b[i] -= 1
                total += c*2*k*(2*k-1)*value(b,z)
    return total

T = sum(map(lap, local))/S
assert T == 2*R/S - 2*eps**2/15 == Q(-6703,251670144000)
radial = 6*(len(H)+4)*sum(t.values())**2/S
assert radial <= 6*(len(H)+4)*len(H)
assert T+30*delta+eta*radial < 0
assert T+30*delta+eta*6*(len(H)+4)*len(H) < 0
# Every unperturbed coefficient lies in Z/(4800^2); hence 3 eta
# cannot cancel a nonzero pair monomial.  The pure-power derivative
# matrix is invertible by clearing 7-free denominators and reducing
# after multiplication by 7^12: scalar 30 modulo 7.
assert all((c*4800**2).denominator == 1 for c in F.values())
assert 0 < 3*eta < Q(1, 4800**2)
assert (4800**2*10**18) % 7 and 30 % 7
print(f"PASS m={len(H)}, 544 exact local derivative evaluations, S={S}, R={R}, T={T}, full margin={T+30*delta+eta*radial}")
