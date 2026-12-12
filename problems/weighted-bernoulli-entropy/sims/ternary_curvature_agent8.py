#!/usr/bin/env python3
"""Exact fixed-point interval certificate for C3 common-Bernoulli entropy.
No external libraries. Endpoints represent integers divided by 2**80.
"""
from math import isqrt
from functools import lru_cache
from time import monotonic
from fractions import Fraction
S=1<<80
class I:
    __slots__=('l','u')
    def __init__(self,l,u=None): self.l=l; self.u=l if u is None else u; assert self.l<=self.u
    def __add__(a,b):
        if not isinstance(b,I):b=I(b*S)
        return I(a.l+b.l,a.u+b.u)
    __radd__=__add__
    def __neg__(a):return I(-a.u,-a.l)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+(-b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):return I(a.l*b,a.u*b) if b>=0 else I(a.u*b,a.l*b)
        x=(a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u)
        return I(min(x)//S,-((-max(x))//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):
            assert b!=0
            return I(a.l//b,-((-a.u)//b)) if b>0 else (-a)/(-b)
        assert b.l*b.u>0
        if b.u<0:return (-a)/(-b)
        x=(a.l*S//b.l,a.l*S//b.u,a.u*S//b.l,a.u*S//b.u)
        y=(-((-a.l*S)//b.l),-((-a.l*S)//b.u),-((-a.u*S)//b.l),-((-a.u*S)//b.u))
        return I(min(x),max(y))
    def sq(a):
        return I((0 if a.l<=0<=a.u else min(a.l*a.l,a.u*a.u))//S,-((-max(a.l*a.l,a.u*a.u))//S))
    def sqrt(a):
        assert a.l>=0
        lo=isqrt(a.l*S);hi=isqrt(a.u*S)
        return I(lo,hi+(hi*hi<a.u*S))
    def widen(a,b):
        assert b>=0
        return I(a.l-b,a.u+b)
    def __repr__(a):return f'[{a.l/S:.9g},{a.u/S:.9g}]'
one=I(S);zero=I(0);half=one/2;sqrt3=I(3*S).sqrt()
def atanh_small(z):
    assert 0<=z.l<=z.u<=S//2
    w=z.sq(); term=z; tot=term
    for k in range(1,35):
        term=term*w;tot=tot+term/(2*k+1)
    tail=term*w/71/(one-w)
    return I(tot.l,tot.u+tail.u)
log2=2*atanh_small(one/3)
@lru_cache(maxsize=131072)
def log_point(y):
    assert y>0
    k=y.bit_length()-S.bit_length()
    v=I(y)
    v=v/(1<<k) if k>=0 else v*(1<<(-k))
    assert v.l>=S and v.u<=2*S
    return 2*atanh_small((v-one)/(v+one))+k*log2
@lru_cache(maxsize=131072)
def L_point(z):
    if z==0:return one
    zz=I(z)
    if abs(z)<=S//(1<<15):
        tail=zz.sq()/3/(one-I(abs(z)))
        return (one-zz/2).widen(tail.u)
    return log_point(S+z)/zz

def L(z):
    assert z.l>-S
    return I(L_point(z.u).l,L_point(z.l).u)
@lru_cache(maxsize=131072)
def S_point(u):
    if not u:return one
    assert 0<u<=3*S//4
    if u<S//(1<<12):
        x=I(u); a=one+x/2+x.sq()/3
        tail=x.sq()*x/4/(one-x)
        return I(a.l,a.u+tail.u)
    return -log_point(S-u)/I(u)
@lru_cache(maxsize=131072)
def d_point(p):
    pp=I(p); m=one-3*pp*(one-pp); den=2*m.sqrt()+2-3*pp
    w=sqrt3*pp/den; z=w.sq(); assert z.u<=S//2
    term=one; total=one
    for k in range(1,36):
        term=term*(-z); total=total+term/(2*k+1)
    err=term*z/73
    total=total.widen(max(abs(err.l),abs(err.u)))
    return 2*sqrt3/den*total

def cd(p):
    pl,pu=I(p.l),I(p.u); ul=3*pl*(one-pl); uu=3*pu*(one-pu)
    z=I(max(0,ul.l),min(3*S//4,uu.u))
    c=3*(one-p)/2*I(S_point(z.l).l,S_point(z.u).u)
    d=I(d_point(p.l).l,d_point(p.u).u)
    return c,d
@lru_cache(maxsize=131072)
def expneg_point(x):
    assert 0<=x<=16*S
    t=I(x)/16; term=one; total=one
    for j in range(1,30):
        term=term*(-t)/j;total=total+term
    err=term*(-t)/30
    total=total.widen(max(abs(err.l),abs(err.u)))
    for _ in range(4):total=total.sq()
    return total

def expneg(x):return I(expneg_point(x.u).l,expneg_point(x.l).u)
@lru_cache(maxsize=131072)
def trig_point(t):
    assert 0<=t<=8*S
    x=I(t)/8; z=-x.sq(); c=one; s=x; a=c;b=s
    for j in range(1,19):
        a=a*z/((2*j-1)*(2*j));b=b*z/((2*j)*(2*j+1));c=c+a;s=s+b
    ea=a*z/(37*38);eb=b*z/(38*39)
    c=c.widen(max(abs(ea.l),abs(ea.u)));s=s.widen(max(abs(eb.l),abs(eb.u)))
    for j in range(3):c,s=c.sq()-s.sq(),2*c*s
    return c,s

def trig(theta):
    t=(theta.l+theta.u)//2; r=max(t-theta.l,theta.u-t)
    c,s=trig_point(t)
    c=c.widen(r);s=s.widen(r)
    return I(max(-S,c.l),min(S,c.u)),I(max(-S,s.l),min(S,s.u))

def check(x,h,v):
    p=x*h
    if p.l>S//2:return True,0
    p=I(p.l,min(p.u,S//2));q=one-p
    pl,pu=I(p.l),I(p.u);m=I((one-3*pu*(one-pu)).l,(one-3*pl*(one-pl)).u)
    m=I(max(S//4,m.l),m.u)
    a=-3*(one-2*p)/(2*m);b=sqrt3/(2*m)
    aa=a.sq();bb=b.sq();vv=v.sq()
    c,d=cd(p)
    r=expneg(x*c)
    f0=3*((2-h)*aa+h*bb)/2
    if 2*r.u<S:
        err=9*r*(aa+bb)/(2*(one-2*r))
        if f0.l>err.u:return True,1
    theta=x*v*d
    c0,s0=trig(theta)
    cs=(c0,(-c0+sqrt3*s0)/2,(-c0-sqrt3*s0)/2)
    ss=(s0,(-s0-sqrt3*c0)/2,(-s0+sqrt3*c0)/2)
    A=(one-h)*aa+(h-vv)*bb;B=2*v*(one-h)*a*b
    D=zero;E=f0
    for c,s in zip(cs,ss):
        z=2*r*c;den=one+z
        if den.l<=0:return False,2
        U=(a*c-v*b*s).sq(); W=(A*c-B*s)*c
        l=L(z)
        D=D+U/den+W*l
        E=E-U*z/den+W*(l-one)
    return max(D.l,E.l)>0,2

def run():
    cuts=[S//16,S//8,S//4,S//2,S,2*S,3*S]
    stack=[(I(l,u),I(0,S//2),I(0,S),0) for l,u in zip(cuts,cuts[1:])]
    n=0;passed=[0,0,0];maxdepth=0;start=monotonic()
    while stack:
        x,h,v,depth=stack.pop();n+=1;maxdepth=max(maxdepth,depth)
        yes,kind=check(x,h,v)
        if yes:passed[kind]+=1;continue
        assert depth<45,(x,h,v,depth)
        widths=[Fraction(x.u-x.l,max(x.l,S//16)),Fraction((h.u-h.l)*max(S//2,x.u),S*S),Fraction(v.u-v.l,S)]
        j=max(range(3),key=lambda j:widths[j]);args=[x,h,v];y=args[j];mid=(y.l+y.u)//2
        assert y.l<mid<y.u
        for z in (I(y.l,mid),I(mid,y.u)):
            a=args.copy();a[j]=z;stack.append((*a,depth+1))
        if n%20000==0:print('nodes',n,'pass',passed,'stack',len(stack),'depth',maxdepth,'secs',round(monotonic()-start,1),flush=True)
    assert (n,passed,maxdepth)==(10516,[10,370,4881],16)
    print('PASS',n,passed,'maxdepth',maxdepth,'seconds',round(monotonic()-start,3),flush=True)
if __name__=='__main__':run()
