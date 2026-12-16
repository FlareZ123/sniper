#!/usr/bin/env python3
"""Exact finite checks for the rigid orbital-density construction (Agent48).
Low: full orbital sign brackets. High: transfer-ratio crossings, not full
orbital sign brackets. The analytic manuscript supplies the high sign proof.
All parameters are explicit; only standard-library rational/integer arithmetic.
"""
from fractions import Fraction as Q
from functools import lru_cache

@lru_cache(None)
def stirling(m):
    a=[1]
    for i in range(1,m+1):
        a=[0]+[(j*a[j] if j<len(a) else 0)+a[j-1] for j in range(1,i+1)]
    return a

def F(m,n,x,chain=False):
    a=1; v=0
    for j in range(1,m+1):
        a*=x-j+1
        q=x-j
        v+=stirling(m)[j]*a*(q*(1+q*(x-2))**(n-1) if chain else q**n)
    return v

def AB(m,n,x,chain=False):
    a=F(m-1,n,x,chain)/x
    b=(F(m,n,x,chain)/x-a)/(x-1)
    return a,b

def edge_factor(x,L):
    return ((x-1)**L+1)/x

def low(m,n,k,x):
    a,b=AB(m,n,x,True)
    g=Q(1)
    for i in range(m): g*=edge_factor(x,5+2*i)
    g*=edge_factor(x,3)**k
    A=(x-1)*b*g; B=(a+(x-2)*b)*g
    return A*A+(x-1)*B*B+A+(x-1)*B

# Ascending polynomial coefficients modulo prime 65521.
P=65521
assert all(P%d for d in range(2,256))
def trim(a):
    while a and a[-1]==0:a.pop()
    return a

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]=x
    for i,x in enumerate(b):c[i]=(c[i]+x)%P
    return trim(c)

def mul(a,b):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%P
    return trim(c)

def power(a,n):
    b=[1]
    while n:
        if n&1:b=mul(b,a)
        n//=2
        if n:a=mul(a,a)
    return b

def rem(a,b):
    a=a[:]; ib=pow(b[-1],-1,P)
    while len(a)>=len(b):
        c=a[-1]*ib%P;d=len(a)-len(b)
        for i,v in enumerate(b):a[i+d]=(a[i+d]-c*v)%P
        trim(a)
    return a

def gcd(a,b):
    while b:a,b=b,rem(a,b)
    z=pow(a[-1],-1,P)
    return [(v*z)%P for v in a]

def fpoly(m,n,chain):
    a=[1]; s=[]
    for j in range(1,m+1):
        a=mul(a,[(1-j)%P,1]); q=[(-j)%P,1]
        if chain:
            r=add([1],mul(q,[P-2,1]))
            b=mul(mul(a,q),power(r,n-1))
        else:b=mul(a,power(q,n))
        s=add(s,[(stirling(m)[j]*v)%P for v in b])
    assert s[-1]==1
    assert len(s)-1==(m+2*n-1 if chain else m+n)
    return s

def check_gcd(m,n,chain):
    # The monic integral common factor has the same degree modulo P.
    assert gcd(fpoly(m,n,chain),fpoly(m-1,n,chain))==[0,P-1,1]

def sign(x):return (x>0)-(x<0)

for m,n,k,t,want in [(20,50,975,Q(6,5),(1,-1)),
                     (6,30,122,Q(3,2),(1,-1)),
                     (10,30,184,Q(9,5),(-1,1))]:
    assert m%2==0 and n>=3 and 0<=k<=m*(n-1)
    e=Q(1,100); l,h=t-e,t+e
    assert (sign(low(m,n,k,l)),sign(low(m,n,k,h)))==want
    check_gcd(m,n,True)
    print("LOW",m,n,k,"bracket",l,h,"signs",*want,"gcd certificate PASS")

def C_sd(m,n,ell,x):
    a,b=AB(m,n,x)
    a*=(x-1)**ell; b*=(x-2)**ell
    return a+(x-1)*b,a-b

def T_sd(N,x):
    a,b=(x-1)**N,(x-2)**N
    return a+(x-1)*b,a-b

for m,n,ell,N,p,bcount,t,want in [
        (7,9,2,2,11,24,Q(5,2),(-1,1)),
        (9,10,4,2,41,15,Q(7,2),(-1,1)),
        (11,9,3,2,81,19,Q(9,2),(1,-1))]:
    assert p%2==1 and N%2==0 and (bcount-m-n-ell)%2==0
    e=Q(1,100)
    S,d=C_sd(m,n,ell,t)
    assert S<0 and d>0 and 0<-S/d<1
    signs=[]
    for x in (t-e,t+e):
        S,d=C_sd(m,n,ell,x); ST,dT=T_sd(N,x)
        assert S<0 and d>0 and ST>dT>0
        # The positive marker factors cancel from these ratios.
        signs.append(sign((-S/d)**p*(ST/dT)**bcount-(x-1)))
    assert tuple(signs)==want
    check_gcd(m,n,False)
    print("HIGH RATIO",m,n,ell,N,p,bcount,"bracket",t-e,t+e,
          "signs",*want,"gcd certificate PASS")
