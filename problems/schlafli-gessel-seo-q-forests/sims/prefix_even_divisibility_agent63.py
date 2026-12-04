#!/usr/bin/env python3
"""Exact replay of the even-divisibility prefix TN density certificate.
Only standard-library Fraction arithmetic; no numerical minor extrapolation.
"""
from fractions import Fraction as F
from math import comb
from collections import defaultdict

class P(dict):
    """Bivariate rational polynomials in z=k/n,y=1/n."""
    def __init__(self,a=0):
        super().__init__(a if isinstance(a,dict) else ({(0,0):F(a)} if a else {}))
    def __add__(self,b):
        b=P(b); c=defaultdict(F,self)
        for ij,v in b.items(): c[ij]+=v
        return P({ij:v for ij,v in c.items() if v})
    __radd__=__add__
    def __neg__(self):return P({ij:-v for ij,v in self.items()})
    def __sub__(self,b):return self+-P(b)
    def __rsub__(self,b):return P(b)+-self
    def __mul__(self,b):
        b=P(b);c=defaultdict(F)
        for (i,j),v in self.items():
            for (k,l),w in b.items():c[i+k,j+l]+=v*w
        return P({ij:v for ij,v in c.items() if v})
    __rmul__=__mul__
    def __truediv__(self,b):return self*F(1,b)
    def __pow__(self,n):
        assert n>=0
        result=P(1);a=self
        while n:
            if n&1:result=result*a
            a=a*a;n//=2
        return result
    def eval(self,z,y):return sum(v*z**i*y**j for (i,j),v in self.items())

def bernstein(p,z0,z1,y0,y1):
    """Exact coefficients on a rectangle, using p(z0+(z1-z0)X,y0+(y1-y0)Y)."""
    z=P({(0,0):z0,(1,0):z1-z0});y=P({(0,0):y0,(0,1):y1-y0})
    t=sum((v*z**i*y**j for (i,j),v in p.items()),P())
    m=max(i for i,j in p);n=max(j for i,j in p)
    return [sum(v*F(comb(a,i),comb(m,i))*F(comb(b,j),comb(n,j))
                for (i,j),v in t.items() if i<=a and j<=b)
            for a in range(m+1) for b in range(n+1)]

z=P({(1,0):F(1)});y=P({(0,1):F(1)});rho=1-z
l=F(22,25);f=F(9,20);eta=F(3,8)
b=(l*l*(1+l*l)/(1-l*l)**2-l*l)/2
c=l**3/8*(16*l**4*(1+l**4)/(1-l**4)**3+12*l**4/(1-l**4)**2+2/(1-l**4))
C=y+F(8,25)*(1+y)/l
A=25*l/32+625*b/256*y+15625*c/2048*y*y
ap=[(25*l/8)**5/F(480)*l**(4*j)/(1-l**4 if j==2 else 1) for j in range(3)]
Q=z*(2-z+y)/2
Lcap=Q-z*z/4+y*y/4
T0=(Q+z*y)/2
D0=T0/2
N2=1+3*y/2;Np=1+5*y/2

def W(p,N):return (N**(p+2)-(N-f)**(p+2))/((p+1)*(p+2))-f*(N-f)**(p+1)/(p+1)
def Wp(p,N):return (N-f)**p
M=A*W(2,N2)+sum(a*W(p,Np) for a,p in zip(ap,[6,10,14]))
Mp=A*Wp(2,N2)+sum(a*Wp(p,Np) for a,p in zip(ap,[6,10,14]))
base=3*C-F(1,2)-3*z/8+3*y/4
val=base*D0+M+Mp*(D0-f*f/2)+eta*z*(Lcap-2*D0)/2
A0=rho*(rho+y)/2+rho*(rho*rho-y*y)/6
checks={
    'cap':Lcap-T0,
    'displacement':z*rho-D0,
    'eps_slope':C-eta*z,
    'P0_slope':1-eta*z,
    'left_slope':base+Mp-eta*z,
    'right_slope':-(C-F(1,2)-3*z/8+3*y/4+Mp-eta*z),
    'u_slope':-(-C-F(1,2)+3*z/4-3*y/4+Mp),
    'center_margin':A0-val,
}
# Exact 6th absolute pole moment using Newton identities, polynomial in d.
d=z
e=[P(1)]
for j in range(1,7):e.append(e[-1]*(d-j+1)/j/(2 if j==1 else 1))
pows=[None]
for j in range(1,7):
    pows.append(sum((-1)**(a-1)*e[a]*pows[j-a] for a in range(1,j))+(-1)**(j-1)*j*e[j])
assert pows[3]-3*pows[4]+3*pows[5]-pows[6]==d*d*(2*d**4+5*d*d+8)/960
# S6 <= (d+1)^6/480 for d>=1, using nonnegative coefficients after d=1+t.
D=1+z
assert all(v>=0 for v in ((D+1)**6/480-D*D*(2*D**4+5*D*D+8)/960).values())
rectangles=[(F(47,100),F(565,1000),F(1,200)),
            (F(47,100),F(58,100),F(1,500)),
            (F(47,100),F(585,1000),F(1,1000)),
            (F(47,100),F(587,1000),F(1,2000)),
            (F(47,100),F(589,1000),F(1,5000))]
for z0,z1,y1 in rectangles:
    assert z0>=f
    count=0;worst=None
    for name,p in checks.items():
        coeffs=bernstein(p,z0,z1,F(0),y1)
        mn=min(coeffs)
        assert mn>0,(z0,z1,y1,name,mn,float(mn))
        count+=len(coeffs);worst=mn if worst is None else min(worst,mn)
    print(f'PASS z in [{z0},{z1}], 0<=y<={y1}: {count} Bernstein coefficients; min {float(worst):.8g}')
# Pure algebra of chains: product identity for [1,4,24], and count <= ceil(j/2).
def poly_prod(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
for chain in [[1],[1,2],[1,4,24],[3,12,120],[2,8,16,96]]:
    # (1-z^d1) prod(1-z^di)/(1-z^(2dprev)) numerator equivalent.
    a=[1]+[0]*(chain[-1]*2-1)+[-1]
    b=[1]+[0]*(chain[0]-1)+[-1]
    for d0,d1 in zip(chain,chain[1:]):
        assert d1%(2*d0)==0
        g=[0]*(d1-2*d0+1)
        for i in range(0,len(g),2*d0):g[i]=1
        b=poly_prod(b,g)
    for d in chain:b=poly_prod(b,[1]+[0]*(d-1)+[1])
    while b and not b[-1]:b.pop()
    assert a==b
print('PASS exact pole moments and even-divisibility telescoping')
