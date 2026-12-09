"""Exact rational constants for the analytic diffuse-pruning theorem."""
from fractions import Fraction as F
from math import factorial

def exp_partial(x, k):
    return sum((x**j / factorial(j) for j in range(k+1)), F(0))

# Elementary bounds on e, exp(-a), log 2, the fixed point omega.
e_lower = exp_partial(F(1),5)
e_upper = e_lower + F(7,4320) # 1/6! times 1/(1-1/7)
assert F(27,10) < e_lower < e_upper < F(2719,1000)
assert 1/e_upper > F(9,25)
a=F(9,25)
assert exp_partial(a,3) > F(10,7)
assert exp_partial(-a,5) > 1-F(21,25)*a
assert 2*(F(1,2)-a/3+a*a/8) < F(4,5)
assert e_lower**7 > 1000 and e_lower**8 > 2000
assert exp_partial(F(709,1250),5) > F(1250,709)
assert exp_partial(F(1733,2500),6) > 2
assert exp_partial(-F(229,500),5) > F(1719,2719)

# Uniform moments for pruned tree and full root.
m, M, q, h=F(21,25),F(25,4),F(4,5),F(77,50)
assert 1 + m*M <= M
assert 1+2*m*M+m*268+q*M*M < 268
assert 2+2*h*M+m*329+q*M*M < 329
assert 1+2*M+268+M*M < 321
assert 1+2*(1+M)+(1+2*M+329)+(1+M)**2 < 411
assert F(727,2)**2 > 321*411
assert F(10,19)*321 + F(727,2) + F(29,4) + F(128400,100000) < 541

# Final quantitative bound and conversion to matching deficit.
eps=F(1,125000); N=1000; k=28; d=k+2
C=F(1,2*N)+33*eps+F(1733,2500)*(F(709,1250)**2+2*F(7,10)**k+541*eps+d*8*eps)
assert C < F(1141,5000)
assert F(1141,5000)*287 <= F(229,1000)*286
assert eps*286/2 < F(229,1000)
print('PASS: all exact rational bounds')
print('C =',C,'=',float(C))
print('max aggregate overlap =',eps,'; improvement factor',eps/F(1,10**7))
