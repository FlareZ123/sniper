#!/usr/bin/env python3
"""Integer-only sufficient certificate for strict stabilization localization.

Run from this directory. The imported lattice routine is the pinned
first-move-certificate-agent28.py in the same directory. Exit-zero rows
certify the strict global tail; failed rows make no mathematical claim.
"""
import sys
import importlib.util
from pathlib import Path
from math import gcd

_spec=importlib.util.spec_from_file_location("first_move",Path(__file__).with_name("first-move-certificate-agent28.py"))
_mod=importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_mod)
lattice,ceil=_mod.lattice,_mod.ceil

def certify(k):
    assert k>=6
    P=lambda b:b**k-1
    p2,p3,p5=P(2),P(3),P(5)
    Q=2**k;B=3**k;D0=gcd(p2,p3);D=gcd(D0,p5);d=D0//D
    a,b,c=p2//D,p3//D,p5//D
    l,w,h,y=lattice(a//d,b//d,c)
    e1=(b//d*l-c*y)//(a//d);e2=(c*h-b//d*w)//(a//d)
    assert e1>0 and e2>=0
    W=(d-1)*p5+max((l-1)*p3+(h-y-1)*d*p5,(l-w-1)*p3+(h-1)*d*p5)
    C=d-1+max(l-1+d*(h-y-1),l-w-1+d*(h-1))
    bk=5;gg=D;Wres=Cres=0;pivots=[]
    while gg!=1:
        bk+=1;v=P(bk);new=gcd(gg,v)
        if new<gg:
            m=gg//new;Wres+=(m-1)*v;Cres+=m-1;pivots.append((bk,m));gg=new
    assert bk<=max(5,k+1) and Cres<=D-1
    H0=ceil(13**k,2**k);cut=Wres+H0;A=(16*k)**k
    assert cut<=A
    assert H0<=P(7)
    L=0;wit=[]
    def add(s,ell):
        nonlocal L,wit
        if s<cut and s<P(7) and ell>L:L=ell;wit=[s]
    if Q*D0<p3 and Q*p2<P(4):add(Q*p2,Q)
    def forced(x,t):
        if t<0:return
        if y==0 and e1<=t:return
        if x>=w and e2<=t:return
        if e1+e2<=t or B<=t:return
        assert 0<=x<l and 0<=t<=Q
        add(x*p3+t*p2,x+t)
    if w:forced(w-1,Q)
    if e2:forced(l-1,min(Q,e2-1))
    assert L>0
    rho=D*ceil(7**k,4**k*D)
    u_num=2*k+1;u_den=k
    top=ceil((3*u_num)**k,(2*u_den)**k*p2)
    greedy=max(top,ceil(4**k,3**k))
    cap=min(rho-greedy,(rho*Q)//B-1)
    assert cap>=1
    # Continued-fraction convergents of 3^k/2^k, each supplying a circular mesh.
    candidates=[];r,s=B,Q;pm2,pm1=0,1;qm2,qm1=1,0
    while s:
        q,r2=divmod(r,s)
        num=q*pm1+pm2;den=q*qm1+qm2
        if den>cap:break
        delta=abs(den*B-num*Q)
        delta=min(delta%Q,(-delta)%Q)
        if delta:
            J=den*(Q//delta)
            if J<=cap:candidates.append((delta,J,den))
        pm2,pm1=pm1,num;qm2,qm1=qm1,den;r,s=s,r2
    assert candidates
    options=[(W,C,'canonical')]
    if w:
        n=(l-1)//w
        options.append((W+n*e2*p2,w-1+d-1+d*(h-1+n*h),'v2'))
    tail=max(10*k*(2*k).bit_length(),6*k*k+10*k)
    best=None
    # z>=H0 and T<=9k; V/z<=9k*rho/u^k.
    for delta,J,den in candidates:
        for WW,CC,tag in options:
            if (WW+p2*J*B)*u_num**k+H0*9*k*rho*u_den**k>H0*u_num**k:continue
            U=Cres+CC+9*k*rho+delta+tail
            if best is None or U<best[0]:best=(U,delta,J,tag)
    assert best is not None, 'reserve threshold'
    assert best[0]<L, ('length margin',best[0],L)
    bmax=bk if bk>=6 else 6
    while (bmax+1)**k<=cut:bmax+=1
    while bmax**k>cut:bmax-=1
    return {'k':k,'D':D,'bk':bk,'cut':cut,'bmax':bmax,'U':best[0],'L':L,'delta':best[1],'J':best[2],'rep':best[3],'pivots':pivots,'Wres':Wres,'Cres':Cres}

if __name__=='__main__':
    if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(0)
    a=int(sys.argv[1]) if len(sys.argv)>1 else 47;b=int(sys.argv[2]) if len(sys.argv)>2 else a
    fails=[];minpass=None;maxfail=None
    for k in range(a,b+1):
        try:
            o=certify(k)
            if minpass is None:minpass=k
            print(k,o['D'],o['bk'],o['bmax'],o['L'],o['U'],o['rep'],flush=True)
        except AssertionError as e:
            fails.append(k);maxfail=k
            print('FAIL',k,e,file=sys.stderr,flush=True)
    print('passed',b-a+1-len(fails),'failed',len(fails),'first_pass',minpass,'last_fail',maxfail,file=sys.stderr)
