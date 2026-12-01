#!/usr/bin/env python3
"""Independent exact dyadic/periodized-Gaussian broadcast certificates.
Python standard library only. Proof of the bounds accompanies this script.
"""
from fractions import Fraction as F
from math import factorial, prod
from time import perf_counter
import sys

BITS=768; Q=1<<BITS; PBITS=448; PGRID=1<<PBITS
H=F(1,16); T=128; JMAX=int(T/H)
# Each type list represents a vertex with independent copies of listed earlier types.
def spherical(seq):return [()] + [(i,)*b for i,b in enumerate(seq)]
def arms(lengths):return [()] + [(i,) for i in range(max(lengths)-1)] + [tuple(k-1 for k in lengths)]

CASES={
 'six':(spherical([1,2,1]),2,3,F('0.7908572414238'),F('0.7908572414239'),F(1,4),F(0),F(17,20),160,F(728,10000),9),
 'sphere231':(spherical([1,2,1,2,2,2,2,1,1,2,1,1,1,1]),2,3,F('0.7812508106754'),F('0.7812508106757'),F(1,10),F(-1,20),F(1,5),220,F(8017,100000),9),
 'sphere225':(spherical([1,2,1,2,2,2,2,2,1,1]),2,3,F('0.7857228352956'),F('0.7857228352960'),F(1,8),F(-1,20),F(3,5),200,F(781,10000),9),
 'ternary':(arms([2,6,6]),3,5,F('0.6718405144839'),F('0.6718405144843'),F(1,8),F(-1),F(3,5),160,F(0),8),
 'ternary13':(arms([2,2,2,6]),3,5,F('0.6767703561062'),F('0.6767703561066'),F(1,8),F(-1),F(4,5),160,F(0),8),
}

def lam(p,b):return p/(1-p)**(b+1)
def exact_sign(types,b,i,den):
    Lnum=i*den**b; Lden=(den-i)**(b+1)
    arr=[]
    for ch in types:
        arr.append((Lnum*prod(arr[c][1] for c in ch),Lden*prod(arr[c][0]+arr[c][1] for c in ch)))
    a,z=arr[-1];return a*(den-i)-z*i

def seed_data(types,L):
    arr=[]
    for ch in types:
        n=1+sum(arr[c][0] for c in ch)
        a0=sum(arr[c][1] for c in ch);a1=1+sum(arr[c][2] for c in ch)
        r=L/prod(1+arr[c][3] for c in ch)
        m0=sum(arr[c][4] for c in ch);m1=1+sum(arr[c][5] for c in ch)
        mu=m0+r/(1+r)*(m1-m0)
        arr.append((n,max(a0,a1),a0,r,mu,m0,m1))
    return arr[-1]

def bounds(types,b,pl,pu,k,c):
    ll,lu=lam(pl,b),lam(pu,b)
    n,a,a0,_,_,m0l,m1l=seed_data(types,ll)
    _,_,_,_,_,m0u,m1u=seed_data(types,lu)
    dl,du=m1l-m0u,m1u-m0l
    assert du<1/(1+b*pu) or dl>1/(1+b*pl)
    mm=(1-pl)*m0u+pu*m1u+pu/(1+pu)/(b-1)-(pl if dl>=0 else pu)**2/(1+(pl if dl>=0 else pu))*dl
    al=F(a)+F(1 if a>a0 else b,b*b-1)
    assert 1-mm/al>c
    # Padding with k length-two arms. Its exact mean: conditional means below.
    Rhi=lu*((1+ll)/(1+2*ll))**k
    qhi=Rhi/(1+Rhi)
    mu0=2*k*lu/(1+2*lu);mu1=1+k*lu/(1+lu)
    assert mu1>=mu0
    mmP=mu0+qhi*(mu1-mu0)
    cP=1-mmP/(k+1)
    print('seed n,alpha,alpha0,alpha limit:',n,a,a0,al,flush=True)
    print('lambda, d0 bracket, deficiency lower, pad lower:',float(ll),float(dl),float(du),float(1-mm/al),float(cP),flush=True)
    return cP

def mul(z,w):
    a,b=z;c,d=w;return ((a*c-b*d)//Q,(a*d+b*c)//Q)
def power(z,n):
    out=z
    for _ in range(n-1):out=mul(out,z)
    return out
def mix(z,w,t):return (((Q-t)*z[0]+t*w[0])//Q,((Q-t)*z[1]+t*w[1])//Q)

def cis(theta):
    # theta is a real argument in units of 1/Q; reduction and Taylor.
    a=theta//1024
    re,im=Q,0;sr,si=Q,0
    for k in range(1,181):
        re,im=(-im*a//(Q*k),re*a//(Q*k));sr+=re;si+=im
    z=(sr,si)
    for _ in range(10):z=mul(z,z)
    return z

def expneg(theta):
    a=(-theta)//1024;term=Q;s=Q
    for k in range(1,181):term=term*a//(Q*k);s+=term
    for _ in range(10):s=s*s//Q
    return s

def floorq(x):return (x*Q).__floor__()

def run(name):
    types,b,m,pl,pu,sigma,y,x,D,c,k=CASES[name]
    assert 0<pl<pu<1 and 2<=b<=3 and 3<=m<=5 and sigma>=F(1,10) and abs(y)+x<=2
    print('CASE',name,'branch',b,'top',m,'depth',D,'sigma',sigma,'center',y,'spacing',x,flush=True)
    assert exact_sign(types,b,pl.numerator,pl.denominator)*exact_sign(types,b,pu.numerator,pu.denominator)<0
    cp=bounds(types,b,pl,pu,k,c)
    if name=='ternary': assert cp*(k+1)/(k+1+F(1,10000))>F(985,10000)
    if name=='ternary13': assert cp>F(968,10000)
    if name=='six': assert cp>F(908,10000)
    # Dyadic bracket strictly inside the original decimal interval.
    lo=(pl*PGRID).__ceil__();hi=(pu*PGRID).__floor__();sign=exact_sign(types,b,lo,PGRID)>0
    assert exact_sign(types,b,lo,PGRID)*exact_sign(types,b,hi,PGRID)<0
    while hi-lo>1:
        mid=(lo+hi)//2;v=exact_sign(types,b,mid,PGRID)
        if v==0:lo=hi=mid;break
        if (v>0)==sign:lo=mid
        else:hi=mid
    p=F(lo,PGRID);P=floorq(p);assert hi-lo<=1
    pL,pU=F(lo,PGRID),F(hi,PGRID)
    q=p/(1+p);qtop=lam(p,b)/(lam(p,b)+(1/(1-p))**m)
    QT=floorq(qtop);fac=(-b*p)**(-D);B0=floorq(-q*fac);B1=floorq((1-q)*fac)
    # Tail bound from martingale increments (uniform over root states).
    aL=b*pL;rho=F(b)/aL**2
    C=m*b*pU*(1-pL)/(aL*aL-b)
    assert pl<=pL<=pU<=pu
    assert rho<1 and C<4
    # Use common integral error 2e-6 (sign gap certified below).
    E=F(2,10**6)
    assert C*rho**D/sigma**4 < F(1,10**6)**2
    # Hoeffding proxy v <=16. Alias period 32 pi >96; |E W_d-y| <=m+2.
    v=F(m*m,4)+F(m*b,4)/(aL*aL-b)
    assert v<16 and T*(abs(y)+x)<=1024 and sigma*sigma*T*T/2<=1024
    # For |k|>=1, shift >=80|k|, hence alias bound 2exp(-50k^2)+exp(-50k^2).
    # Both signed k, sqrt(pi/2)/sigma < 15, sum < 6/(2^50-1).
    alias=F(90,2**50-1);assert alias<F(1,10**10)
    # Discrete positive-frequency tail <= integral from T to infinity, <= exp(-sigma^2 T^2/2)/(sigma^2 T).
    ex=(sigma*sigma*T*T/2).__floor__();tail=F(1,2**ex)/(sigma*sigma*T)
    assert tail<F(1,10**10)
    # Parameter coupling: <=2m b^(D+1) coins; qtop derivative <= 2^12 on these intervals.
    # The normalized count on matching coins has derivative <=m b^D(1+2bD) since bp>1.
    assert pL>F(1,2) and pU<F(4,5)
    param=F((4*m*b**(D+1)+2**14+T*m*b**D*(1+2*b*D))*T,PGRID)
    assert param<F(1,2**100)
    # Fixed-point arithmetic: leaf/phase/weight initialization < 2^29/Q;
    # b=2 step factor4, b=3 step factor8. Final combination factor <=2^10.
    assert factorial(181)>3*Q
    step=4 if b==2 else 8
    rounding=F(2**40*step**D*T,Q);assert rounding<F(1,2**100)
    assert F(1,10**6)+alias+tail+param+rounding<E
    # Midpoint of y and equally spaced endpoints. Infinite trapezoid by periodization.
    centers=(y-x,y,y+x)
    S=[Q//2]*3  # t=0 half weight
    start=perf_counter()
    for j in range(1,JMAX+1):
        t=H*j;tn,td=t.numerator,t.denominator
        f0=cis(B0*tn//td);f1=cis(B1*tn//td)
        for _ in range(D):
            g=mix(f0,f1,P);f0,f1=power(g,b),power(f0,b)
        g=mix(f0,f1,P);phi=mix(power(g,m),power(f0,m),QT)
        w=expneg(floorq(sigma*sigma*t*t/2))
        for i,z in enumerate(centers):
            ph=cis(floorq(-t*z));S[i]+=w*mul(phi,ph)[0]//Q
    J=[F(z,Q)*H for z in S]
    L,M,R=J[0]-E,J[1]+E,J[2]-E
    assert L>0 and R>0 and M>0 and L*R>M*M
    print('I samples:',[float(z) for z in J], 'margin',float(L*R-M*M),'seconds',perf_counter()-start,flush=True)
    print('integer sums',S,flush=True)
    print('PASS',name,flush=True)

if __name__=='__main__':
    for name in sys.argv[1:] or CASES:run(name)
