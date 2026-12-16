"""Exact polynomial and interval identities; standard library only."""
from fractions import Fraction as Q
from math import comb
from collections import defaultdict
class P:
    def __init__(self,a=0):
        self.a={k:Q(v) for k,v in (a.items() if isinstance(a,dict) else [((0,0),a)]) if v}
    def __add__(self,q):
        q=asP(q); out=defaultdict(Q,self.a)
        for k,v in q.a.items():out[k]+=v
        return P(out)
    __radd__=__add__
    def __neg__(self):return P({k:-v for k,v in self.a.items()})
    def __sub__(self,q):return self+-asP(q)
    def __rsub__(self,q):return asP(q)+-self
    def __mul__(self,q):
        q=asP(q);out=defaultdict(Q)
        for (i,j),v in self.a.items():
            for (k,l),w in q.a.items():out[(i+k,j+l)]+=v*w
        return P(out)
    __rmul__=__mul__
    def __pow__(self,n):
        assert n>=0
        p=P(1)
        for _ in range(n):p=p*self
        return p
    def __eq__(self,q):return self.a==asP(q).a
    def __call__(self,x,r=0):return sum(v*x**i*r**j for (i,j),v in self.a.items())
    def derivative(self,n):
        return P({(i-1,j):i*v for (i,j),v in self.a.items() if i}) if n==0 else P({(i,j-1):j*v for (i,j),v in self.a.items() if j})
def asP(p):return p if isinstance(p,P) else P(p)
x=P({(1,0):1});r=P({(0,1):1})
f=-x*x+(76*x*x+448*x-256)*r+8*x*(7*x-8)*r*r
g=2*x*f.derivative(0)-r*f.derivative(1)
p=2625*x**5+20680*x**4-450176*x**3+537600*x**2-315392*x+163840
N=x*x*(16-7*x);D=1024-896*x+2480*x*x-266*x**3
assert -x*x*D**2+(76*x*x+448*x-256)*N*D+8*x*(7*x-8)*N*N ==4*x*x*(7*x-8)*p
assert -4*x*x*D*D+(228*x*x+448*x+256)*N*D+112*x*x*N*N==56*x**3*p
rho=15*x-8;L=x+(7*x-8)*r
assert (x-8)*(L-3*r*rho)*rho+8*((1+r)*rho-L)*(L-r*rho)==15*x*f-Q(1,2)*rho*g
d=x
A=268*d-8*d*d-1
B=56*(33+4*d)-A
assert 392**2==14*10976
M=15*(8+d*d)*(9+d)*10976*(1+d)-(1568+B)**2*(1+d)-28*(56*(1+d)**2+A)**2-224*(1-d)**3*(1+d)
expected=93267+626055*d-1148072*d*d+568608*d**3+100992*d**4-64*d**5
assert M==expected
a=[expected.a.get((j,0),0) for j in range(6)]
b=[sum(a[j]*Q(comb(i,j),comb(5,j)) for j in range(i+1)) for i in range(6)]
assert all(c>0 for c in b)
assert sum(b[i]*comb(5,i)*d**i*(1-d)**(5-i) for i in range(6))==expected
xl=Q(9063,10000);xh=Q(9064,10000)
assert p(xl)>0>p(xh)
assert 13125*xh**4+82720*xh**3-1350528*xl**2+1075200*xh-315392<0
Nl=xl**2*(16-7*xh);Nh=xh**2*(16-7*xl)
Dl=1024-896*xh+2480*xl**2-266*xh**3
Dh=1024-896*xl+2480*xh**2-266*xl**3
assert 0<Dl<Dh
rl=Q(386,100000);rh=Q(388,100000)
assert rl<Nl/Dh<Nh/Dl<rh
el=Q(95,100);eh=Q(96,100)
assert el**2<xl<xh<eh**2
assert Q(3,1000)<el*rl<eh*rh<Q(1,250)
assert Q(15,100)<(xl+(7*xl-8)*rh)/(15*xh-8)
assert xh/(15*xl-8)<Q(17,100)
assert 76*Q(9,10)**2+448*Q(9,10)-256-16*Q(92,100)*(8-7*Q(9,10))*Q(5,1000)>0
assert (32+6*Q(92,100))*Q(5,1000)/8<Q(1,40)
assert (28+5*Q(92,100)+4*Q(92,100)*Q(5,1000))/7<Q(466,100)
assert Q(9,10)+(7*Q(9,10)-8)*Q(5,1000)>0
assert (28+5*Q(9,10)-Q(92,100)/40)/7>0
assert (1+Q(5,1000))**2+Q(1,40)<Q(104,100)
assert 14*Q(866,100)**2+8*Q(92,100)*Q(104,100)**2+1<120*Q(89,10)
assert Q(92,100)**4/Q(55,10)**2<1
assert 4/(eh*Q(17,100))>24
assert 4/(el*(Q(15,100)-3*rh))<32
assert el*(Q(15,100)-rh)>Q(138,1000)
assert 24*Q(83,100)**2>eh*(1+rh)
assert 24*18*Q(138,1000)>8
print('Exact elimination, stationarity, central-margin Bernstein identity, and all rational enclosure checks passed.')
print('Root bracket:',xl,xh,'; Bernstein coefficients:',b)
