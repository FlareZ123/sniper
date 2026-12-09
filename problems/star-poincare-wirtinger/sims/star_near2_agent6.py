#!/usr/bin/env python3
"""Near-quadratic star phase: interval proof on |p-2|<=1/20.
Requires star_continuum_agent6.py in the same directory.
"""
from star_continuum_agent6 import *
import math
from functools import lru_cache


def exponential(t):
    return I(NE.next_minus(NE.exp(t.l)),NE.next_plus(NE.exp(t.h)))


def positive_power(z,e):
    return exponential(log_interval(z)*e)


@lru_cache(maxsize=300000)
def epoint(w):
    # E(w)=(exp(w)-1)/w; use sum through degree 19 plus rigorous tail.
    # |w|<=1; tail <= 2/21! < 4e-20.
    assert w.copy_abs()<=1
    term=I(1);total=term
    for k in range(1,20):
        term=term*I(w)/(k+1)
        total=total+term
    return total+I('-4e-20','4e-20')


def psi(z,s):
    # psi_s(z)=(z^(1+s)-z)/s, extended at s=0; z>0.
    ell=log_interval(z);w=s*ell
    # E strictly increasing: integral exp(t w) dt on [0,1].
    e=I(epoint(w.l).l,epoint(w.h).h)
    return z*ell*e


def dlogd(delta,sig):
    # delta log(delta), 0 log 0 = 0, decreasing on [0,1/20].
    assert 0<=delta.l<=delta.h<=D('.05')
    lo=I(0) if delta.h==0 else I(delta.h)*logpoint(delta.h)
    hi=I(0) if delta.l==0 else I(delta.l)*logpoint(delta.l)
    return exponential(sig*I(lo.l,hi.h))


def integral_psi(start,x,s):
    # integral from 0 to 1 of psi_s(start + x*t) dt.
    # Taylor around midpoint through cubic; fourth derivative remainder.
    mid=start+x/2
    z=I(min(start.l,(start+x).l),max(start.h,(start+x).h))
    assert z.l>0
    second=(1+s)*positive_power(mid,s-1)
    fourth=(1+s)*(s-1)*(s-2)*positive_power(z,s-3)
    # |remainder| <= |x|^4 sup|psi''''|/1920; fourth derivative >=0.
    assert fourth.l>0
    assert x.l>=0 or x.h<=0
    xx=x*x
    assert xx.l>=0
    rem=xx*xx*fourth/1920
    return psi(mid,s)+xx*second/24+I(0,rem.h)


@lru_cache(maxsize=1000)
def positive_gain_cutoff(u,v,sig):
    """For 0<delta<=.05, if R>1 then x<=delta*K. Bound by Taylor in x."""
    assert sig in (-1,1) and (u>=v if sig>0 else u<=v)
    d=I('.05');s=I(0,d.h) if sig>0 else I(d.h.copy_negate(),0)
    p=2+s; a0=I(v)/u
    bbase=I(a0.l,(a0+I(u+1)/u).h)
    abase=I(a0.l,(a0+I(1)/u).h)
    # I_0 >= 1/(2+d), I_b >= .5 min bbase^s, I_a <= .5 max abase^s.
    bb=positive_power(bbase,s);aa=positive_power(abase,s)
    bracket=v/(2+d)+(I((u+1)**2)*I(bb.l)-I(aa.h))/(2*u)
    # x>=delta^2 implies x^s <= exp(-2*d log d), uniformly.
    quadratic=p*(p-1)*bracket-exponential(-2*d*logpoint(d.l))
    assert quadratic.l>0,(u,v,sig,quadratic)
    A=I(p.h)*v*I(log_interval(a0).absmax())
    K=(A/I(quadratic.l)).h
    K=max(d.h,K)
    # round upward to next 1/1000 for finite decimal subdivision.
    K=HI.divide(HI.multiply(K,D(1000)).to_integral_value(rounding=ROUND_CEILING),D(1000))
    assert HI.multiply(K,d.h)<1,(u,v,sig,K)
    return K


def scaled(u,v,sig,delta,y,derivative=False):
    assert 0<=delta.l<=delta.h<=D('.05') and y.l>=0
    s=sig*delta;p=2+s;x=delta*y;a0=I(v)/u
    a=a0+x/u;b=a+x;c=1-x
    assert c.l>0
    # Gain G/delta^2: use first-order power divided difference at q=1.
    Jm=integral_psi(I(1),-x,s); Jp=integral_psi(a,x,s)
    dterm=dlogd(delta,sig)
    G=dterm*power(y,p)-p*(u+v+2)*(y*y)/2+p*sig*y*(v*Jm-u*Jp)
    den=u*power(b,p)+v*power(c,p)
    S=G/den
    if not derivative:return S
    Gy=p*(dterm*power(y,p-1)-(u+v+2)*y+sig*(v*psi(c,s)+psi(a,s)-(u+1)*psi(b,s)))
    Dy=delta*p*((u+1)*power(b,p-1)-v*power(c,p-1))
    return S,(Gy-S*Dy)/den


@lru_cache(maxsize=50000)
def scaled_witness(u,v,sig,dl,dh):
    # Heuristic candidate only; the directed bounds verify it.
    d=float(midpoint(dl,dh));a=v/u
    K=float(positive_gain_cutoff(u,v,sig));L=v*abs(math.log(a));
    if d<1.e-6:
        y=L/(u+v+1)
    else:
        p=2+sig*d
        l=0.;h=K
        def f(y):
            x=d*y;aa=a+x/u;bb=aa+x
            return (u*aa**p+v+x**p)/(u*bb**p+v*(1-x)**p)
        for _ in range(50):
            a1=(2*l+h)/3;b1=(l+2*h)/3
            if f(a1)>f(b1):h=b1
            else:l=a1
        y=(l+h)/2
    assert y>0
    w=D(str(round(y,10)))
    assert 0<w<positive_gain_cutoff(u,v,sig)
    return scaled(u,v,sig,I(dl,dh),I(w))


def compare_scaled(n,kw,kc,sig,dl=D(0),dh=D('.05'),max_nodes=250000):
    m=n-1
    uw,vw=(m-kw,kw) if sig>0 else (kw,m-kw)
    uc,vc=(m-kc,kc) if sig>0 else (kc,m-kc)
    K=positive_gain_cutoff(uc,vc,sig)
    stack=[(dl,dh,Z,K,0)];nodes=0;depth=0;min_margin=None
    while stack:
        a,b,l,h,d=stack.pop();nodes+=1;depth=max(depth,d)
        assert nodes<=max_nodes and d<=60,(n,kw,kc,sig,a,b,l,h,nodes,d)
        delta=I(a,b);y=I(l,h);y0=midpoint(l,h);d0=midpoint(a,b)
        W=scaled_witness(uw,vw,sig,a,b)
        V,Vy=scaled(uc,vc,sig,delta,y,True)
        direct=LO.subtract(W.l,V.h)
        if W.l>0 and direct>0:
            margin=direct
        else:
            V0=scaled(uc,vc,sig,delta,I(y0));
            center=LO.subtract(W.l,V0.h)
            bx=HI.multiply(Vy.absmax(),radius(l,h))
            margin=LO.subtract(center,bx)
            if W.l<=0 or margin<=0:
                bp=HI.add(HI.subtract(W.h,W.l),HI.subtract(V0.h,V0.l))
                if a<b and (W.l<=0 or bp>bx):
                    assert a<d0<b
                    stack.append((d0,b,l,h,d+1));stack.append((a,d0,l,h,d+1))
                else:
                    assert l<y0<h
                    stack.append((a,b,y0,h,d+1));stack.append((a,b,l,y0,d+1))
                continue
        min_margin=margin if min_margin is None else min(min_margin,margin)
    return nodes,depth,min_margin


def near_quadratic_phase():
    for sig in (-1,1):
        stats=[]
        for n in range(4,20):
            cases=[(1,k) for k in range(2,(n-1)//2+1)] if n<19 else [(2,1)]
            for kw,kc in cases:
                st=compare_scaled(n,kw,kc,sig);stats.append(st)
            print('n',n,'sign',sig,'comparisons',len(stats),'nodes',sum(x[0] for x in stats),flush=True)
        print('PASS',sig,len(stats),sum(s[0] for s in stats),max(s[1] for s in stats),min(s[2] for s in stats),flush=True)

def global_minimum():
    # First/last endpoint estimates in the manuscript use only these
    # rational inequalities, plus the monotonicity arguments proved there.
    assert 8**25>7**25*3**3
    assert 7**19>18*6**19
    assert 4**20*100**19>5**20*79**19
    assert 26**19>2*25**19
    assert 13**18>105*10**18
    assert 3**20*140**19>4**20*101**19
    assert 23**18*36>350*20**18
    near_quadratic_phase()
    certify(D('1.8'),D('1.95'),18,False)
    certify(D('2.05'),D('2.9'),18,False)
    for a,b,upper in [('1.12','1.35',False),('2.9','4',True),
                      ('4','6',True),('6','10',True),
                      ('10','15',True),('15','20',True)]:
        stats=[]
        for n in range(4,19):
            for k in range(2,(n-1)//2+1):
                stats.append(compare(n,1,k,D(a),D(b),upper))
        print('PASS',a,b,len(stats),sum(s[0] for s in stats),
              max(s[1] for s in stats),min(s[2] for s in stats),flush=True)
    print('GLOBAL MINIMUM additional certificates PASS',flush=True)


if __name__=='__main__':
    global_minimum()
