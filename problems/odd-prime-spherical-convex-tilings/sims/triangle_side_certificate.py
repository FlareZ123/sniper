#!/usr/bin/env python3
"""Exact rational side interval and bounded seam-relation certificate.
Only candidate selection uses the float acos; every interval is independently
certified by rational Taylor bounds and monotonic cosine.
"""
from fractions import Fraction as F
from math import factorial,acos,sin,cos,pi,floor
import sys

def add(a,b):return a[0]+b[0],a[1]+b[1]
def mul(a,b):
    p=[x*y for x in a for y in b];return min(p),max(p)
def scale(a,c):return mul(a,(c,c))
def div(a,b):
    assert b[0]>0
    return mul(a,(1/b[1],1/b[0]))
def ipow(a,k):
    assert a[0]>=0
    return a[0]**k,a[1]**k

def atan_bounds(x,n=24):
    s=sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)),F(0))
    r=x**(2*n+1)/F(2*n+1)
    return (s,s+r) if n%2==0 else (s-r,s)

PI=add(scale(atan_bounds(F(1,5)),16),scale(atan_bounds(F(1,239)),-4))
assert F(3)<PI[0]<PI[1]<F(22,7)

def trig(a,kind,n=20):
    # Taylor degree 2n (cos) or 2n+1 (sin), with Lagrange remainder.
    offset=0 if kind=='cos' else 1
    s=(F(0),F(0))
    for j in range(n+1):
        k=2*j+offset
        s=add(s,scale(ipow(a,k),F((-1)**j,factorial(k))))
    k=2*n+offset+1
    err=a[1]**k/F(factorial(k))
    return s[0]-err,s[1]+err

def certified_bounds(angles):
    c=[trig(scale(PI,a),'cos') for a in angles]
    s=[trig(scale(PI,a),'sin') for a in angles]
    result=[]
    for i in range(3):
        j,k=(i+1)%3,(i+2)%3
        ratio=div(add(c[i],mul(c[j],c[k])),mul(s[j],s[k]))
        aa,bb,cc=[float(angles[t])*pi for t in (i,j,k)]
        approx=acos((cos(aa)+cos(bb)*cos(cc))/(sin(bb)*sin(cc)))
        M=10**11;z=floor(approx*M)
        lo,hi=F(z-1,M),F(z+2,M)
        assert 0<lo<hi<PI[0]
        assert trig((lo,lo),'cos')[0]>ratio[1]
        assert trig((hi,hi),'cos')[1]<ratio[0]
        result.append((lo,hi))
    return result

def relations(bounds,N):
    # All endpoints have a common denominator 10**11. Enumerate only
    # triples with odd coefficient sum, the necessary seam parity.
    M=10**11
    B=[(int(M*lo),int(M*hi)) for lo,hi in bounds]
    assert all((F(lo,M),F(hi,M))==b for (lo,hi),b in zip(B,bounds))
    checked=0;bad=[];min_margin=None
    for a in range(-N,N+1):
        for b in range(-(N-abs(a)),N-abs(a)+1):
            lim=N-abs(a)-abs(b)
            for c in range(-lim,lim+1):
                co=(a,b,c)
                if sum(co)%2==0:continue
                checked+=1
                lo=sum(v*x[0 if v>=0 else 1] for v,x in zip(co,B))
                hi=sum(v*x[1 if v>=0 else 0] for v,x in zip(co,B))
                if lo<=0<=hi:bad.append((co,(lo,hi)))
                else:
                    margin=min(abs(lo),abs(hi))
                    min_margin=margin if min_margin is None else min(min_margin,margin)
    return checked,bad,F(min_margin,M) if min_margin is not None else None

if __name__=='__main__':
    from triangle_angle_census import census
    for p in map(int,sys.argv[1:] or ['13']):
        deficient,survivors=census(p);assert not deficient
        for nums,Ts,_ in survivors:
            a,b,c,d=nums
            angles=[F(x,d) for x in (a,b,c)]
            if max(Ts)==1:
                print("ONE JUNCTION",nums,flush=True);continue
            if any(sum(angles)-2*x>=1 for x in angles):
                print("INVALID POLAR TRIANGLE",nums,flush=True);continue
            bounds=certified_bounds(angles)
            n=max(Ts)+2
            checked,bad,margin=relations(bounds,n)
            print('CERT',nums,'N',n,'bounds',[(str(lo),str(hi)) for lo,hi in bounds],'checked',checked,'bad',bad,'margin',float(margin) if margin is not None else None,flush=True)
            assert not bad,(p,nums,bad)
