#!/usr/bin/env python3
"""Exact continuum sign certificate for the three upper-bound transitions."""
from fractions import Fraction as Q
from functools import lru_cache
import ctypes as C
from certify_agent18 import P,Raw,R,UP,DOWN,bind,init,clear,setstr,div,exact,reciprocal_gamma_bounds
from certify_bifurcation_agent18 import psibounds
D=1<<192
pi_fn=bind('const_pi',[R,C.c_int])
sin_fn=bind('sin',[R,R,C.c_int]); cos_fn=bind('cos',[R,R,C.c_int])
log_fn=bind('log',[R,R,C.c_int]); exp_fn=bind('exp',[R,R,C.c_int])

def pi_bounds():
    z=Raw(); init(C.byref(z),P)
    try:
        pi_fn(C.byref(z),DOWN); l=exact(z)
        pi_fn(C.byref(z),UP); h=exact(z)
        return l,h
    finally: clear(C.byref(z))
PI=pi_bounds()

def dyad(x,rnd):
    return Q(x*D//1,D) if rnd==DOWN else Q(-(-x*D//1),D)

def unary(x,fn,rnd,inc=True):
    # Round argument in the monotonicity-safe direction, then evaluate
    # the exact dyadic with correct directed MPFR rounding.
    xr=dyad(x,rnd if inc else (UP if rnd==DOWN else DOWN))
    if xr==0 and fn is cos_fn: return Q(1)
    if xr==0 and fn is sin_fn: return Q(0)
    assert xr>0
    if fn is sin_fn or fn is cos_fn: assert xr<1
    u,v,z=Raw(),Raw(),Raw()
    for t in (u,v,z): init(C.byref(t),P)
    try:
        assert max(xr.numerator.bit_length(),xr.denominator.bit_length())<P
        assert setstr(C.byref(u),str(xr.numerator).encode(),10,0)==0
        assert setstr(C.byref(v),str(xr.denominator).encode(),10,0)==0
        assert div(C.byref(z),C.byref(u),C.byref(v),DOWN)==0
        assert exact(z)==xr
        fn(C.byref(z),C.byref(z),rnd)
        return exact(z)
    finally:
        for t in (u,v,z): clear(C.byref(t))

def add(a,b): return a[0]+b[0],a[1]+b[1]
def neg(a): return -a[1],-a[0]
def mul(a,b):
    v=[x*y for x in a for y in b]; return min(v),max(v)
def ratio(a,b):
    assert b[0]>0
    return mul(a,(1/b[1],1/b[0]))
def const(x): return Q(x),Q(x)

def trig_box(a,b):
    th=ratio(PI,(a,b))
    delta=mul(PI,(1/b-Q(1,2),1/a-Q(1,2)))
    assert 0<=delta[0]<=delta[1]<1
    sn=(unary(delta[1],cos_fn,DOWN,False),unary(delta[0],cos_fn,UP,False))
    cs=neg((unary(delta[0],sin_fn,DOWN),unary(delta[1],sin_fn,UP)))
    return th,sn,cs

def ubox(a,b):
    th,sn,cs=trig_box(a,b)
    q=ratio(mul(const(2),th),sn)
    lg=(unary(q[0],log_fn,DOWN),unary(q[1],log_fn,UP))
    aq=mul((a,b),lg)
    u=(unary(aq[0],exp_fn,DOWN),unary(aq[1],exp_fn,UP))
    # d(log U)/da=log(2 theta/sin theta)-1+theta cot(theta).
    ud=mul(u,add(add(lg,const(-1)),mul(th,ratio(cs,sn))))
    return u,ud

K=30
@lru_cache(None)
def cbounds(a):
    return [reciprocal_gamma_bounds(a*k+2) for k in range(K+1)]
@lru_cache(None)
def pbounds(a):
    return [None]+[psibounds(a*k+2) for k in range(1,K)]

def Fbox(a,b,x,deriv=False):
    assert 0<x[0]<=x[1]<=32 and 1<a<=b
    aa,bb=cbounds(a),cbounds(b)
    if deriv: pa,pb=pbounds(a),pbounds(b)
    f=const(0); fa=const(0); fx=const(0)
    xp=[(x[0]**k,x[1]**k) for k in range(K+1)]
    for k in range(K):
        c=(bb[k][0],aa[k][1]); s=(-1)**k
        t=mul(c,xp[k]); f=add(f,t if s==1 else neg(t))
        if deriv and k:
            dx=mul(mul(const(k),c),xp[k-1])
            fx=add(fx,dx if s==1 else neg(dx))
            da=mul(mul(mul(const(k),c),(pa[k][0],pb[k][1])),xp[k])
            fa=add(fa,neg(da) if s==1 else da)
    assert Q(K+1,K-1)*x[1]/(a*K+2)<Q(1,2)
    term=aa[K][1]*xp[K][1]; f=add(f,(-2*term,2*term))
    if not deriv: return f
    term_a=K*(b*K+2)*term
    term_x=K*aa[K][1]*xp[K-1][1]
    return f,add(fa,(-2*term_a,2*term_a)),add(fx,(-2*term_x,2*term_x))

def gbox(a,b,mode,deriv=False):
    if mode=='U': x,xd=ubox(a,b)
    else: x=mul(PI,PI); xd=const(0)
    f=Fbox(a,b,x,deriv)
    if not deriv: return f
    v,fa,fx=f
    return add(fa,mul(fx,xd))

def certify(a,b,mode,deriv,sign):
    stack=[(a,b,0)]; n=depth=0; least=None
    while stack:
        x,y,d=stack.pop(); v=gbox(x,y,mode,deriv)
        s=v[0] if sign>0 else -v[1]
        if s>0:
            n+=1; depth=max(depth,d)
            least=s if least is None else min(least,s)
        else:
            assert d<20,('unresolved',mode,deriv,x,y)
            mid=(x+y)/2; stack.extend([(x,mid,d+1),(mid,y,d+1)])
    print(mode,'derivative' if deriv else 'function','sign',sign,
          'range',a,b,'leaves',n,'depth',depth,
          'margin floor in 1e-9 units',least*10**9//1,flush=True)

def phase_box(a,b):
    th,sn,_=trig_box(a,b)
    lp=(unary(PI[0],log_fn,DOWN),unary(PI[1],log_fn,UP))
    e=mul((2/b,2/a),lp)
    t=(unary(e[0],exp_fn,DOWN),unary(e[1],exp_fn,UP))
    return add(mul(t,sn),neg(th))

def check_phase():
    stack=[(Q('1.599'),Q('1.75'),0)]; n=0
    while stack:
        a,b,d=stack.pop(); v=phase_box(a,b)
        if v[1]<2*PI[0]/3: n+=1
        else:
            assert d<15
            m=(a+b)/2; stack.extend([(a,m,d+1),(m,b,d+1)])
    print('weak cutoff phase < 2pi/3 on all',n,'cells')

def main():
    for mode,lo,hi in [('U','1.71019559141830','1.71019559141831'),
                       ('pi2','1.70699956902961','1.70699956902962')]:
        l,h=Q(lo),Q(hi)
        for a,s in [(l,1),(h,-1)]:
            v=gbox(a,a,mode)
            assert (v[0]>0 if s==1 else v[1]<0)
        certify(Q('1.599'),Q('1.75'),mode,True,-1)
        certify(Q('1.75'),Q('1.9'),mode,False,-1)
        certify(Q('1.9'),Q(2),mode,True,1)
    for a,sign in [(Q('1.69472742485920'),1),(Q('1.69472742485921'),-1)]:
        u,_=ubox(a,a); v=add(u,neg(mul(PI,PI)))
        assert (v[0]>0 if sign==1 else v[1]<0)
    check_phase()
    print('PASS: all three transition brackets and full-domain signs',flush=True)

if __name__=='__main__': main()
