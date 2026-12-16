#!/usr/bin/env python3
"""Exact scalar certificate for prefix-resolved-poles-agent56.md.
No third-party dependency and no bounded minor scans.
"""
from fractions import Fraction as F
from math import comb

class P:
    def __init__(self,x=0):
        self.d=x.copy() if isinstance(x,dict) else ({(0,0):F(x)} if x else {})
    @staticmethod
    def cast(x):
        return x if isinstance(x,P) else P(x)
    def __add__(self,other):
        d=self.d.copy()
        for ij,c in self.cast(other).d.items(): d[ij]=d.get(ij,F(0))+c
        return P({ij:c for ij,c in d.items() if c})
    __radd__=__add__
    def __neg__(self): return P({ij:-c for ij,c in self.d.items()})
    def __sub__(self,other): return self+-self.cast(other)
    def __rsub__(self,other): return self.cast(other)+-self
    def __mul__(self,other):
        d={}
        for (i,j),a in self.d.items():
            for (p,q),b in self.cast(other).d.items():
                key=(i+p,j+q)
                d[key]=d.get(key,F(0))+a*b
        return P({ij:c for ij,c in d.items() if c})
    __rmul__=__mul__
    def __truediv__(self,other):
        d=self.cast(other).d
        assert len(d)==1
        (i,j),c=next(iter(d.items()))
        return self*P({(-i,-j):1/c})
    def __pow__(self,p):
        if p<0: return (P(1)/self)**(-p)
        ans=P(1)
        for _ in range(p): ans=ans*self
        return ans
    def bern(self,zl,zh,yl,yh):
        mi=min(i for i,j in self.d)
        mj=min(j for i,j in self.d)
        assert mj>=0
        # Clear negative powers of strictly positive z.
        d={(i-min(0,mi),j):c for (i,j),c in self.d.items()}
        dz=max(i for i,j in d)
        dy=max(j for i,j in d)
        u={}
        for (i,j),c in d.items():
            for p in range(i+1):
                for q in range(j+1):
                    v=c*comb(i,p)*zl**(i-p)*(zh-zl)**p*comb(j,q)*yl**(j-q)*(yh-yl)**q
                    u[p,q]=u.get((p,q),F(0))+v
        return [sum(c*F(comb(i,p),comb(dz,p))*F(comb(j,q),comb(dy,q))
                    for (p,q),c in u.items() if p<=i and q<=j)
                for i in range(dz+1) for j in range(dy+1)]


lam=F(89,100)
a0=25*lam/32
b=(lam**2*(1+lam**2)/(1-lam**2)**2-lam**2)/2
c=lam**3/8*(16*lam**4*(1+lam**4)/(1-lam**4)**3
           +12*lam**4/(1-lam**4)**2+2/(1-lam**4))
assert a0==F(89,128)
assert F(625,256)*b<40 and F(15625,2048)*c<253

z=P({(1,0):F(1)})
y=P({(0,1):F(1)})
rho=1-z
theta=F(13,25)
C=F(32,89)+F(121,89)*y
A=a0+40*y+253*y**2
D=z/2-3*z**2/8+z*y/4+y**2/8
f=D/z+z/2
def W(power,N):
    return (N**(power+2)-(N-z)**(power+2))/((power+1)*(power+2))-z*(N-f)**(power+1)/(power+1)
N2=1+3*y/2
W2=W(2,N2)
b0=rho-D/z
def phi(q):
    return (q+3*y)**2+(q+3*y)*z/2+z**2/12
def primitive(q):
    return (q+3*y)**3/3+(q+3*y)**2*z/4+q*z**2/12
I=z*(primitive(rho)-primitive(b0))
Ip=phi(b0)
W2p=(N2-f)**2
L0=3*rho/2+11*z/12+3*y
eta=F(3,8)+theta*A*L0
beta=C-eta*z/2
H=0
Hp=0
for j in range(1,4):
    a=a0*lam**(4*j)/(1-lam**4 if j==3 else 1)
    power=2+4*j
    N=1+5*y/2
    H+=a*W(power,N)
    Hp+=a*(N-f)**power
U=-C-F(1,2)+3*z/4-3*y/4+A*((1-theta)*W2p+theta*(1+2*y)**2)+Hp
R=C-F(1,2)-3*z/8+3*y/4+A*((1-theta)*W2p+theta*Ip)+Hp
L=R+2*beta
A0=rho*(rho+y)/2+rho*(rho**2-y**2)/6
margin=A0-(3*C-F(1,2)-3*z/8+3*y/4)*D-A*((1-theta)*W2+theta*I)-H
tests=[("epsilon penalty",beta),("sink penalty",1-eta*z),("u slope",-U),
       ("right slope",-R),("left slope",L),("margin",margin),
       ("D>=k^2/2",D-z**2/2),("D<=mk",rho*z-D),("fill point<=n+1",1+y-f)]
total=0
for n0,zl,zh in [(1000,F(19,40),F(27,50)),
                 (2000,F(477,1000),F(11,20)),
                 (10000,F(239,500),F(113,200)),
                 (20000,F(239,500),F(57,100))]:
    subtotal=0
    for name,e in tests:
        bc=e.bern(zl,zh,F(0),F(1,n0))
        assert all(c>0 for c in bc), (n0,name)
        subtotal+=len(bc)
        print("PASS",n0,name,len(bc),"strictly positive exact Bernstein coefficients")
    assert subtotal==3535
    total+=subtotal
    print("PASS n>=",n0,"density >=",1-zh,"coefficients",subtotal)
assert total==14140
print("PASS",total,"coefficients over four infinite-rank regions")
