#!/usr/bin/env python3
"""Exact continuum head and rational tail checks for q in [49/25,144/49].
Reuses the earlier outward rounding and exact residual factor verifier.
"""
from fractions import Fraction as Q
import math
import importlib.util
from pathlib import Path
p=Path(__file__).with_name("check-rank-tail-agent7.py")
spec=importlib.util.spec_from_file_location("rank_tail",p)
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
m.N=80
m.head_bounds.cache_clear()
S=m.S
T=Q(5,7);R=T*T

def rank_exact(t,N):
    r=t*t;u=[Q(1)]
    A=[Q(1),Q(1)];a=[Q(0),Q(1)]
    for n in range(1,N):
        p=[r**d*u[d] for d in range(n)]
        su=sum(p);pre=Q(0);v=[]
        for e in range(n+1):
            v.append(su+r**(n-1)*pre)
            if e<n:
                su-=p[e];pre+=u[e]
        u=v;A.append(sum(u));a.append(u[0])
    return A,a,u

def symbol_lower(t,M=24):
    return math.prod((1-t**(2*j))*(1-t**(2*j-1))**2 for j in range(1,M+1))*(1-(t**(2*M+2)+2*t**(2*M+1))/(1-t*t))

def analytic_checks():
    q=1/R
    assert q*q-1>=2+Q(1,24) and q*q*(q-1)>=1
    A,a,u=rank_exact(T,12)
    assert max(A)<8 and A[-1]+u[1]/24<8
    v=Q(25,24)*R**11*(12-11*R)/(1-R)**2
    assert 0<v<1 and 8/(1-v)<9
    assert math.prod(1-R**j for j in range(1,21))*(1-R**21/(1-R))>Q(1,4)
    assert 9+36*R/(1-R)<47
    assert 47*R+36*R**2/(2*(1-R))<34
    assert 34*(1/(1-R)+R/(2*(1-R)**2))<120
    assert 120*30*R**28*(1+2*(T+T**4/(1-T**5)))<Q(1,1000)
    pts=[Q(7,12),Q(19,30),Q(2,3),Q(7,10),T]
    for l,r in zip(pts,pts[1:]):
        assert rank_exact(l,20)[1][-1]*symbol_lower(r)>Q(11,500)
    assert 9/T<13
    rr=Q(49,36)*T**13
    assert rr<1
    assert sum(d*d*T**(d*d) for d in range(1,6))+36*T**36/(1-rr)<Q(23,10)
    assert Q(13*10*2,8*65**2)*Q(23,10)<Q(1,50)

def verify_chord(l,r):
    midpoint=(l+r)/2
    lh=m.head_bounds(l);rh=m.head_bounds(r);mh=m.head_bounds(midpoint)
    for s in (0,1):
        lowL,upL=lh[s];lowR,upR=rh[s];lowM,_=mh[s]
        assert all(a+b>=2*c for x,y,z in zip(upL,upR,lowM)
                   for a,b,c in zip(x,y,z))
        delta=max(sum(a+b-2*c for a,b,c in zip(x,y,z))
                  for x,y,z in zip(upL,upR,lowM))
        wid=max(max(sum(b-a for a,b in zip(x,y)) for x,y in zip(lo,hi))
                for lo,hi in [(lowL,upL),(lowR,upR)])
        shift=S//50+delta+wid+S//1000
        if not m.cert_factor(lowL,shift) or not m.cert_factor(lowR,shift):
            return False
    return True

def main():
    analytic_checks()
    stack=[(Q(7,12),T,0)]
    accepted=bisected=depth=0
    while stack:
        l,r,d=stack.pop()
        if verify_chord(l,r):
            accepted+=1;depth=max(depth,d)
        else:
            bisected+=1
            if d>=20:raise RuntimeError(("uncertified",l,r))
            mid=(l+r)/2
            stack.extend([(mid,r,d+1),(l,mid,d+1)])
    print("PASS:",accepted,"certified intervals,",bisected,"bisections, depth",depth)

if __name__=="__main__":
    main()
