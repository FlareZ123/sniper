from fractions import Fraction as F
from math import isqrt,ceil
from functools import lru_cache
@lru_cache(None)
def K(p,t=None):
    v=F(0); prod=F(1); h=F(0)
    for s in range(1,p+1):
        h+=F(1,s)
        if t==1: P=F(1)
        elif t is None: P=h
        else:
            prod*=F(s*(t-1),s*(t-1)+1)
            P=t*(1-prod)
        v=max(v,(p-s+1)*P)
    return v
@lru_cache(None)
def D(j,a):
    if a<=0:return 0
    if j<2:return 10**12
    return min(s*(s-1)//2*x*x+D(j//s,max(0,a-(s-1)*x)) for s in range(2,j+1) for x in range(1,(a+s-2)//(s-1)+1))
def m(j,b):
    lo=0;hi=b+1
    while lo+1<hi:
        a=(lo+hi)//2
        if D(j,a)<=b:lo=a
        else:hi=a
    return hi
def ff(p,b):
    S=max(6,isqrt(12*b+8)+1)
    return max(2*p,(p*S+2)//3,S+sum(max(2,m(j,b)) for j in range(4,p+1)))
# Tail criterion uses rational sqrt comparisons: A=2 sqrt(p*K)-2p/sqrt(3), q>=A^2+1/2.
# q>=A^2+1/2 iff 8 p sqrt(p*K/3)>=4*p*K+4*p*p/3+1/2-q.
def tail(p,k):
    def yes(q):
        z=4*p*k+F(4*p*p,3)+F(1,2)-q
        return z<=0 or z*z<=F(64*p**3,3)*k
    lo=0;hi=ceil(4*p*k+F(4*p*p,3)+F(1,2))
    while lo+1<hi:
        mid=(lo+hi)//2
        if yes(mid):hi=mid
        else:lo=mid
    return hi
for p in range(8,21):
    k=K(p); T=tail(p,k)
    # Use constant k for analytic tail, but need t>=p and first branch; check k/p>=4/3 and q>=p^3/k at T.
    assert k>=F(4*p,3) and T*k>=p**3
    mn=10**9;last1=last2=p-1
    for q in range(T):
        mn=min(mn,ff(p,q)-q)
        if q<p:continue
        L=3*q+mn
        t0=isqrt((q*k/p).numerator//(q*k/p).denominator)
        u=q+min(p*t+(q*k//t) for t in (max(1,t0),t0+1))
        # Finite t-specific improved bound. Only use candidates <= constant-optimal t+2, not claim optimization.
        v=q+min(p*t+(q*K(p,t)//t) for t in range(1,t0+3))
        if u>=L:last1=q
        if v>=L:last2=q
    print(p,str(k),float(k),T,last1+1,last2+1,flush=True)
