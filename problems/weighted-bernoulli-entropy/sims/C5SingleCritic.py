#!/usr/bin/env python3
"""Directed interval C5 one-label sign certificate; no floating-point decisions."""
from c4_certificate_perspective import I,S,one,zero,half,log_interval,series_point,exp_neg,trig,L,bands
from fractions import Fraction
from functools import lru_cache
import sys

def hull(x,y):return I(min(x.l,y.l),max(x.u,y.u))
def inter(x,y):return I(max(x.l,y.l),min(x.u,y.u))
def ipow(x,n):
    z=one
    for _ in range(n):z=z*x
    return z
sqrt5=I(5*S).sqrt()
c1=(sqrt5-one)/4;c2=-(sqrt5+one)/4
s1=(one-c1.sq()).sqrt();s2=(one-c2.sq()).sqrt()
roots=((one,zero),(c1,s1),(c2,s2),(c2,-s2),(c1,-s1))
B=[(one-c)/2 for c in (c1,c2)]

def cmul(a,b):
    x,y=a;u,v=b;return (x*u-y*v,x*v+y*u)
def cscale(a,b):return a[0]*b,a[1]*b

def atanratio(w):
    ww=w.sq();assert ww.u<S
    a=one;term=one
    for k in range(1,65):
        term=-term*ww;a+=term/(2*k+1)
    tail=term*ww/131
    return a.widen(max(abs(tail.l),abs(tail.u)))

@lru_cache(maxsize=131072)
def angle_point(k,pp):
    p=I(pp);c,s=roots[k];U=one-4*B[k-1]*p*(one-p)
    re=one-2*B[k-1]*p;den=U.sqrt()+re;w=p*s/den
    return 2*s*atanratio(w)/den

def fourier(k,x,p):
    b=B[k-1];t=one-2*p;q=one-p
    # p(1-p) monotone on [0,1/2]; exact endpoint enclosure.
    pl,pu=I(p.l),I(p.u);pq=I((pl*(one-pl)).l,(pu*(one-pu)).u)
    u=4*b*pq;assert 0<=u.l and u.u<S
    U=one-u
    sr=I(series_point(u.l).l,series_point(u.u).u)
    r=exp_neg(2*b*x*q*sr)
    d=I(angle_point(k,p.l).l,angle_point(k,p.u).u)
    theta=x*d;c,s=trig(theta)
    W=cscale((c,s),r)
    alpha=(-2*b*t/U,roots[k][1]/U)
    W1=cscale(cmul(W,alpha),x)
    W2=cscale(cmul(W,cmul(alpha,alpha)),x*(x-p))
    Q=r.sq()*(4*b*x*p/U+8*b.sq()*t.sq()*x*(x-p)/U.sq())
    l=2*(b/U).sqrt()*x
    return W,W1,W2,r,Q,l

def check(x,rho):
    p=rho*I(min(S//2,x.l//4),min(S//2,-((-x.u)//4)))
    if x.u<=S//16 or x.l>=12*S:return True,0
    if p.u>0 and p.l>0:
        nl=max(4,(x.l+p.u-1)//p.u);nu=x.u//p.l
        if nl>nu:return True,0
    a=fourier(1,x,p);b=fourier(2,x,p)
    delta=2*(a[3]+b[3]);Q=2*(a[4]+b[4])
    # Near-uniform relative Fourier error from pointwise derivative bounds.
    if delta.u<S and Q.l>0:
        d1=2*(a[3]*a[5]+b[3]*b[5]);d2=2*(a[3]*a[5].sq()+b[3]*b[5].sq())
        err=(delta*d1.sq()+d2*delta.sq()/2)/(one-delta)
        if err.u<Q.l:return True,1
        # C5 weighted Fourier bound, valid for actual integral n>=4.
        t=one-2*p
        # Multiply n/(1+2t² a(n-1)) by p/p, then a>=1/3.
        den=p+2*t.sq()*(x-p)/3
        if den.l>0 and ((9*delta*x)/(4*(one-delta)*den)).u<S:return True,1
    total=0;corr=I(-max(0,Q.l));can_corr=delta.u<S
    R=(4+4*x).sq()+4+4*x
    for j in range(5):
        aa=roots[(-j)%5];bb=roots[(-2*j)%5]
        u,g,h=[2*(cmul(a[k],aa)[0]+cmul(b[k],bb)[0]) for k in range(3)]
        if can_corr:
            u=inter(u,I(-delta.u,delta.u))
            corr+=(u*g.sq()/(one+u)-h*u*(L(u)-one))/5
        f=(one+u)/5;g=g/5;h=h/5
        hi=min(S,f.u);lo=max(0,f.l)
        if hi<=0 or lo>hi:return True,2
        f=I(lo,hi);can=[]
        if f.l>0:can.append((-g.sq()/f-h*log_interval(5*f)).u)
        if f.u<=S//20:can.append((R*I(f.u)*(-log_interval(5*I(f.u)))).u)
        if not can:total=None;break
        total+=min(can)
    if total is None:return False,2
    return (can_corr and corr.u<0) or total<0,2

def run():
    stack=[(x,I(0,S),0) for x in bands(12)];initial=len(stack);n=0;pas=[0,0,0];dep=0
    while stack:
        x,rho,d=stack.pop();n+=1;dep=max(dep,d)
        yes,kind=check(x,rho)
        if yes:pas[kind]+=1;continue
        assert d<80 and n<1000000,(x,rho,d,n)
        w1=Fraction(x.u-x.l,max(x.l,S//64));p=rho*I(min(S//2,x.l//4),min(S//2,-((-x.u)//4)))
        w2=Fraction((rho.u-rho.l)*max(S//32,p.u)*2,S*S)
        a=x if w1>=w2 else rho;mid=(a.l+a.u)//2
        assert a.l<mid<a.u
        for b in (I(a.l,mid),I(mid,a.u)):
            stack.append((b,rho,d+1) if w1>=w2 else (x,b,d+1))
        if n%10000==0:print('nodes',n,pas,len(stack),dep,flush=True)
    assert n==2*sum(pas)-initial
    print('PASS',n,pas,dep,flush=True)
if __name__=='__main__':run()
