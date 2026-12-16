#!/usr/bin/env python3
"""Exact interval certificate for the Class 1953A singular coefficient.
All interval operations round outwards on a fixed rational grid.
No external libraries, floating point or unproved numerical sign decisions.
See asymptotics-agent19.md for the tail bounds.
"""
from fractions import Fraction as F

SCALE = 10**40

class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo, I) and hi is None:
            self.lo, self.hi = lo.lo, lo.hi
        else:
            a = F(lo) * SCALE
            b = F(lo if hi is None else hi) * SCALE
            self.lo = a.numerator // a.denominator
            self.hi = -((-b.numerator) // b.denominator)
        assert self.lo <= self.hi

    @classmethod
    def raw(cls, lo, hi):
        x = cls(0)
        x.lo, x.hi = lo, hi
        return x

    def __add__(self, other):
        b = I(other)
        return I.raw(self.lo+b.lo, self.hi+b.hi)

    __radd__ = __add__

    def __neg__(self):
        return I.raw(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-I(other))

    def __rsub__(self, other):
        return I(other) + (-self)

    def __mul__(self, other):
        b = I(other)
        v = [a*c for a in (self.lo, self.hi) for c in (b.lo, b.hi)]
        return I.raw(min(v)//SCALE, -((-max(v))//SCALE))

    __rmul__ = __mul__

    def inv(self):
        assert self.lo > 0 or self.hi < 0, 'interval crosses zero'
        return I.raw(SCALE*SCALE//self.hi, -((-SCALE*SCALE)//self.lo))

    def __truediv__(self, other):
        return self * I(other).inv()

    def __rtruediv__(self, other):
        return I(other) * self.inv()

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        ans = I(1)
        for _ in range(n):
            ans *= self
        return ans

    def inside(self, lo, hi):
        return F(lo) <= F(self.lo, SCALE) and F(self.hi, SCALE) <= F(hi)

    def display(self, places=15):
        d = 10**places
        l = self.lo*d//SCALE
        h = -((-self.hi*d)//SCALE)
        def fmt(x):
            return ('-' if x < 0 else '') + str(abs(x)//d) + '.' + str(abs(x)%d).zfill(places)
        return '['+fmt(l)+', '+fmt(h)+']'

# q0 = (19 - 3 sqrt(33))/8.  Exact squaring checks the enclosure.
qlo = F('0.22078900754823925255602069941790150566')
qhi = F('0.22078900754823925255602069941790150567')
assert 19-8*qhi > 0
assert (19-8*qhi)**2 < 297 < (19-8*qlo)**2
q = I(qlo, qhi)
r = q*(F(9,4)-(1+q))/(1+q-q*F(9,4))
assert q.inside(F(11,50), F(9,40)) and r.inside(0,F(1,3))
A = (1-q)**2/q

# E(s) = 1-C(-s), D(s)=d(-s), and derivatives with respect to s.
def E(s):
    return A*s/(q+s)*(1+q*s)/(1+s)**2

def Ep(s):
    return A*(q/(q+s)**2*(1+q*s)/(1+s)**2 +
              s/(q+s)*(q/(1+s)**2-2*(1+q*s)/(1+s)**3))

def D(s):
    return A*s/(1+s)**2

def Dp(s):
    return A*(1-s)/(1+s)**3

# Uniform bounds used by the analytical tail estimate, checked exactly.
qmin,qmax,rmax = F(11,50),F(9,40),F(1,3)
Amax = (1-qmin)**2/qmin
assert Amax < 3
assert rmax/qmin*(1-qmin)**2*(1+qmax*rmax) < 1
assert Amax*(1+qmax*rmax)/qmin < 14
assert Amax*((1+qmax*rmax)/qmin + qmax+2*(1+qmax*rmax)) < 25
assert 3/F(3,4) + 25*F(1,4)/(F(3,4)*(1-F(1,4)**2)) < 13
# Tail bound: (13*5 + (4/3)*25)/3 + 4 + 9 < 50.
assert (13*5+F(4,3)*25)/3+4+9 < 50

N=36
P,Pp,S,Sp = I(1),I(0),I(0),I(0)
# Loop i=N-1,...,0. P = product j=i+1..N of C_j,
# Pp = its derivative w.r.t. r.  Then append C_i if i>=1.
s = r*q**N
Pp = -Ep(s)*q**N
P = 1-E(s)
for i in reversed(range(N)):
    qi=q**i; s=r*qi
    S += D(s)*P
    Sp += Dp(s)*qi*P+D(s)*Pp
    if i:
        C=1-E(s); Cp=-Ep(s)*qi
        P,Pp = C*P, Cp*P+C*Pp
err=F(50,4**N)
Sp += I(-err,err)
assert Sp.inside(F('0.08367011285325'),F('0.08367011285327'))
print('q0:',q.display(20),'r0:',r.display(20))
print('d/dr S(-r) at r0:',Sp.display(14),'(certified positive)')

# P(q^2): C(q^(j+2))-1 = q^j*(1-q)^2*(1-q^(j+3)) /
# ((1-q^(j+1))*(1-q^(j+2))^2). At real q0 all factors exceed 1.
# For j>=1 the difference is bounded by 2 q^j (easy from q<=1/4).
# The product tail beyond j=N-1 lies in [1,1+2*sum bounds]
# since prod(1+x)<=1/(1-sum x) for nonnegative x with sum<1/2.
Pplus=I(1)
for j in range(N):
    Pplus*=1+q**j*(1-q)**2*(1-q**(j+3))/((1-q**(j+1))*(1-q**(j+2))**2)
Pplus*=I(1,1+F(16,3)/4**N)
assert Pplus.inside(F('2.19991268378807'),F('2.19991268378809'))
print('P(q0^2):',Pplus.display(14))
# r=q*(T^2-K)/(K-q*T^2). Its partial T derivative at T=3/2:
# q*2*T*K*(1-q)/(K-q*T^2)^2.
rT=3*q*(1+q)*(1-q)/(1+q-q*F(9,4))**2
# sqrt(3), sqrt(pi) certified using rational enclosures; pi bound via
# Machin identity pi=16 atan(1/5)-4 atan(1/239), alternating series.
def atan_bounds(x, n):
    s=sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)),F(0))
    nxt=s+(-1)**n*x**(2*n+1)/F(2*n+1)
    return min(s,nxt),max(s,nxt)
lo5,hi5=atan_bounds(F(1,5),40)
lo239,hi239=atan_bounds(F(1,239),40)
pi_lo,pi_hi=16*lo5-4*hi239,16*hi5-4*lo239
# Decimal rational square-root bounds; no floating point evaluation.
s3lo,s3hi=F('1.7320508075688772935274463415058'),F('1.7320508075688772935274463415059')
spilo,spihi=F('1.7724538509055160272981674833411'),F('1.7724538509055160272981674833412')
assert s3lo**2 < 3 < s3hi**2
assert spilo**2 < pi_lo < pi_hi < spihi**2
constant=I(s3lo,s3hi)*rT*Sp/(4*I(spilo,spihi)*Pplus)
assert constant.inside(F('0.01116841071266'), F('0.01116841071269'))
print('asymptotic amplitude:',constant.display(14))
print('PASS: exact rational interval certificate, including infinite-tail bounds')
