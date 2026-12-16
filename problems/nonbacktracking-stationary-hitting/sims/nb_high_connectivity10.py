#!/usr/bin/env python3
"""Exact polynomial certificate for five-edge-connected D>=4 components."""
from itertools import product
from math import comb,lcm
from collections import defaultdict
from fractions import Fraction as F
ZERO=(0,0,0,0)
class Poly:
    def __init__(self,value=0):
        self.c=value if isinstance(value,dict) else ({ZERO:value} if value else {})
    def __add__(self,rhs):
        rhs=rhs if isinstance(rhs,Poly) else Poly(rhs)
        out=self.c.copy()
        for k,b in rhs.c.items():out[k]=out.get(k,0)+b
        return Poly({k:b for k,b in out.items() if b})
    __radd__=__add__
    def __neg__(self):return Poly({k:-b for k,b in self.c.items()})
    def __sub__(self,rhs):return self+(-rhs if isinstance(rhs,Poly) else -rhs)
    def __rsub__(self,rhs):return -self+rhs
    def __mul__(self,rhs):
        rhs=rhs if isinstance(rhs,Poly) else Poly(rhs)
        out=defaultdict(int)
        for k,a in self.c.items():
            for j,b in rhs.c.items():out[tuple(i+h for i,h in zip(k,j))]+=a*b
        return Poly({k:b for k,b in out.items() if b})
    __rmul__=__mul__
    def __pow__(self,n):
        out=Poly(1)
        for _ in range(n):out=out*self
        return out

def var(i):return Poly({tuple(int(i==j) for j in range(4)):1})
def bernstein(p):
    degree=tuple(max(k[i] for k in p.c) for i in range(4));out=p.c.copy();scale=1
    for i,n in enumerate(degree):
        den=lcm(*(comb(n,j) for j in range(n+1)));scale*=den;q=defaultdict(int)
        for k,a in out.items():
            for j in range(k[i],n+1):
                dst=k[:i]+(j,)+k[i+1:];q[dst]+=a*comb(j,k[i])*(den//comb(n,k[i]))
        out=q
    box=product(*(range(n+1) for n in degree));coeff=[out[k] for k in box]
    return degree,len(p.c),len(coeff),sum(x==0 for x in coeff),sum(x<0 for x in coeff),min(coeff),scale
z,w,u,v=map(var,range(4)); Z=z*(1+w)
D=(5-Z)*(5-z)*(5-z*w)
X=(5-z)*((1-u)*(4-z)*(5-z*w)+5*u*(5-Z))
Y=w*(5-z*w)*((1-v)*(4-z*w)*(5-z)+5*v*(5-Z))
T=X+Y;H=X*Y;B=25*D**2-z**2*H;L=5*D*T-2*z*H
# K(a,b)=137/135-(2/5-a-b)/10. Scale 1350*25*D^2*B^2/z^2.
common=(1316+27*Z)*(X**2+Y**2)*B**2-30*(131+8*Z)*H*(10*D-z*T)*D*B+240*(Y+w*X)*D*B**2
for case,A in enumerate([2*(5+8*Z),25+4*Z],1):
    p=common-375*A*D**2*L**2
    degree,terms,count,zeros,negative,minimum,scale=bernstein(p)
    assert negative==0
    print(f'case={case} degree={degree} power_terms={terms} bernstein={count} zeros={zeros} min_scaled={minimum} scale={scale} PASS')
rho=F(16651,73260);lam=F(19147,73260);beta=F(8,45);M=F(19,25);K=F(137,135)
gamma=(M-beta+beta/5)/5;delta=1+beta-K*F(49,48)
assert gamma==F(139,1125) and delta==F(919,6480)
assert rho>beta and lam>gamma
for q,k,A,root in [(10,1,1,False),(9,2,1,False),(9,3,0,False),(9,0,0,True)]:
    gap=rho*q+lam*(k-2)-(beta*q+gamma*k+1-M-delta*A-F(4,5)*root)
    assert gap>0
    print('corner',q,k,'A floor',A,'root',root,'gap',gap)
r=F(31,27);mom=(1+r)**2/(4*r);d0=1+beta-K*mom
assert mom==F(841,837) and d0==F(17866,112995)
reserve=lambda a:d0*a+F(1,10)*(F(1,5)-a)*a
rmin=min(reserve(F(1,8)),reserve(F(1,5)))
assert rmin==F(1497077,72316800)
gap=9*rho-lam-(9*beta+gamma+1-M-8*rmin-delta/9)
assert gap==F(18727691,9197793000)>0
print('q=9,k=1 gap',gap,'PASS')
