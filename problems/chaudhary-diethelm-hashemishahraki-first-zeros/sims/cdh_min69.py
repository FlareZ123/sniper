#!/usr/bin/env python3
"""Exact unique-global-minimum certificates for CDH first zeros.
Uses analytic first-positive-lobe uniqueness from the dossier.
All inequalities and subdivision endpoints are exact rational intervals.
"""
from rigorous_ml69 import I,Q,PI,S,exp,log
from cdh69 import coefficient_bundle,value_bundle
from math import factorial
import sys

# Bounds proposed with arbitrary precision; every assertion below is exact.
# kind, coordinate, alpha lower/upper (width 1e-22), minimum lower/upper (width 1e-25), broad window
cases=[
 ('a','t','1.5858885342453599830571','1.5858885342453599830572','2.9378537832316336495649695','2.9378537832316336495649696','1.584','1.588'),
 ('1','t','1.8325284288923501068888','1.8325284288923501068889','1.5590471198511745770335986','1.5590471198511745770335987','1.830','1.835'),
 ('a','x','1.2646001317741709596426','1.2646001317741709596427','4.5023987949976885694239583','4.5023987949976885694239584','1.262','1.267'),
 ('1','x','1.5477770634617613398707','1.5477770634617613398708','2.1049510758888518877000705','2.1049510758888518877000706','1.545','1.550'),
]

def arg_bundle(a,b,X,kind):
    """F,F_a,F_aa at fixed negative-argument magnitude X."""
    K=42
    assert Q(1)<=a<=b<=2 and 1<=X.low()<=X.high()<=5
    f=I.of(0);fa=I.of(0);faa=I.of(0);power=I.of(1)
    for k in range(K):
        n,g,pp,tp=coefficient_bundle(a,b,kind,k)
        H=-n*pp;v=g*power
        if k%2:v=-v
        f=f+v;fa=fa+v*H;faa=faa+v*(H*H-n*n*tp)
        power=power*X
    n,g,_,_=coefficient_bundle(a,b,kind,K)
    zlo=a*n+(0 if kind=='a' else int(kind))
    # Same conservative derivative tail as fixed-time certificate.
    ratio=Q(K+1,K)**4*X.high()/zlo
    assert ratio<1
    tail=g*power/(1-ratio)
    return f+tail.sym(),fa+(5*K*K*tail).sym(),faa+(26*K**4*tail).sym()

def bundle(a,b,T,kind,coord):
    return value_bundle(a,b,T,kind,2) if coord=='t' else arg_bundle(a,b,T,kind)

def positivity(kind,coord,t,intervals):
    T=I.of(t);stack=[(a,b,0) for a,b in intervals];n=depth=0;least=None
    while stack:
        a,b,d=stack.pop();m=(a+b)/2;h=(b-a)/2
        f,fa,_=bundle(m,m,T,kind,coord);_,_,faa=bundle(a,b,T,kind,coord)
        low=f.low()-Q(fa.absmax(),S)*h+min(Q(0),faa.low())*h*h/2
        if low>0:
            n+=1;depth=max(depth,d);least=low if least is None else min(least,low)
        else:
            assert d<90 and f.high()>0,('positivity failed',kind,coord,a,b,f,d)
            stack.extend([(m,b,d+1),(a,m,d+1)])
    print('positive cover',kind,coord,t,'leaves/depth',n,depth,'margin floor*1e40',least*10**40//1,flush=True)

def first_lobe(kind,coord,H):
    # For beta=1 phase=s*t, for beta=a phase=s*t+theta-pi;
    # delta=theta-pi/2 in [0,pi/2]. Need s*t<pi/2 or s*t+delta<pi.
    # cos(delta) decreases on this interval, so use lower delta for upper cos.
    stack=[(Q(1),Q(2),0)];n=depth=0;least=None
    while stack:
        a,b,d=stack.pop()
        dl=PI.low()*(1/b-Q(1,2));dh=PI.high()*(1/a-Q(1,2))
        assert 0<=dl<=dh<=PI.high()/2
        # Alternating cosine sum ending in positive term, exact rational upper.
        s_hi=sum((-1)**k*dl**(2*k)/factorial(2*k) for k in range(7))
        T_hi=H if coord=='t' else exp(log(I.of(H))/I.of(a)).high()
        margin=PI.low()/2-s_hi*T_hi if kind=='1' else PI.low()-s_hi*T_hi-dh
        if margin>0:
            n+=1;depth=max(depth,d);least=margin if least is None else min(least,margin)
        else:
            assert d<30,('first lobe failed',kind,coord,a,b,margin)
            m=(a+b)/2;stack.extend([(m,b,d+1),(a,m,d+1)])
    print('first positive lobe',kind,coord,'leaves/depth',n,depth,'margin floor*1e6',least*10**6//1,flush=True)

def strict_convexity(kind,coord,L,H,a,b):
    T=I.box(L,H);stack=[(a,b,0)];n=depth=0;least=None
    while stack:
        u,v,d=stack.pop();f,fa,faa=bundle(u,v,T,kind,coord)
        if faa.gt(0):
            n+=1;depth=max(depth,d);z=faa.low();least=z if least is None else min(least,z)
        else:
            assert d<25,('convexity failed',kind,coord,u,v,faa)
            m=(u+v)/2;stack.extend([(m,v,d+1),(u,m,d+1)])
    print('strict fixed-coordinate convexity',kind,coord,'leaves/depth',n,depth,'margin floor*1e6',least*10**6//1,flush=True)

def certify(case):
    kind,coord=case[:2];A,B,L,H,a,b=map(Q,case[2:]);assert a<A<B<b
    first_lobe(kind,coord,H)
    positivity(kind,coord,L,[(Q(1),Q(2))])
    f,_,_=bundle((A+B)/2,(A+B)/2,I.of(H),kind,coord)
    assert f.lt(0),('upper witness',case,f)
    print('upper witness',kind,coord,'negative margin floor*1e40',(-f.high())*10**40//1,flush=True)
    positivity(kind,coord,H,[(Q(1),a),(b,Q(2))])
    strict_convexity(kind,coord,L,H,a,b)
    _,da,_=bundle(A,A,I.box(L,H),kind,coord)
    _,db,_=bundle(B,B,I.box(L,H),kind,coord)
    assert da.lt(0) and db.gt(0),('minimizer bracket',kind,coord,da,db)
    print('UNIQUE GLOBAL MINIMUM',kind,coord,'alpha in',case[2:4],'minimum in',case[4:6], 'derivative margins',da,db,flush=True)

if __name__=='__main__':
    for i,c in enumerate(cases):
        if not sys.argv[1:] or str(i) in sys.argv[1:]:certify(c)
    print('PASS unique-global-minimum certificates',flush=True)
