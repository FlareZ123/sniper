#!/usr/bin/env python3
"""Exact scalar margins in sharp-limsup-agent2.md; no spectral sampling."""
from fractions import Fraction as Q
from math import factorial

# Rational interval arithmetic for exp, with a geometric tail on [0,3].
def exp(x):
    x = Q(x)
    if x < 0:
        l, u = exp(-x)
        return 1/u, 1/l
    assert x <= 3
    l = sum((x**j / factorial(j) for j in range(33)), Q(0))
    u = l + x**33 / factorial(33) / (1-x/34)
    return l, u

def add(*xs):
    return sum((x[0] for x in xs), Q(0)), sum((x[1] for x in xs), Q(0))

def mul(q, x):
    q = Q(q)
    return (q*x[0], q*x[1]) if q >= 0 else (q*x[1], q*x[0])

def const(x):
    return Q(x), Q(x)

def roots(c, ns=False):
    v = add(exp(c/3), mul(2, exp(c/6)), const(-4))
    return add(v, exp(-5*c/3)) if ns else v

def g(z):
    return add(const(4+3*z), mul(-1, exp(z)), mul(-2, exp(z/2)))

def gp(z):
    return add(const(3), mul(-1, exp(z)), mul(-1, exp(z/2)))

def f(c,z):
    return add(const(c-3*z-4), exp(z), exp(z-2*c), mul(2,exp(z/2)))

def fp(c,z):
    return add(const(-3), exp(z), exp(z-2*c), exp(z/2))

slo, shi = Q('1.2716'), Q('1.2717')
nlo, nhi = Q('1.0914'), Q('1.0915')
assert roots(slo)[1] < 0 < roots(shi)[0]
assert roots(nlo,True)[1] < 0 < roots(nhi,True)[0]
# Concavity/convexity and derivative brackets give rigorous extremum bounds.
zl, zr, zm = Q('.528'), Q('.530'), Q('.529')
assert gp(zl)[0]>0>gp(zr)[1]
G, Gp = g(zm), gp(zm)
assert G[1] + max(abs(Gp[0]), abs(Gp[1]))*(zr-zm) < Q('1.2843')
c=Q('1.1051'); zl,zr,zm=Q('.452'),Q('.455'),Q('.4531')
assert fp(c,zl)[1]<0<fp(c,zr)[0]
F,Fp=f(c,zm),fp(c,zm)
assert F[0] - max(abs(Fp[0]),abs(Fp[1]))*max(zm-zl,zr-zm)>0
# Monotonicity in c pins the optimizer for the full nonsingular c interval.
assert fp(nlo,Q('.450'))[1]<0
assert fp(nhi+Q('.001'),Q('.455'))[0]>0
D,K=Q('.0137'),Q('.47')
assert Q('1.2843')-slo<D and Q('1.1051')-nlo==D
assert Q('.45')**2>(Q(4,3)+5/K)*D
assert Q(3,4)*Q('.14')**2>D
assert Q('.31')**2/4>D  # rank >= 2 exclusion
assert Q('.67')/slo<Q('.55') and Q('.595')/nlo<Q('.55')
assert min(slo-Q('.67'),nlo-Q('.595'))>Q('.49')
assert exp(Q('.49'))[0]>Q(3,2)
assert exp(nlo)[0]>Q(3,2)
assert exp(Q('-.18'))[0]-1+Q('.18')>D
assert Q(1,2)-Q('.18')/6==K
assert 2/Q('.31')<Q('6.5')
assert 5/K>4*Q('6.5')**2*D
assert 13**2*K*D<Q('1.2')**2 and Q('2.2')**2<5
assert Q('.67')+Q('6.5')*D+Q('.18')<nlo
# The piecewise necessary lower bounds are minimized at z=c/3.
cs=shi+Q('.001'); cn=nhi+Q('.001')
assert add(exp(cs/3),exp(cs/6))[1]<3
assert add(exp(cn/3),exp(cn/3-2*nlo),exp(cn/6))[1]<3
assert 2*exp(-2*slo/3)[1]<1  # derivative of singular z>=c/3 branch >0
print('PASS: all exact scalar brackets, cutoff, overlap and piecewise derivative margins')
