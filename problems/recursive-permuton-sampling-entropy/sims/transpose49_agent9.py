#!/usr/bin/env python3
"""Exact rational certificate for the 49-ary transpose phase separation.
All interval endpoints are rational; no floating point or external packages.
Analytic proof: transpose-phase-agent9.md.
"""
from fractions import Fraction as Q
from dataclasses import dataclass
from functools import lru_cache
from math import comb

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __post_init__(self):
        assert self.lo <= self.hi
    def __add__(self, b):
        b=iv(b); return I(self.lo+b.lo,self.hi+b.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,b): return self+-iv(b)
    def __rsub__(self,b): return iv(b)+-self
    def __mul__(self,b):
        b=iv(b);p=[x*y for x in (self.lo,self.hi) for y in (b.lo,b.hi)]
        return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=iv(b); assert not b.lo<=0<=b.hi
        return self*I(1/b.hi,1/b.lo)
    def __rtruediv__(self,b):return iv(b)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        z=iv(1);a=self
        while n:
            if n&1:z=z*a
            a=a*a;n//=2
        return z

def iv(x):return x if isinstance(x,I) else I(Q(x),Q(x))

@lru_cache(None)
def log_unit(x: Q):
    assert Q(1)<=x<=2
    r=(x-1)/(x+1);k=25
    lo=2*sum((r**(2*j+1)/Q(2*j+1) for j in range(k)),Q(0))
    hi=lo+2*r**(2*k+1)/(Q(2*k+1)*(1-r*r))
    return I(lo,hi)

@lru_cache(None)
def logq(x: Q):
    assert x>0
    if x<1:return -logq(1/x)
    k=0
    while x>=2:x/=2;k+=1
    return log_unit(x)+k*log_unit(Q(2))

def log(x):
    x=iv(x);return I(logq(x.lo).lo,logq(x.hi).hi)

@lru_cache(None)
def em(t: Q):
    # exp(-t), from positive exp(t) Taylor sum and geometric tail.
    k=160; assert 0<=t<k+2
    a=s=Q(1)
    for n in range(1,k+1):a*=t/n;s+=a
    err=(a*t/(k+1))/(1-t/(k+2))
    return I(1/(s+err),1/s)

@lru_cache(None)
def logfac(n):
    if n<=1:return iv(0)
    return logfac(n-1)+logq(Q(n))

@lru_cache(None)
def L(t: Q):
    # E[log(N_t!)]/t. Tail <= (t/2) P(Pois(t)>=N-1).
    N=120;assert 0<t<N
    a=Q(1);z=iv(0);tail=None
    for n in range(1,N+1):
        a*=t/n;z+=a*logfac(n)
        if n==N-1:tail=a
    e=em(t);z=e*z/t
    ub=(t*e*tail/(2*(1-t/N))).hi
    return I(z.lo,z.hi+ub)

def B(t):return t*(1-logq(t)+L(t))

def D(t,m):return L(t)-2*L(t/m)+L(t/(m*m))

def row_info(t,m):
    d=m*m;s=t/m;lam=t/d;q=Q(m-1,2*(m+1));a=em(lam);v=1-em(s)
    echoose=sum((comb(m,k)*v**k*(1-v)**(m-k)*logq(Q(comb(m,k))) for k in range(m+1)),iv(0))
    hb=m*B(s)-B(t)-echoose
    boundaries=m*v-(1-em(t));T=t-(1-em(t))
    qfail=(m*(1-a)*a**(m-1)-a**m*(1-a**m))/(1-a**m)**2
    fn=boundaries*qfail;tp=boundaries-fn
    fp=d*(lam-(1-a)-(1-q)*a*lam*lam/2)
    # Cross entropy of the row-boundary bit vector against fixed Bernoulli predictions.
    # Substitute fp upper bound, since coefficient log((1-beta)/alpha)>0.
    alpha=Q(1,5);beta=Q(7,48)
    assert alpha+beta<1
    ce=-tp*logq(1-alpha)-fp*logq(alpha)-fn*logq(beta)-(T-tp-fp-fn)*logq(1-beta)
    return hb-ce,(hb,ce,fn,tp,fp,T)

def mallows_deficit(t,m):
    q=Q(m-1,2*(m+1));rs=[60,66,70,73,76,78,80,82,83,84,85,86,87,87]
    a=t;z=iv(0)
    for n,r0 in enumerate(rs,2):
        a*=t/n;r=Q(r0,100)
        inv=q*n*(n-1)/2
        z_n=inv*logq(r)-sum((logq(sum((r**k for k in range(j)),Q(0))/j) for j in range(1,n+1)),iv(0))
        assert z_n.lo>=0
        z+=a*z_n
    return em(t)*z/t

def show(s,x):
    x=iv(x);scale=10**9
    a=x.lo*scale;b=x.hi*scale
    l=a.numerator//a.denominator;u=-(-b.numerator//b.denominator)
    print(f'{s:20s} [{l:13d}, {u:13d}] / {scale}')
    return l,u

def main():
    m=7;d=m*m;u=Q(67,25);t=Q(733,50)
    md=mallows_deficit(u,m)
    upper=2*L(u)+1-logq(u)-md
    info,stats=row_info(t,m)
    assert info.lo>0
    base=B(t)/t+sum((D(t/d**j,m) for j in range(3)),iv(0))
    tail=6*(d+1)*em(t)
    lower=base+2*info/t-tail
    for name,x in [('L(u)',L(u)),('log(u)',logq(u)),('Mallows deficit',md),('H(boundary|N)',stats[0]),('cross entropy',stats[1]),('row information',info),('base lower',base),('tail upper',tail),('upper formula',upper),('lower formula',lower)]:show(name,x)
    assert upper.hi<Q(1353,1000)
    assert lower.lo>Q(1354,1000)
    print('PASS: A(67/25) < 1.353 < 1.354 < A(733/50).')
if __name__=='__main__':main()
