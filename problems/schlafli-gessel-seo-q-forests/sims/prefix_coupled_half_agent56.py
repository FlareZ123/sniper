#!/usr/bin/env python3
"""Exact bivariate Bernstein certificate for prefix-coupled-half-agent56.md.
No third-party dependency, no bounded minor scans.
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

z=P({(1,0):F(1)})
y=P({(0,1):F(1)})
rho=1-z
theta=F(9,40)
C=F(4,9)+y
A=F(77,100)+4*y+9*y**2
D=z/2-3*z**2/8+z*y/4+y**2/8
p=D/z+z/2
N=1+3*y/2
W=-N**2*z**2/2+N**2*z*p+N*z**3/3-N*z*p**2-z**4/12+z*p**3/3
b0=rho-D/z
def phi(q):
    return (q+2*y)**2+(q+2*y)*(z+y)/2+(z+y)*(2*z+y)/24
def primitive(q):
    return (q+2*y)**3/3+(q+2*y)**2*(z+y)/4+q*(z+y)*(2*z+y)/24
I=z*(primitive(rho)-primitive(b0))
Ip=phi(b0)
Wp=(N-p)**2
L0=3*rho/2+11*z/12+15*y/8
eta=F(3,8)+theta*A*L0
beta=C-eta*z/2
U=-C-F(1,2)+3*z/8-3*y/4+eta*z+A*((1-theta)*Wp-theta*Ip+2*theta)
R=C-F(1,2)-3*z/8+3*y/4+A*((1-theta)*Wp+theta*Ip)
L=R+2*beta
A0=rho*(rho+y)/2+rho*(rho**2-y**2)/6
margin=A0-(3*C-F(1,2)-3*z/8+3*y/4)*D-A*((1-theta)*W+theta*I)
tests=[("epsilon penalty",beta),("sink penalty",1-eta*z),("u slope",-U),
       ("right slope",-R),("left slope",L),("margin",margin),
       ("D>=k^2/2",D-z**2/2),("D<=mk",rho*z-D),("p<=n+1",1+y-p)]
total=0
for name,e in tests:
    bc=e.bern(F(239,500),F(1,2),F(0),F(1,10000))
    assert all(c>0 for c in bc)
    total+=len(bc)
    print("PASS",name,len(bc),"strictly positive exact Bernstein coefficients")
assert total==219
print("PASS",total,"coefficients; all n>=10000 and 239/500<=k/n<=1/2")
