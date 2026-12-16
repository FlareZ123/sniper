"""Independent exact symbolic reconstruction of the all-order branch optimizer.

This verifies the algebraic identities, not the spectral/graph proof.
Run with Python and SymPy. No floating-point arithmetic is used.
"""
import sympy as sp

x, u, v, w, S, c = sp.symbols('x u v w S c')
a = x + 1/x
n = a + 2
T = 2*a
beta = a - 2
us = [u, v, w]
p = [x*(1/t-t)/(1-x*x) for t in us]
z = [(1-x*t*t)/((1-x)*t) for t in us]
f = [(1/t+x*t-1-x)/((1+x)*beta) for t in us]
fm = [(x/t+t-1-x)/((1+x)*beta) for t in us]
b = [f[i]-sum(fm[j] for j in range(3) if j != i) for i in range(3)]
d = sp.prod(z) - sum(p[i]*sp.prod(z[j] for j in range(3) if j != i) for i in range(3))
ts = []
for i in range(3):
    j, k = [j for j in range(3) if j != i]
    ts.append(b[i]*(z[j]*z[k]-p[j]*z[k]-p[k]*z[j])
              + b[j]*p[j]*z[k] + b[k]*p[k]*z[j])
W = sum(f[i]*ts[i] for i in range(3)) - d*(sum(p)-T)/beta
h = (a*n+1)*d + a*W
H = h/a * u*v*w*(1-x)**3*(1+x)*beta**2
s1, s2, s3, C = sp.symbols('s1 s2 s3 C')
D = (1-2*x + x*x*(s1*s1+2*s1*s3-s2*s2-2*s2)
     + (-x**4+2*x**3)*s3*s3)
V = ((2*x**3-2*x*x)*s1*s1 + (-2*x**3+2*x)*s1*s2
     + (-2*x**4+2*x**3-2*x*x+2*x)*s1*s3 + (2*x*x-2)*s1
     + (2*x*x-2*x)*s2*s2 + (2*x**4-2*x*x)*s2*s3
     + (-2*x**3+2*x*x-2*x+2)*s2
     + (-6*x**3+6*x*x)*s3*s3 + (6*x**3-6*x)*s3 -6*x*x+6*x)
C0 = beta**2*(n+1/a+T/beta)
H_formula = (C*D+V).subs({s1:u+v+w,s2:u*v+u*w+v*w,s3:u*v*w,C:C0})
assert sp.cancel(H-H_formula) == 0
print('PASS normalized recurrence H = C0 D + V')
Q = sp.Poly(sp.expand((C*D+V).subs({s1:S+w,s2:c+w*S,s3:c*w})),S)
A0 = C*x*x*(1-w*w)-2*x*(x-w)*(w-1)*(x-1)
B0 = -2*(1-w)*(1-x*x)*(1-c*x)*(1+w*x)
assert sp.factor(Q.coeff_monomial(S*S)-A0) == 0
assert sp.factor(Q.coeff_monomial(S)-B0) == 0
print('PASS exact balancing quadratic coefficients')
numerator = (1-x)**2*(x**6+2*x**5+2*x**3+2*x+1)
assert sp.cancel(C0*x**3-numerator/(1+x*x)) == 0
gap = x*x*(4*(1-x)+4*x*x*(1-x)+x**4*(3-x*x))
assert sp.expand(1+x*x-numerator-gap) == 0
print('PASS exact C0 inequality identity')
print('All four symbolic obligations PASS')
