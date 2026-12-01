"""Exact certificate for cycle minima for 0<p<2. Python 3 standard library."""
from fractions import Fraction as F
from math import comb, factorial, gcd

def atan_bounds(q,n):
    s=sum((F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)),F(0))
    t=s+F((-1)**n,(2*n+1)*q**(2*n+1))
    return min(s,t),max(s,t)
a,b=atan_bounds(5,40); c,e=atan_bounds(239,20)
pi_lo,pi_hi=16*a-4*e,16*b-4*c
P=10**15
PL=F(3141592653589793,P); PH=PL+F(1,P)
assert PL<pi_lo<pi_hi<PH
K=40
arc=sum((F(comb(2*k,k),4**k*(2*k+1))*F(1,4)**(2*k+1) for k in range(K)),F(0))
arcu=arc+F(1,4)**(2*K+1)/F(15,16)
rlo=F(1,4)+arc/(2*pi_hi); rhi=F(1,4)+arcu/(2*pi_lo)
N=10**16; p=21064340443043752; q=72581768084223025
assert gcd(p,q)==1 and q>2*N
assert F(p,q)-F(1,2*q*N)<rlo<rhi<F(p,q)+F(1,2*q*N)
# 4*2^n/q^2 > 9*5^(n/3) for n>=1000.
assert 4**3*8**1000>(9*q*q)**3*5**1000
# C(2,2)*h1*h2 < 10^12 using log(8)<3 and h1=h2=2.
assert 18*factorial(3)*2**3*64**4*3*4<10**12
# log(2N)<49, log36<4; derivative of x/8-2e12 log(2x) positive for x>=N.
assert N//8>2*10**12*49+4 and N>16*10**12
s,t=2,-1
exceptions=[]; det={}
for n in range(2,1000):
    s,t=t,-t-4*s
    if n>=3: det[n]=2**(n+1)-t
    if n>=6:
        a,j=divmod(n,3)
        if det[n]<5**a*3**j:exceptions.append(n)
assert exceptions==[7,14,17,31],exceptions
assert [det[n] for n in exceptions]==[5,2535,22445,937445]
assert det[5]*det[7]==det[3]**4
assert det[4]**2*det[7]<det[3]**5
assert det[4]*det[7]**2<det[3]**6
print('determinant exceptions:',[(n,det[n]) for n in exceptions])

ERR=F(1,P)+F(4**34,factorial(34))
Q=10**12

def log_unit(y):
    assert 1<=y<=2
    z=(y-1)/(y+1)
    terms=24
    l=2*sum((z**(2*k+1)/(2*k+1) for k in range(terms)),F(0))
    return l,l+2*z**(2*terms+1)/((2*terms+1)*(1-z*z))

l2,u2=log_unit(F(2))

def log_bounds(x):
    assert x>0
    k=0
    while x<1:x*=2;k-=1
    while x>2:x/=2;k+=1
    l,u=log_unit(x)
    if k>=0:l+=k*l2;u+=k*u2
    else:l+=k*u2;u+=k*l2
    return F((l*Q).__floor__(),Q), F((u*Q).__ceil__(),Q)

def spectrum_log(n):
    result=[]
    for j in range(n//2+1):
        x=2*j*PL/n
        x2=x*x; term=F(1); s=term
        for k in range(1,17):
            term=-term*x2/((2*k-1)*2*k);s+=term
        lo,hi=1+4*(s-ERR),1+4*(s+ERR)
        a=max(lo,-hi,F(0));b=max(abs(lo),abs(hi))
        assert a>0
        l=log_bounds(a)[0];u=log_bounds(b)[1]
        assert -6<l<=u<6,(n,j,l,u)
        result.extend([(l,u)]*(1 if j==0 or 2*j==n else 2))
    assert len(result)==n
    return result

def power_interval(l,u,k):
    a,b=l**k,u**k
    return (min(a,b,0) if k%2==0 and l<=0<=u else min(a,b)),max(a,b)

logs={n:spectrum_log(n) for n in [3,7,14,17,31]}
M=20
for n,ref in [(14,[7,7]),(17,[7,7,3]),(31,[7,7,7,7,3])]:
    ls=logs[n]; rs=sum((logs[k] for k in ref),[])
    assert len(ls)==len(rs)==n
    cs=[]
    for j in range(M+1):
        low=sum((power_interval(l,u,j+1)[0] for l,u in ls),F(0))-sum((power_interval(l,u,j+1)[1] for l,u in rs),F(0))
        cs.append(low/(2**j*factorial(j)))
    bs=[sum((cs[j]*F(comb(k,j),comb(M,j)) for j in range(k+1)),F(0)) for k in range(M+1)]
    remainder=F(2*n*6*27*3**(M+1),factorial(M+1))
    assert min(bs)>remainder
    print('derivative >',float(min(bs)-remainder),'for',n,'versus',ref)
