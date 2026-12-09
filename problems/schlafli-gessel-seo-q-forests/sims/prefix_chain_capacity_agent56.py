#!/usr/bin/env python3
"""Exact scalar certificate for prefix-chain-capacity-agent56.md.
No minor enumeration and no third-party dependency.
"""
from fractions import Fraction as F
from math import comb

# Laurent polynomials in n, with exact rational coefficients.
class L:
    def __init__(self, x=0):
        self.d = x.copy() if isinstance(x, dict) else ({0:F(x)} if x else {})
    @staticmethod
    def cast(x):
        return x if isinstance(x,L) else L(x)
    def __add__(self,other):
        d=self.d.copy()
        for i,c in self.cast(other).d.items(): d[i]=d.get(i,F(0))+c
        return L({i:c for i,c in d.items() if c})
    __radd__=__add__
    def __neg__(self): return L({i:-c for i,c in self.d.items()})
    def __sub__(self,other): return self+-self.cast(other)
    def __rsub__(self,other): return self.cast(other)+-self
    def __mul__(self,other):
        d={}
        for i,a in self.d.items():
            for j,b in self.cast(other).d.items(): d[i+j]=d.get(i+j,F(0))+a*b
        return L({i:c for i,c in d.items() if c})
    __rmul__=__mul__
    def __truediv__(self,other):
        d=self.cast(other).d
        assert len(d)==1
        i,c=next(iter(d.items()))
        return self*L({-i:1/c})
    def __pow__(self,p):
        if p<0:
            return (L(1)/self)**(-p)
        ans=L(1)
        for _ in range(p): ans=ans*self
        return ans
    def eval(self,x): return sum(c*F(x)**i for i,c in self.d.items())
    def translated_coeffs(self,t):
        assert min(self.d)>=0
        return [sum(c*comb(i,j)*t**(i-j) for i,c in self.d.items() if i>=j)
                for j in range(max(self.d)+1)]

lam=F(18,25)
a=lam/(1-lam**4)
b=(lam**2*(1+lam**2)/(1-lam**2)**2-lam**2)/2
c=lam**3/8*(16*lam**4*(1+lam**4)/(1-lam**4)**3
           +12*lam**4/(1-lam**4)**2+2/(1-lam**4))
assert F(25,32)*a <= F(77,100)
assert F(625,256)*b <= 4
assert F(15625,2048)*c <= 9
n=L({1:F(1)})
N=n+F(3,2)
C=1+4*n/9
A=F(77,100)*n**-1+4*n**-2+9*n**-3

def increasing_margin(e):
    assert e.d[1]>0 and all(c<0 for i,c in e.d.items() if i<0)
    assert e.eval(120)>0

increasing_margin(C+n/2-A*N**2)
increasing_margin(C+n/2-A*(N-n/2)**2-3*n/8)
der=C+A*(11*n/24+F(5,4))**2-n/2-9*n/64+F(3,4)
assert der.d[1]<0 and all(c>0 for i,c in der.d.items() if i<0)
assert der.eval(120)<0
Rmax=5*n/16+F(1,2)
mon=(5*n/6+F(15,4)-3*Rmax/4)*(n/8+F(1,4))-3*Rmax**2/8
assert mon.d=={2:F(235,6144),1:F(349,768),0:F(3,4)}

for rho,n0 in [(F(53,100),200),(F(21,40),500),
               (F(523,1000),2000),(F(261,500),10000)]:
    k=(1-rho)*n
    m=rho*n
    D=k*n/2-3*k**2/8+k/4+F(1,8)
    p=D/k+k/2
    W=-N**2*k**2/2+N**2*k*p+N*k**3/3-N*k*p**2-k**4/12+k*p**3/3
    A0=n*m*(m+1)/2+m*(m+1)*(m-1)/6
    E=A0-(3*C-n/2+F(3,4))*D-A*W+3*D**2/(8*m)
    P=n**5*E
    coeffs=P.translated_coeffs(n0)
    assert len(coeffs)==9 and all(c>0 for c in coeffs)
    print("PASS",rho,n0,"positive shifted coefficients",len(coeffs),
          "leading margin",E.d[3])
print("PASS quotient constants, monotonicity, all four unbounded density cutoffs")
