"""Exact rational scalar certificate for the residual-volume upper bounds."""
from fractions import Fraction as Q
from math import factorial

def exp_bounds(x):
    x = Q(x)
    if x < 0:
        l, u = exp_bounds(-x)
        return 1/u, 1/l
    N = 32
    assert x < N+2
    l = sum((x**j / factorial(j) for j in range(N+1)), Q(0))
    return l, l + x**(N+1)/factorial(N+1)/(1-x/(N+2))

def f_bounds(c,z):
    a,b=exp_bounds(-2*c); d,e=exp_bounds(z); g,h=exp_bounds(z/2)
    base=c-3*z-4
    return base+(1+a)*d+2*g, base+(1+b)*e+2*h

def grad_bounds(c,z):
    a,b=exp_bounds(-2*c); d,e=exp_bounds(z); g,h=exp_bounds(z/2)
    return -3+(1+a)*d+g, -3+(1+b)*e+h

Ds=Q(9,10000); Dn=Q(6,10000)
Tl,Tu=Q('1.3027'),Q('1.3028')
assert Tl*Tl+Tl<3<Tu*Tu+Tu
zl,zu=Q('.528'),Q('.530')
assert exp_bounds(zl/2)[1] < Tl
assert exp_bounds(zu/2)[0] > Tu
assert Q('.035')**2 > 4*Ds/3
assert 1-Tu+3*zl-Ds-(zu+Q('.035'))>Q('.7')
assert exp_bounds(Q('.7'))[0] > 2
assert zl-Q('.035')>Q('.49')
assert f_bounds(Q('1.1006'), Q('.453'))[1]<0
assert grad_bounds(Q('1.10'),Q('.452'))[1]<0
assert grad_bounds(Q('1.11'),Q('.455'))[0]>0
c=Q('1.11'); z=Q('.454')
gl,gu=grad_bounds(c,z)
assert -Q('.001') < gl <= gu < Q('.001')
assert f_bounds(c,z)[0] - Q('.001')*Q('.002')>0
assert Q('.029')**2>4*Dn/3
assert Q('.452')-Q('.029')>Q('.42')
assert exp_bounds(Q(1))[0]>2
assert exp_bounds(-Q('.06'))[0]-1+Q('.06')>Ds
K=12+42/Q('.49')
for D,lower in [(Ds,Tl-1+Ds),(Dn,3*Q('.452')-Q('1.11'))]:
    assert lower>2*D
    assert (lower-2*D)**2>K*D
print('All rational scalar inequalities passed.')
