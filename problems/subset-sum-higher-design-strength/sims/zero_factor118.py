#!/usr/bin/env python3
"""Exact polynomial certificate for Agent118's universal near-endpoint zero-factor exclusion.
Only Python standard library; no numerical sampling or external CAS.
All expansions use exact sparse integer polynomial operations.
"""
class P(dict):
    def __init__(self,a=0):
        if isinstance(a,int):super().__init__({(0,0,0):a} if a else {})
        else:super().__init__((k,v) for k,v in a.items() if v)
    def __add__(a,b):
        b=P(b);c=dict(a)
        for k,v in b.items():c[k]=c.get(k,0)+v
        return P(c)
    __radd__=__add__
    def __neg__(a):return P({k:-v for k,v in a.items()})
    def __sub__(a,b):return a+-P(b)
    def __rsub__(a,b):return P(b)+-a
    def __mul__(a,b):
        b=P(b);c={}
        for k,v in a.items():
            for l,w in b.items():
                m=(k[0]+l[0],k[1]+l[1],k[2]+l[2]);c[m]=c.get(m,0)+v*w
        return P(c)
    __rmul__=__mul__
    def __pow__(a,n):
        assert n>=0;c=P(1)
        while n:
            if n&1:c=c*a
            n//=2
            if n:a=a*a
        return c
    def subst(a,x,y,z):
        xs=[P(x)**i for i in range(1+max((k[0] for k in a),default=0))]
        ys=[P(y)**i for i in range(1+max((k[1] for k in a),default=0))]
        zs=[P(z)**i for i in range(1+max((k[2] for k in a),default=0))]
        return sum((c*xs[i]*ys[j]*zs[k] for (i,j,k),c in a.items()),P())
    def divide(a,b):
        b=P(b);h=max(b);d=b[h];a=P(a);q=P()
        while a:
            k=max(a);v=a[k];m=tuple(k[i]-h[i] for i in range(3))
            assert min(m)>=0 and v%d==0
            t=P({m:v//d});q=q+t;a=a-t*b
        return q

# Sparse polynomial implementation above adapted from resonance_unbounded17.py.
from fractions import Fraction as F
q=P({(1,0,0):1}); r=P({(0,1,0):1}); e=P({(0,0,1):1})
def inverse(q,r,e,j,B,A,C,T):
    L=B*B*(C*j-T); N=C*A*A*j*j-B*B*T
    H=A*A*T-B*B*C; S=A*q+B*e; Z=2*A*A*j*(C*j-T)-N
    W=N-2*L; V=4*B*L*L-A*N*(N+2*L)
    return q*H*V+S*((H+2*C*B*B)*W*W-4*H*(N-L)*L)-2*C*A*(3*q-r)*B*B*W*Z
def part(poly,i):
    return P({(0,j,k):v for (a,j,k),v in poly.items() if a==i})
X=F(1,50); Y=F(1,4)
for a in (4,8):
    j=a//2
    U=(2*q-r)*(4*q-r); B=2*r*(a*q-r)*e
    A=4*q*U-e*e*(8*q+(a-6)*r); C=4*q*q-e*e; T=r*(a*q-r)
    I=inverse(q,r,e,j,B,A,C,T)
    if a==4:
        fac=512*e**2*q**2*r**4*(e+2*q)*(4*q-r)**7*((2*q-r)**2-e**2)
    else:
        fac=512*e**2*r**3*(e+2*q)*(8*q-r)**2*((4*q-r)**2-4*e**2)**3*(q*(2*q-r)**2-e**2*(q+r))
    R=I.divide(fac)
    assert fac*R==I
    degree=10 if a==4 else 11
    assert all(i+j+k==degree for i,j,k in R)
    if a==4:
        assert R[(10,0,0)]==24576
        lower=F(24576)+sum(F(v)*X**j*Y**k for (i,j,k),v in R.items() if v<0)
        assert lower>18721
        print("a=4, j=2: homogeneous lower bound",lower)
    else:
        assert R.get((9,0,2))==-32768
        assert all(j or k>=2 for (i,j,k),v in R.items() if v>0)
        cx=sum(F(v)*X**(j-1)*Y**k for (i,j,k),v in R.items() if v>0 and j>=1)
        cy=sum(F(v)*Y**(k-2) for (i,j,k),v in R.items() if v>0 and j==0)
        assert cx<115594 and cy==5121
        assert 115594-5*(32768-5121)<0
        assert part(R,0)==e**5*r**4*(4*e**2-r**2)
        assert part(R,1)==e**3*r**3*(64*e**4-8*e**3*r-12*e**2*r**2+2*e*r**3+r**4)
        assert (64*e**4-8*e**3*r-12*e**2*r**2+2*e*r**3+r**4)-2*r**4==(4*e**2-r**2)*(16*e**2-2*e*r+r**2)
        print("a=8, j=4: upper coefficients",cx,cy,"and exact mod Q^2 identity")
    print("factorization, a=",a,"j=",j,"inverse terms",len(I),"reduced terms",len(R))
# Scalar constants in the tighter inverse ratio.
assert 3*(1+F(1,199990))-2*(1-F(2,10**7))*F(33,35)<F(1115,1000)
assert 2+F(4,111)+F(18,70)+F(32,199990*10**7)+F(4,100000*10**7)<F(23,10)
assert F(19,10)/F(1115,1000)>F(17,10)
assert F(23,10)/F(98,100)<F(47,20)
for a,j in [(4,2),(8,4)]:
    lo=F(95,100)*F(a*50-1,50)*F(17,10)/4
    hi=F(a)*F(47,20)/F(63,16)
    assert j-1<lo<hi<j+1
    assert F(63,16)/(a*F(5,100))>F(47,20)
print("PASS: universal zero-factor exclusion certificate")
