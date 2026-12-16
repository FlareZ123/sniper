#!/usr/bin/env python3
"""Exact finite arithmetic for Agent128's n>=36 star theorem."""
from fractions import Fraction as F

N=35
def residual(p,mu,x):
    a=p-1
    assert x>=0
    return a*mu-(mu*mu+x*x)/2-(a*a+p*(mu-a)+mu/2)/N

def points(lo,hi,lines):
    out={lo,hi}
    for i,(u,v) in enumerate(lines):
        for w,z in lines[:i]:
            if v!=z:
                r=(w-u)/(v-z)
                if lo<=r<=hi: out.add(r)
    return sorted(out)

assert 241**2-4*3*5488 == -7775
assert all(14*p-13>p*(p+2) for p in range(2,11))
assert all(13*(p-7)>p+3 for p in range(8,12))
lo=F(4)-F(1,N); hi=F(5)
early4=min(residual(4,mu,F(14,N)) for mu in (lo,hi))
a=(F(9,2),F(-1,2))
b=(F(9,2*N),F(1,2))
c=(F(6)+F(19,6*N),F(-5,6))
d=(F(12),F(-2))
ans=[]
for low,high,has_high in ((lo,F(4),False),(F(4),hi,True)):
    lines=[a,b,d]+([c] if has_high else [])
    for mu in points(low,high,lines):
        x=min(max(a[0]+a[1]*mu,b[0]+b[1]*mu),d[0]+d[1]*mu)
        if has_high: x=min(x,c[0]+c[1]*mu)
        ans.append(residual(4,mu,x))
assert early4==F(326,175)
assert min(ans)==F(1018,11025)
print(4,early4,min(ans))
expected=[
    (F(6093,1225),F(11,1960),F(18373,11025)),
    (F(10933,1225),F(2467,1225),F(39637,11025)),
    (F(16742,1225),F(43711,9800),F(64342,11025))
]
for p,want in zip(range(5,8),expected):
    a=p-1; lo=F(a); hi=F(a+2)
    early=min(residual(p,mu,F(p*p-p+2,N)) for mu in (lo,hi))
    middle=min(residual(p,mu,mu/2+F(a*a-p+4,2*N)) for mu in (lo,hi))
    lines=[(F(3*a,2),F(-1,2)),(F(a*a-p,3*N),F(2,3)),
           (F(9*a,12)+F(2*a*a-2*p+9,6*N),F(-1,12))]
    high=min(residual(p,mu,min(u+v*mu for u,v in lines))
             for mu in points(lo,hi,lines))
    assert (early,middle,high)==want and min(want)>0
    assert (p-2)*N>a*a+1 and (p-4)*N>p*p-5*p+13
    print(p,early,middle,high)
print("PASS: star-specific count bounds and all exact endpoint certificates")
