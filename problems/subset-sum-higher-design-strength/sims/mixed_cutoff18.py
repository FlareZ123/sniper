"""Polynomial domination cutoff in M=m/p for fixed p,k (zero target)."""
from math import factorial, isqrt
from fractions import Fraction as Q
from functools import lru_cache

def H(K,l):
    n=K//l
    return n*(K+1)-l*n*(n+1)//2

def least(n):
    for p in range(2,isqrt(n)+1):
        if n%p==0:return p
    return n

def add(a,b,scale=1):
    if len(a)<len(b):a.extend([0]*(len(b)-len(a)))
    for i,x in enumerate(b):a[i]+=x*scale

def mul_lin(a,x,y):
    b=[0]*(len(a)+1)
    for i,v in enumerate(a):b[i]+=x*v;b[i+1]+=y*v
    return b

@lru_cache(None)
def falls(a,c):
    f=[1];out=[f[:]];fac=factorial(a)
    for i in range(1,a+1):
        f=mul_lin(f,-(i-1),c);fac//=i
        out.append([x*fac for x in f])
    return out

def ceilq(x):return -((-x.numerator)//x.denominator)

def poly(p,k,eps):
    a=k//p;b=k//(2*p);j=k//2
    T=falls(a,2);R=falls(a,1)
    x=[0]
    for i in range(1,a+1):
        v=k-p*i;G=H(v,1)-H(v,p)
        add(x,T[i],(-1)**i*G)
    for i in range(1,b+1):
        v=j-p*i;U=v-v//p
        add(x,R[i],eps*(-1)**i*U)
    while x[-1]==0:x.pop()
    return x

@lru_cache(None)
def error(p,k):
    a=k//p;j=k//2;fac=factorial(a)
    z=[0,fac*(H(k,p+2)+j//(p+2))]
    for l in range(p,a+1,2):
        if least(l)<p:continue
        d=p*l
        for i in range(1,k//d+1):
            v=k-d*i
            c=Q(3*fac*(2**i)*H(v,1),2*factorial(i)*l**i)
            if i*d<=j:c+=Q(3*fac*(j-d*i),2*factorial(i)*l**i)
            if len(z)<=i+1:z.extend([0]*(i+2-len(z)))
            z[i+1]+=ceilq(c)
    return z

def cutoff(p,k,eps):
    x=poly(p,k,eps);D=len(x)-1;A=abs(x[-1]);lower=list(map(abs,x[:-1]));z=error(p,k)
    while z and not z[-1]:z=z[:-1]
    assert len(z)<=D,(p,k,eps,D,len(z)-1)
    add(lower,z)
    # sign of A*M^D - sum lower_l M^l; monotone after division by M^D
    def passes(m):
        v=A
        for c in reversed(lower):v=v*m-c
        return v>0
    hi=1
    while not passes(hi):hi*=2
    lo=hi//2
    while hi-lo>1:
        m=(hi+lo)//2
        if passes(m):hi=m
        else:lo=m
    return hi
