#!/usr/bin/env python3
"""Exact interval exclusion of a shared complementary far base.
Endpoints are integers / S, arithmetic is outward-rounded, including sqrt.
No floating point is used in proof decisions. See accompanying proof note.
"""
from dataclasses import dataclass
from math import isqrt
from collections import Counter
import argparse,time
S=1<<64

def ceil(a,b):
    assert b>0
    return -((-a)//b)

@dataclass(frozen=True,slots=True)
class I:
    l:int
    h:int
    def __post_init__(self):assert self.l<=self.h
    def __add__(a,b):
        b=iv(b);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);p=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(p)//S,ceil(max(p),S))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b);assert b.l>0,(a,b)
        n=((a.l*S,b.l),(a.l*S,b.h),(a.h*S,b.l),(a.h*S,b.h))
        return I(min(x//y for x,y in n),max(ceil(x,y) for x,y in n))
    def __rtruediv__(a,b):return iv(b)/a
    def sq(a):
        p=min(a.l*a.l,a.h*a.h) if a.l*a.h>0 else 0
        return I(p//S,ceil(max(a.l*a.l,a.h*a.h),S))
    def sqrt(a):
        assert a.l>=0
        l=isqrt(a.l*S);h=isqrt(a.h*S)
        return I(l,h+(h*h<a.h*S))
    def intersect(a,b):
        b=iv(b);l=max(a.l,b.l);h=min(a.h,b.h)
        return I(l,h) if l<=h else None
    def split(a):
        m=(a.l+a.h)//2;assert a.l<m<a.h
        return I(a.l,m),I(m,a.h)
    def __str__(a):return f'[{a.l/S:.12g},{a.h/S:.12g}]'

def iv(a):
    if isinstance(a,I):return a
    assert isinstance(a,int)
    return I(a*S,a*S)

def rat(a,b):return I(a*S//b,ceil(a*S,b))

# Exact scalar predicates: inputs dyadic k,t,U2, output sign of E(k,t)-U2.
def stable(k,t):return t*k*k*(k+3*S)<(3*k+S)*S**3

def cmpE(k,t,U2):
    d=S**3+k*k*t
    return S*k*k*(S+t)*((2*k+S)*S*S-k*k*t)-U2*d*d

# Stable root enclosure; see proof of monotonicity and rejection predicates.
def rootbox(U2,t,K):
    def low(m):return stable(m,t.l) and cmpE(m,t.l,U2.l)<0
    def high(m):return not stable(m,t.l) or cmpE(m,t.h,U2.h)>0
    if low(K.h) or high(K.l):return None
    l,h=K.l,K.h
    for _ in range(18):
        if h-l<=S//(1<<28):break
        m=(l+h)//2
        if low(m):l=m
        else:h=m
    lo=l
    l,h=K.l,K.h
    for _ in range(18):
        if h-l<=S//(1<<28):break
        m=(l+h)//2
        if high(m):h=m
        else:l=m
    if lo>h:return None
    return I(lo,h)

# (k-1)^2/[k(k+1)] increases for k>=1.
def epsbox(K,t,cap):
    def f(k):return (k-S)**2,k*(k+S)
    l,ld=f(K.l);h,hd=f(K.h)
    F=I(l*S//ld,ceil(h*S,hd))
    eps=F*(1-t*K)/(1+t)
    return eps.intersect(I(0,cap.h)) if cap.h>=0 else None

K0=I(S,10*S);U0=I(rat(8,5).l,5*S);V0=I(0,rat(5,8).h)

def check(U,V,Kv,Kw):
    U2=U.sq();V2=V.sq()
    if U2.h<rat(13,5).l:return 'low-u',None,None
    # w decreases in u and v; use the opposite corners.
    wl=(1-I(U.h,U.h)*I(V.h,V.h))/(I(U.h,U.h)+I(V.h,V.h))
    wh=(1-I(U.l,U.l)*I(V.l,V.l))/(I(U.l,U.l)+I(V.l,V.l))
    W=I(wl.l,wh.h).intersect(V0)
    if W is None:return 'w',None,None
    W2=W.sq()
    if ((1+U2)*(1+V2)).h<4*S or ((1+U2)*(1+W2)).h<4*S:
        return 'high-high',None,None
    Kv=rootbox(U2,V2,Kv);Kw=rootbox(U2,W2,Kw)
    if Kv is None or Kw is None:return 'root',None,None
    Ev=epsbox(Kv,V2,W/U);Ew=epsbox(Kw,W2,V/U)
    if Ev is None or Ew is None:return 'extouch',None,None
    a=U*W*(1+Ew);b=U*V*(1+Ev)
    aa=U*W+V*W;bb=U*V+V*W
    Q=1-2/(1+U2)
    uL=I(U.l,U.l);uH=I(U.h,U.h)
    si=I((2*uH/(1+uH.sq())).l,(2*uL/(1+uL.sq())).h)
    da=(V*W-U*W*Ew).intersect(I(0,(V*W).h))
    db=(V*W-U*V*Ev).intersect(I(0,(V*W).h))
    if da is None or db is None:return 'extouch2',None,None
    C2=2*V*W-(V*W).sq()+da*(aa+a+2*Q*bb)+db*(bb+b+2*Q*a)
    if C2.h<=0:return 'degenerate',None,None
    if V.l<=0 or W.l<=0:return 'split',Kv,Kw
    T=(W/V)*((1-V*W)*Ew/V+U-W)/(U+W)
    if T.l<=0:return 'split',Kv,Kw
    # Equivalent formulas for G reduce cancellation.
    G=(a-b*T).intersect(U*W/(U+W)*(2*W+(U+W)*Ew-(U-W)*Ev-(1+Ev)*(1-V*W)*Ew/V))
    if G is None:return 'inconsistent',None,None
    if G.h<=0:return 'nonconvex',None,None
    G=G.intersect(I(0,G.h))
    r=si/(T+Q)
    co=1/(1+r.sq()).sqrt()
    sn=1/(1+ (1/r).sq()).sqrt()
    J=G*sn;CJ=G*co
    # Y is positive and |AB|^2=1-C2.
    ys=(1-C2-J.sq()).intersect(I(0,S))
    if ys is None:return 'projection',None,None
    Y=ys.sqrt()
    if Y is None:return 'projection',None,None
    delta=((C2+J.sq())/(1+Y)).intersect(1-Y)
    if delta is None:return 'inconsistent',None,None
    gap=delta+(2*CJ-rat(101,50))*J
    if (delta-J).l>=0 and CJ.h<=S//2 and J.h<=S//8 and gap.l>0:
        return 'proved',Kv,Kw
    return 'split',Kv,Kw

def run(maxdepth=40,report=10000,limit=None):
    stack=[(U0,V0,K0,K0,0)];count=Counter();deep=0;n=0;t=time.monotonic()
    while stack:
        U,V,Kv,Kw,depth=stack.pop();n+=1;deep=max(depth,deep)
        status,k1,k2=check(U,V,Kv,Kw);count[status]+=1
        if status=='split':
            if depth>=maxdepth:
                raise RuntimeError(f'unresolved: depth={depth}; u={U}; v={V}; kv={k1}; kw={k2}')
            if U.h-U.l>=2*(V.h-V.l):
                for a in U.split():stack.append((a,V,k1,k2,depth+1))
            else:
                for b in V.split():stack.append((U,b,k1,k2,depth+1))
        if n%report==0:
            print('boxes',n,'pending',len(stack),'depth',deep,'counts',dict(count),'seconds',round(time.monotonic()-t,1),flush=True)
        if limit and n>=limit:return False,n,deep,count
    print('CERTIFIED',n,'boxes',deep,'maxdepth',dict(count),'seconds',round(time.monotonic()-t,1),flush=True)
    return True,n,deep,count

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--maxdepth',type=int,default=40);p.add_argument('--report',type=int,default=10000);p.add_argument('--limit',type=int)
    args=p.parse_args();ok,*_=run(args.maxdepth,args.report,args.limit)
    if not ok:raise SystemExit(2)
