from fractions import Fraction as F
from math import comb
from functools import lru_cache

def split(b):
    n=len(b)-1
    left=[b[0]<<n]; right=[b[-1]<<n]
    while len(b)>1:
        b=[a+c for a,c in zip(b,b[1:])]
        left.append(b[0]<<(len(b)-1)); right.append(b[-1]<<(len(b)-1))
    return left,right[::-1]

def coeff(k,tau):
    p,q=tau.numerator,tau.denominator
    return [(2*k-1)*(-p)**(i+1)*q**(k-i-1)*comb(k,i+1) if i<k else 0 for i in range(2*k-1)],q**k

@lru_cache(None)
def Fval(k,x):
    a=F(1); f=F(1)
    if x==1:
        for j in range(1,k+1): a*=F(3*j-2,3*j)
        return a
    for j in range(k):
        if j: a*=F(3*j-2,3*j)
        f=(f-x*a)/(1-x**3)
    return f

def cert(k,tau,h,d=14):
    b,den=coeff(k,tau); n=len(b)-1; N=2**d; M=10**14
    den*=2**(d*n)*N*(n+1)*M
    lo=hi=den; fs=[]
    for i in range(N+1):
        v=Fval(k,h*F(i,N)); fs.append(v.numerator*M//v.denominator)
    def run(b,level,i):
        nonlocal lo,hi
        if level==d:
            pos=sum(max(0,x) for x in b); neg=sum(min(0,x) for x in b)
            lo+=pos*fs[i+1]+neg*(fs[i]+1)
            hi+=pos*(fs[i]+1)+neg*fs[i+1]
        else:
            l,r=split(b); run(l,level+1,i*2); run(r,level+1,i*2+1)
    run(b,0,0)
    return F(lo,den),F(hi,den)

for k,tau,h,lower,upper in [
    (20,F(2,5),F(9),F(-6,1000),F(-3,1000)),
    (20,F(77,200),F(8),F(-5,1000),F(-2,1000)),
    (20,F(109,250),F(10),F(-8,1000),F(-4,1000)),
    (24,F(3,10),F(7),F(-3,1000),F(-4,10000))
]:
    a,b=cert(k,tau,h)
    assert lower<a<=b<upper<0
    print(k,tau,h,'PASS',lower,upper)
