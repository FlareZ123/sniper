#!/usr/bin/env python3
"""Exact interval certificate for the 2024 Chaudhary-Diethelm-Hashemishahraki
Conjectures 1-3. Depends only on rigorous_ml69.py (rational directed intervals).
Floating approximations propose root boxes; all acceptances are exact.
"""
from rigorous_ml69 import (I,Q,PI,S,log,exp,reciprocal_and_psi,poly,F_bundle,
                           ceildiv,ALO,AHI)
from functools import lru_cache
from math import factorial,lgamma,exp as exp_float
import sys

# For 1<=z<=2 shift by recurrence, since Gamma is not monotone there.
@lru_cache(maxsize=50000)
def gpsi(z):
    z=Q(z); assert z>=1
    if z>=2:return reciprocal_and_psi(z,True)
    g,p=reciprocal_and_psi(z+1,True)
    return I.of(z)*g,p-1/I.of(z)

@lru_cache(maxsize=50000)
def trigamma(z):
    # Positive decreasing series, integral-test tails.
    z=Q(z); assert z>=1
    m=8
    lo=sum(1/(z+j)**2 for j in range(m))+1/(z+m)
    hi=lo+1/(z+m)**2
    return I.box(lo,hi)

def gamma_box(a,b):
    if a>=2:return I(gpsi(b)[0].l,gpsi(a)[0].h)
    # valid even when b>2
    return I.box(a,b)*I(gpsi(b+1)[0].l,gpsi(a+1)[0].h)

@lru_cache(maxsize=50000)
def coefficient_bundle(a,b,kind,k):
    # z=ak+beta(a), d/dalpha z = n.
    n=k+(kind=='a'); c=0 if kind=='a' else int(kind)
    lo=a*n+c; hi=b*n+c
    g=gamma_box(lo,hi)
    pp=I(gpsi(lo)[1].l,gpsi(hi)[1].h)
    tp=I(trigamma(hi).l,trigamma(lo).h)
    return n,g,pp,tp

K=36

def value_bundle(a,b,T,kind,deriv=2):
    """F,F_a,F_aa for E_{a,beta(a)}(-t^a), t in T, a in [a,b]."""
    assert Q(1)<=a<=b<=2 and 1<=T.low()<=T.high()<=Q('5.3')
    lt=log(T); X=exp(I.box(a,b)*lt); power=I.of(1)
    f=I.of(0); fa=I.of(0); faa=I.of(0)
    for k in range(K):
        n,g,pp,tp=coefficient_bundle(a,b,kind,k)
        term=g*power
        if k%2:term=-term
        f=f+term
        if deriv:
            h=k*lt-n*pp
            fa=fa+term*h
            if deriv>=2:faa=faa+term*(h*h-n*n*tp)
        power=power*X
    # For all k>=K, z>=k+1, z<=2k+2, psi(z) <= log(z)<z,
    # |k log t-n psi(z)| <= k*2+(k+1)*(2k+2) <= 5k^2,
    # psi_1(z)<1. Thus second derivative <= 26k^4 times term.
    # Ratio of the absolute majorant <= ((k+1)/k)^4 X_hi/(a*k+beta_lo).
    # May be >1/2 for t near 5.3, a near 1; caller only uses these
    # t bounds for alpha>=1.599. For actual positivity T<=2.938.
    n,g,_,_=coefficient_bundle(a,b,kind,K)
    zlo=a*n+(0 if kind=='a' else int(kind))
    ratio=Q(K+1,K)**4*X.high()/zlo
    assert ratio<Q(1), ('tail ratio',a,b,T,ratio)
    tail=(g*power)/(1-ratio)
    f=f+tail.sym()
    if deriv:fa=fa+(5*K*K*tail).sym()
    if deriv>=2:faa=faa+(26*K**4*tail).sym()
    return f,fa,faa

def fixed_positivity(kind,t):
    T=I.of(t)
    stack=[(Q(1),Q(2),0)]; n=depth=0;least=None
    while stack:
        a,b,d=stack.pop();m=(a+b)/2;h=(b-a)/2
        f,fa,_=value_bundle(m,m,T,kind,1)
        _,_,faa=value_bundle(a,b,T,kind,2)
        low=f.low()-Q(fa.absmax(),S)*h+min(Q(0),faa.low())*h*h/2
        if low>0:
            n+=1;depth=max(depth,d);least=low if least is None else min(least,low)
        else:
            assert d<30 and f.high()>0,('positivity failed',kind,a,b,f)
            stack.extend([(m,b,d+1),(a,m,d+1)])
    print('positive fixed endpoint',kind,t,'leaves/depth',n,depth,
          'lower floor*1e15',least*10**15//1,flush=True)


def lean_constants():
    # Independently enclose all constants used in CDHSlope69.lean.
    for name,x,n in [('T1',PI/2,15707963267948966192313),
                     ('T2',PI,31415926535897932384626),
                     ('L1',log(PI/2),4515827052894548647261),
                     ('L2',log(PI),11447298858494001741434),
                     ('P2',gpsi(Q(2))[1],4227843350984671393934)]:
        assert x.gt(Q(n,10**22)) and x.lt(Q(n+1,10**22)),(name,x)
    print('Lean input constants independently enclosed',flush=True)

def endpoint_slope(kind):
    # At a=2 t0=pi/2 or pi, F_t = -1 or -1/pi respectively.
    # F_a = sum signed t^(2k)/(2k+beta-1)! * [k log t - n psi(2k+beta)].
    T=PI/2 if kind=='1' else PI
    lt=log(T); X=T*T; power=I.of(1); f=I.of(0)
    beta=1 if kind=='1' else 2
    # Exact harmonic psi values from psi(2), including k=0 where needed.
    psi2=gpsi(Q(2))[1]
    for k in range(40):
        n=k+(kind=='a'); z=2*k+beta
        if n:
            assert z>=2
            psi=psi2+sum((Q(1,j) for j in range(2,z)),Q(0))
            v=power/factorial(z-1)*(k*lt-n*psi)
            f=f+(v if k%2==0 else -v)
        power=power*X
    # |log t|<2, psi(z)<z, |k log t-n psi|<=5k² for k>=40.
    k=40;z=2*k+beta
    assert Q(k+1,k)**2*X.high()/(z*(z+1))<Q(1,2)
    tail=10*k*k*power/factorial(z-1)
    f=f+tail.sym(); c= -f if kind=='1' else -T*f
    targets={'1':(Q('-0.1292915552370'),Q('-0.1292915552369')),
             '2':(Q('1.0416858116364'),Q('1.0416858116365')),
             'a':(Q('-0.8102512403461'),Q('-0.8102512403460'))}
    l,h=targets[kind];assert c.gt(l) and c.lt(h),(kind,c)
    print('endpoint slope',kind,l,h,flush=True)


def near_check():
    # Independent near-threshold negative Fa in x-domain. For a<=C lower endpoint
    # of root bracket is positive, upper x_c negative from Fa<0 and tangency.
    C=Q('1.5992');L=Q('13.5');H=Q('14.009')
    assert F_bundle(C,C,I.of(L),True)[0].gt(0)
    stack=[(ALO,C,L,H,0)];n=depth=0;least=None
    while stack:
        a,b,x,y,d=stack.pop()
        _,_,_,fa=F_bundle(a,b,I.box(x,y),True)
        if fa.lt(0):
            n+=1;depth=max(depth,d);v=-fa.high();least=v if least is None else min(least,v)
        else:
            assert d<25,('near failed',a,b,x,y)
            if 100*(b-a)>y-x:
                c=(a+b)/2;stack.extend([(c,b,x,y,d+1),(a,c,x,y,d+1)])
            else:
                c=(x+y)/2;stack.extend([(a,b,c,y,d+1),(a,b,x,c,d+1)])
    print('near-threshold Fa_xdomain negative',n,depth,'margin floor*1e6',least*10**6//1,flush=True)


def t_bundle(a,b,l,h):
    # Use already validated x-domain series. F_a at fixed t = F_a|x+ x log(t) F_x.
    T=I.box(l,h);lt=log(T);X=exp(I.box(a,b)*lt)
    f,fx,fxx,fa=F_bundle(a,b,X,True)
    return f,fa+lt*X*fx


def t_sign(a,b,t):
    m=(a+b)/2;f,_=t_bundle(m,m,t,t)
    _,da=t_bundle(a,b,t,t);rad=Q(da.absmax(),S)*(b-a)/2
    return f+I.box(-rad,rad)


def root_guess(a):
    # No float used in acceptances.
    a=float(a);g=[exp_float(-lgamma(a*k+2)) for k in range(40)]
    def f(t):
        x=-(t**a);s=0.
        for c in reversed(g):s=c+x*s
        return s
    l,h=3.,5.211
    if not f(l)>0>f(h):return None
    for _ in range(44):
        m=(l+h)/2
        if f(m)>0:l=m
        else:h=m
    return Q(round((l+h)*5*10**7),10**8)


def monotonicity():
    # Every accepted bracket below t=5.3 is entirely in the first negative lobe
    # if it contains a negative value (phase<=5.3-pi/2<3pi/2).
    # At a=2 explicit sin(t)/t gives same sign characterization.
    stack=[(Q('1.5992'),Q(2),0)];n=depth=0;least=None;tmin=Q(100);tmax=Q(0)
    while stack:
        a,b,d=stack.pop();m=(a+b)/2;z=root_guess(m);ok=False
        if z is not None:
            for w in map(Q,['.0001','.0002','.0005','.001','.002','.004','.008','.016','.032','.064','.128','.256']):
                l=max(Q(3),z-w);h=min(Q('5.3'),z+w)
                if not l<h:continue
                if not t_sign(a,b,l).gt(0) or not t_sign(a,b,h).lt(0):continue
                _,da=t_bundle(a,b,l,h)
                if da.lt(0):
                    ok=True;n+=1;depth=max(depth,d);v=-da.high();least=v if least is None else min(least,v)
                    tmin=min(tmin,l);tmax=max(tmax,h)
                break
        if not ok:
            assert d<24,('monotonicity failed',a,b,d,z)
            stack.extend([(m,b,d+1),(a,m,d+1)])
        if n and n%100==0 and ok:print('monotonicity progress',n,'depth',depth,'pending',len(stack),flush=True)
    print('strict t-root monotonicity',n,depth,'margin floor*1e6',least*10**6//1,'t range',tmin,tmax,flush=True)


def bifurcation_constant():
    # Convert x-root critical location and prefactor to t=x^(1/a).
    A=I.box(ALO,AHI);X=I.box(Q('14.0086990255'),Q('14.0086990256'))
    T=exp(log(X)/A);F,Fx,Fxx,Fa=F_bundle(ALO,AHI,X,True)
    Cx=exp(log(-2*Fa/Fxx)/2)
    Ct= T/(A*X)*Cx
    assert T.gt(Q('5.2106879798')) and T.lt(Q('5.2106879799'))
    assert Ct.gt(Q('4.78807704')) and Ct.lt(Q('4.78807706')),(T,Ct)
    print('threshold t and square-root prefactor',T,Ct,flush=True)

if __name__=='__main__':
    modes=sys.argv[1:] or ['slopes','positivity','near','mono','bif']
    for mode in modes:
        if mode=='slopes':
            lean_constants()
            for k in ['a','1','2']:endpoint_slope(k)
        elif mode=='positivity':
            fixed_positivity('a',Q('2.93785'));fixed_positivity('1',Q('1.559'))
        elif mode=='near':near_check()
        elif mode=='mono':monotonicity()
        elif mode=='bif':bifurcation_constant()
        else:raise ValueError(mode)
    print('PASS',modes,flush=True)
