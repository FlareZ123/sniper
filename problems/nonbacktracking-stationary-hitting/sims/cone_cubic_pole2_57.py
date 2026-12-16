"""Exact scalar checks for the cubic X=248 cross-row/pole-order lemma."""
from fractions import Fraction as F

X, b, a, Y, g, v0 = 248, 92, 1219, 3286, 2820, 465
u = X - 4
t, w, v, h = F(1, X+Y), F(1, u+a+1), F(1, v0+b+1), F(X, X+Y)
eta = 1/(h/w+(1-h)/v)
Gi, Go, ci, co, c = 1/(1-t-w), 1/(1-t-v), 1/(1-2*w), 1/(1-2*v), 1/(1-w-v)
L = Gi + X*ci + a*c
Lam, go = L - 3*ci, Go+b*c+v0*co
D = (1-t-w)*(w+t-2*t*eta/(1+eta))
U = (1-2*t)*t/(1+eta)+(w-t)**2
W = (1-2*t)*t/(1+eta)+(v-t)**2
Ccross = (1-2*t)*t/(1+eta)+(w-t)*(v-t)
Q = (1-t-w)*(h+(1-h)*w/(1-t))
A, delta = Q-X*U, D-U
zeta = delta-A
C0 = Lam*delta-ci*zeta-1
zmax, s0 = zeta-2*ci/L**2, zeta-3*ci/L**2
ds, K = 1/L-A, c*c/((Go+b*c+2*v0*co)*L**2)
q0 = 1-(1-F(2,X))*ds/s0-(1-F(2*b,X))*K*a/s0
upper = ((ci*delta+2*ci*zmax-C0)/Lam-ci/L**2)/s0
lower = 1-2*q0
assert X*a == Y*b and u*v0 == (a+1)*(b+1)
assert s0 > 0 and ds > 0 and K > 0 and Lam > 0
assert C0 > 3*ci*zmax > 0
assert upper < F(-88,100) < F(-41,100) < lower

p = 23

def valuation(x):
    n, d = x.numerator, x.denominator
    assert n != 0
    k = 0
    while n % p == 0:
        k += 1
        n //= p
    while d % p == 0:
        k -= 1
        d //= p
    return k

def residue(x):
    assert x.denominator % p != 0
    return x.numerator * pow(x.denominator,-1,p) % p

assert (valuation(go), valuation(co), valuation(c)) == (-2,0,-1)
assert all(valuation(x)==0 for x in (D,U,Q,W,Ccross))
assert residue(p*p*go)==8 and residue(p*c)==9
k = c/(p*go)
kappa = residue(Ccross/k)
assert kappa==9 and (2*kappa)%p != 0
print('cross rows distinct: normalized twin upper < -0.88, lower > -0.41')
print('p=23: valuations (-2,0,-1), cross inhomogeneous residue', kappa)
print('PASS: scalar premises for strict pole order >=3')
print('C0/(3 ci zmax)', C0/(3*ci*zmax))
print('upper',upper)
print('lower',lower)
