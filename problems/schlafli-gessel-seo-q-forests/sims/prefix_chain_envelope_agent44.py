#!/usr/bin/env python3
"""Exact scalar certificate for the joint chain-envelope prefix TN theorem.
Only Fraction arithmetic. No numerical minor search or extrapolation.
Bivariate polynomial/Bernstein method follows Agent 63's replay.
"""
from fractions import Fraction as F
from math import comb
from collections import defaultdict

class P(dict):
    def __init__(self,a=0):
        super().__init__(a if isinstance(a,dict) else ({(0,0):F(a)} if a else {}))
    def __add__(self,b):
        c=defaultdict(F,self)
        for ij,v in P(b).items(): c[ij]+=v
        return P({ij:v for ij,v in c.items() if v})
    __radd__=__add__
    def __neg__(self):return P({ij:-v for ij,v in self.items()})
    def __sub__(self,b):return self+-P(b)
    def __rsub__(self,b):return P(b)+-self
    def __mul__(self,b):
        c=defaultdict(F)
        for (i,j),v in self.items():
            for (k,l),w in P(b).items():c[i+k,j+l]+=v*w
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

def bernstein(p,z0,z1,y0,y1):
    X=P({(0,0):z0,(1,0):z1-z0});Y=P({(0,0):y0,(0,1):y1-y0})
    t=sum((v*X**i*Y**j for (i,j),v in p.items()),P())
    m=max(i for i,j in p);n=max(j for i,j in p)
    return [sum(v*F(comb(a,i),comb(m,i))*F(comb(b,j),comb(n,j))
                for (i,j),v in t.items() if i<=a and j<=b)
            for a in range(m+1) for b in range(n+1)]

z=P({(1,0):F(1)});y=P({(0,1):F(1)});rho=1-z

def checks_for(l,theta,f=F(9,20),g=F(3,10),ell=F(13,100)):
    # All quantities normalized by n to their indicated degree.
    b=(l*l*(1+l*l)/(1-l*l)**2-l*l)/2
    c=l**3/8*(16*l**4*(1+l**4)/(1-l**4)**3+12*l**4/(1-l**4)**2+2/(1-l**4))
    C=y+F(8,25)*(1+y)/l
    A=25*l/32+625*b/256*y+15625*c/2048*y*y
    ap=[(25*l/8)**5/F(480)*l**(4*j)/(1-l**4 if j==2 else 1) for j in range(3)]
    Q=z*(2-z+y)/2
    T0=(Q+z*y)/2
    D0=T0/2
    N2=1+3*y/2;Np=1+5*y/2
    def W(p,N):return (N**(p+2)-(N-f)**(p+2))/((p+1)*(p+2))-f*(N-f)**(p+1)/(p+1)
    def Wp(p,N):return (N-f)**p
    # Integrated envelope uses 3/(4M) <= 3/(2n) on k/n>=1/2.
    x=z; t=(x-g)/2
    H=x*x*t-F(3,2)*x*t*t+F(7,12)*t**3
    Hp=x*x-3*x*t+F(7,4)*t*t
    envelope=H-ell*t+F(3,2)*(Hp-ell)**2
    assert all(j==0 for i,j in envelope)
    J=sum(v*((1+3*y)**(i+1)-(z+3*y)**(i+1))/(i+1) for (i,j),v in envelope.items())
    I=J+ell*D0
    W2=W(2,N2)+Wp(2,N2)*(D0-f*f/2)
    M0=A*(theta*I+(1-theta)*W2)+sum(a*(W(p,Np)+Wp(p,Np)*(D0-f*f/2)) for a,p in zip(ap,[6,10,14]))
    Md=A*(theta*ell+(1-theta)*Wp(2,N2))+sum(a*Wp(p,Np) for a,p in zip(ap,[6,10,14]))
    Mu=A*(theta*(1+2*y)**2+(1-theta)*Wp(2,N2))+sum(a*Wp(p,Np) for a,p in zip(ap,[6,10,14]))
    A0=rho*(rho+y)/2+rho*(rho*rho-y*y)/6
    # Multiply all inequalities containing 1/rho by positive rho.
    return {
        'left_slope':rho*(3*C-F(1,2)+3*y/4+Md)-3*D0/4,
        'right_slope':-rho*(C-F(1,2)+3*y/4+Md)+3*D0/4,
        'u_slope':-rho*(-C-F(1,2)-3*y/4+Mu)-3*D0/4,
        'center_margin':rho*(A0-(3*C-F(1,2)+3*y/4)*D0-M0)+3*D0**2/8,
    }

if __name__=='__main__':
    cases=[
        (200,583,F(83,100),F(9,10)),
        (500,593,F(167,200),F(19,20)),
        (1000,597,F(169,200),F(19,20)),
        (2000,600,F(7,8),F(9,10)),
        (5000,601,F(43,50),F(19,20)),
        (10000,602,F(87,100),F(19,20)),
        (50000,603,F(173,200),F(19,20)),
    ]
    total=0
    for n,hi,l,theta in cases:
        z0,z1,y1=F(11,20),F(hi,1000),F(1,n)
        assert F(1,2)<=z0<z1<1 and F(9,20)<=z0
        assert 0<l<1 and 0<=theta<=1
        count=0;worst=None
        for name,p in checks_for(l,theta).items():
            v=bernstein(p,z0,z1,F(0),y1);mn=min(v)
            assert mn>0,(n,hi,name,mn)
            count+=len(v);worst=mn if worst is None else min(worst,mn)
        total+=count
        print(f'PASS n>={n}, k/n<={z1}: {count} Bernstein coefficients; min {float(worst):.8g}')
    assert total==1729
    print('PASS all seven infinite-rank rectangles, 1729 exact positive coefficients')
