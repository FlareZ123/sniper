#!/usr/bin/env python3
"""Rational interval certificates for the two explicit path-shuffle constants.

Uses only integer/Fraction arithmetic for inequalities. The decimal printouts
are illustrative, not premises. Log via arctanh series with geometric tail.
"""
from fractions import Fraction as Q
from dataclasses import dataclass
from functools import lru_cache

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __add__(a,b):
        b=iv(b);return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);v=[a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi];return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b);assert not b.lo<=0<=b.hi
        return a*I(1/b.hi,1/b.lo)

def iv(x):return x if isinstance(x,I) else I(Q(x),Q(x))


def log_unit(x,n=45):
    assert Q(1)<=x<=Q(2)
    z=(x-1)/(x+1);z2=z*z
    s=2*sum((z**(2*j+1)/Q(2*j+1) for j in range(n)),Q(0))
    err=2*z**(2*n+1)/((2*n+1)*(1-z2))
    return I(s,s+err)


@lru_cache(None)
def logq(x):
    x=Q(x);assert x>0
    e=0
    while x<1:x*=2;e-=1
    while x>=2:x/=2;e+=1
    return log_unit(x)+e*log_unit(Q(2))


def logi(x):
    x=iv(x);assert x.lo>0
    return I(logq(x.lo).lo,logq(x.hi).hi)


def primitive(x):return x*logq(x)-x if x else iv(0)


def entropy(p):return -sum((x*logq(x) for x in p),iv(0))


def log_const(fs,p,free):
    q=len(fs[0]);m=len(fs);delta=Q(1,m)
    assert all(sum(f)==1 and min(f)>0 and len(f)==q for f in fs)
    assert sum(p)==1 and min(p)>0
    theta=[sum(f[j] for f in fs)*delta for j in range(q)]
    u=[sum(theta[j] for j in range(q) if i-2<=j<=i) for i in range(q+2)]
    u=u[int(free[0]):len(u)-int(free[1])]
    assert len(u)==len(p)
    d=sum(u)-1
    h=entropy(p)
    rank=iv(0);y=[Q(0)]*q
    for i,f in enumerate(fs):
        a=i*delta;b=(i+1)*delta
        rank+=delta*entropy(f)
        for t in range(q):
            v0=sum(y[j] for j in range(q) if abs(j-t)<=1)
            v1=sum(f[j] for j in range(q) if abs(j-t)<=1)
            rank+=f[t]*((primitive(v0+delta*v1)-primitive(v0))/v1-(primitive(b)-primitive(a)))
        y=[yy+delta*ff for yy,ff in zip(y,f)]
    lc=(d+1)*logq(Q(3))+sum((v*logq(x/v) for x,v in zip(p,u)),iv(0))+rank
    return d,lc,h


def main():
    a=[Q(j,1000) for j in (17,33,41,48,53,58)]
    f2=[(x,Q(1,2)-x,Q(1,2)-x,x) for x in a]
    p2=[Q(j,10000) for j in (44,1133,3823,3823,1133,44)]
    d2,lc2,h2=log_const(f2,p2,(False,False));assert d2==2
    lg2=lc2-2*logi(h2)
    assert lg2.lo>logq(Q(651,500)).hi
    assert lg2.hi<logq(Q(1303,1000)).lo
    a=[Q(j,1000) for j in (165,200,220,240)]
    fm=[(x,1-2*x,x) for x in a]
    pm=[Q(j,1000) for j in (262,476,262)]
    dm,lcm,hm=log_const(fm,pm,(True,True));assert dm==Q(127,80)
    lgm=lcm/dm-logi(hm)
    # derivative of the mixed-template transfer at B=27/4
    lder=logq(dm)+lgm+(1-1/dm)*logq(Q(27,4))
    assert lder.lo>logq(Q(131,20)).hi
    assert lder.lo> (logq(Q(4)*Q(27,4))+lg2).hi/2
    # 9/(2 log 2) < 6.5 follows from a rational lower bound on log 2.
    assert Q(9,2)/logq(Q(2)).lo < Q(13,2)
    print('PASS exact rational bounds: gamma_2^2 > 651/500; mixed slope at B > 131/20 > K')
    from math import exp
    print('gamma_2^2 approximately',exp(float((lg2.lo+lg2.hi)/2)))
    print('mixed gamma approximately',exp(float((lgm.lo+lgm.hi)/2)))
    print('mixed initial slope approximately',exp(float((lder.lo+lder.hi)/2)))
    gm=exp(float((lgm.lo+lgm.hi)/2));g2=exp(float((lg2.lo+lg2.hi)/4));d=float(dm)
    xstar=(d*gm/(2*g2))**(1/(1/d-0.5))
    print('mixed-to-square-root switching value and activity:',xstar,(xstar**(1/d)-(27/4)**(1/d))/gm)

if __name__=='__main__':main()
