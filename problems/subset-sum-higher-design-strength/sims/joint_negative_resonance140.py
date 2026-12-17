"""Exact symbolic polynomial and rational margin checks for joint negative residuals."""
from fractions import Fraction as R
class Poly:
    def __init__(self, terms): self.d={k:v for k,v in terms.items() if v}
    @staticmethod
    def lift(x): return x if isinstance(x,Poly) else Poly({(0,0,0,0):x})
    def __add__(self,other):
        other=Poly.lift(other); d=self.d.copy()
        for k,v in other.d.items(): d[k]=d.get(k,0)+v
        return Poly(d)
    __radd__=__add__
    def __neg__(self): return Poly({k:-v for k,v in self.d.items()})
    def __sub__(self,other): return self+-Poly.lift(other)
    def __rsub__(self,other): return Poly.lift(other)+-self
    def __mul__(self,other):
        other=Poly.lift(other); d={}
        for k,v in self.d.items():
            for l,w in other.d.items():
                m=tuple(x+y for x,y in zip(k,l)); d[m]=d.get(m,0)+v*w
        return Poly(d)
    __rmul__=__mul__
    def __pow__(self,n):
        out=Poly.lift(1)
        for _ in range(n): out=out*self
        return out
    def __eq__(self,other): return self.d==Poly.lift(other).d
s,l,m,h=[Poly({tuple(int(i==j) for j in range(4)):1}) for i in range(4)]
e=l+m
C=4*e-2*s
B=-12*l*s*s+s*(24*e*l+18*l*l-12*h)-12*e*l*l+16*h*l
G=12*s*s*l*l+s*(-30*e*l*l-2*l**3+24*h*l)+e*l**3-32*e*h*l+12*h*h-2*h*l*l
RR=-B-12*h*l-15*h*m
B2=7*s*l-2*s*s+8*e*s+8*h
P=(4*s-24*l-58*m)*(8*RR-12*h*(l+2*s))-12*(-12*h+8*C*l)*B2
H=12*G-(12*l+15*m)*RR
assert 5*P-112*H == s*(15744*l*l*m-11008*l*h+2640*m*h)+3264*l**4-4416*l**3*m-7680*l*l*m*m+21024*l*l*h+43288*l*m*h+9600*m*m*h-10368*h*h
assert 21*e*e-39*e*l-6*l*l == -24*l*l+3*l*m+21*m*m
assert -(22*e+2*l)*(e+6*l)+2*(32*e*e+28*e*l)==2*(21*e*e-39*e*l-6*l*l)
assert G+l*B+12*h*l*l==2*l*s*(-3*e*l+8*l*l+6*h)-11*e*l**3-32*e*h*l+12*h*h+26*h*l*l
M=10**12
assert R(18*20,1)*R(17,10)/R(98,100)<625
assert R(108*2,1)*R(17,10)/R(98,100)**2<383
assert 625+383+1360<2520
assert R(2112,M)+R(15000,M*M)<1
assert R(2644,M)+R(340000,M*M)<1
assert R(10,1)/R(98,100)*R(17,10)+R(6,1)/R(98,100)**2*R(17,10)+11<40
assert R(12,1)*R(17,10)*5/R(98,100)<105
assert R(32*400+28*20,1)*R(17,10)/R(98,100)<23200
assert 17680+23200+16<50000
assert 105+49+92+176+R(23,100)<500
assert 3264-R(4416,100)-R(7680,10000)>0
assert 15744-11008>0 and 21024-10368>0
assert 100**14>8**3*10**24
assert (10**9)**19>(88*8*10**6)**4*(2*10**20)**3
assert (10**9)**5>352*10**40
print("Joint negative residual: exact multivariate identity and numerical margins PASS")
