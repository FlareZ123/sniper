from fractions import Fraction as F
from itertools import combinations
from math import comb, prod, isqrt

# Independently enumerate the Director core and all strict inequalities.
a,L=F(17,16),F(1561,4)
x=[a]*3+[F(1)]*3
C=[sum(prod(q) for q in combinations(x,k)) for k in range(7)]
T=(C[4]-C[5]/L)*C[5]/C[6]
y3=T-(C[3]-a**3);Y=F(427009,100000)
E=T/L+C[6]*L/C[5]
assert 1<a**3<y3<Y**3 and Y<5
assert E-(C[2]-3*a*a)-3*Y*Y>0
assert E-(C[2]-3*a*a)<55
assert C[5]/L**5>F(8784,10**10)**2
s,z=F(3789,10),F(413896,100000)
assert z**3<71-36/s
assert s/6+(90-36/s)/s-12-3*z*z<0
assert C[5]/L**5>6/s**5
print('PASS Director exact strict comparisons')

# Independent rational intervals for the A48 rank-two supporting functional.
def sqbr(x,d=10**20):
    n=isqrt(x.numerator*d*d//x.denominator)
    return F(n,d),F(n+1,d)
alpha,beta,gamma=F(287,100),F(623,100),F(1153,100)
sqrt3lo,sqrt3hi=sqbr(F(3)); alo,ahi=1/(3*sqrt3hi),1/(3*sqrt3lo)
for q in range(4,7):
    lo,hi=sqbr(F(1,comb(q,2)))
    upper=comb(q,3)*hi**3-alpha*comb(q,4)*lo**4+beta*comb(q,5)*hi**5-gamma*comb(q,6)*lo**6
    assert upper<alo
s=F(346);T=90-36/s;E=T/s+s/6
lo,hi=sqbr(E)
assert T-ahi*E*hi-15*alpha/lo+6*beta/E-gamma/(E*lo)>0
print('PASS A48 balanced inequalities and s=346 contradiction')

# Uniform robust folding constants (the analytic proof establishes the scaling).
tmax=F(1,10000);N=209
assert F(208*200**2,50000000)<F(1,6)
assert 5*F(208*200**2,50000000)<1
assert F(208*200**2,50000000)+tmax**4/50000000<F(1,5)
assert 3*tmax**3<F(1,200)
assert F(183,200)<1
assert F(122,200)<F(9,10)**2
assert F(9,10)+tmax/100<1
assert (1+tmax)**3<1+4*tmax
assert 50*(1+tmax)**3<51
assert 5*(1+tmax)/3<2
assert F(64-12,3)+2*(N+12)*tmax<18
assert F(9,4)*18<49
assert 332+65*(N+12)+64*N==28073
# Explicit deficit exclusion for s<=378.55.
tau=F('0.0000045');delta=F(1,10**56)
assert delta<tau**9/50000000
s=F(7571,20);T0=90-36/s;E0=s/6+T0/s;z=(E0-12)/3
assert T0-19-F(13,100)>0
assert (T0-19-F(13,100))**2>z**3
assert 28073*tau+F(625,2)*delta/347<F(13,100)
assert 83+28073*tau<89
print('PASS robust folding constants and explicit top-rank deficit > 1e-56')
