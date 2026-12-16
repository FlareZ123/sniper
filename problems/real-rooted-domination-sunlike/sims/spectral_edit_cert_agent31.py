#!/usr/bin/env python3
"""Exact certificate for all-graph domination spectral edit stability."""
from fractions import Fraction as F
from spectral_gap_cert_agent31 import log_upper

X=F(11,20); C=F(229,100); LAM=F(123,1000); ETA=F(1,1000)
W=[F(1,2),F(1,2),F(29,100),F(1,40)]
T=X+2;Y=X+1;Q=X*X+3*X+1
R3=1+Y/Q**2;K=X*T**3/Q**2

def log_lower(z):return -log_upper(1/z)
CL,CU=log_lower(T*T/Q),log_upper(T*T/Q)
DL,DU=log_lower(1/K),log_upper(1/K)
RL,RU=log_lower(R3),log_upper(R3)

def lower(box):
    a,b,c,d=box
    assert b<=0 or a>=0
    k=LAM+(C if b<=0 else 0)
    m=(CU if b<=0 else CL)-LAM
    t0=min(max(-m/(2*k),a),b)
    base=k*t0*t0+m*t0-2*LAM+DL+(C-LAM)*c
    ds=[max((a-j)**2,(b-j)**2)+d for j in (0,1,2)]
    q=lambda x:x*x-3*x+1
    qq=[q(a),q(b)]
    if a<=F(3,2)<=b:qq.append(q(F(3,2)))
    re=max(abs(min(qq)-d),abs(max(qq)-c))
    im=d*max((2*a-3)**2,(2*b-3)**2)
    ds.append(re*re+im)
    s=(max((a+X)**2,(b+X)**2)+d)/X**2
    return base-log_upper(s)/2-sum(w*log_upper(z)/2 for w,z in zip(W,ds))

def verify():
    # Weighted private-leaf theorem at X: isolated, size-two and size-three
    # block ratios at least R3; size-two uses concavity of sqrt.
    assert K>=1 and Q>=T
    assert 2*X*Q*Q>=Y**3*T and 2*X*Q>=Y*Y
    # Energy/edit interface.
    assert C<=14*RL and 4*LAM>=3*RU and ETA>=RU/200
    # Tail: |z|=R>=20, base >= lambda R^2-R-2lambda-1;
    # log|1+z/X| <= log(1+R/X) <= 4+(R-20)/(20+X);
    # other log sum <= A log(R+3) <= A*(4+(R-20)/23).
    A=sum(W[:3])+2*W[3]
    assert 0<CL<=CU<1 and -1<DL and C-LAM>=LAM
    assert log_upper(1+20/X)<4 and log_upper(F(23))<4
    assert LAM*400-20-2*LAM-1-4*(1+A)>ETA
    assert 40*LAM-1-1/(20+X)-A/23>0
    # For v>=1 the derivative is positive by real auxiliary roots.
    assert C-LAM>(1+A)/2
    stack=[((F(j),F(j+1),F(0),F(1)),0) for j in range(-20,20)]
    accepted=split=depth=0
    while stack:
        box,dep=stack.pop()
        if lower(box)>=ETA:
            accepted+=1;depth=max(depth,dep);continue
        assert dep<40,(box,dep)
        a,b,c,d=box
        if b-a>=d-c:
            u=(a+b)/2;children=[(a,u,c,d),(u,b,c,d)]
        else:
            u=(c+d)/2;children=[(a,b,c,u),(a,b,u,d)]
        stack.extend((child,dep+1) for child in children);split+=1
    assert accepted==40+split
    print('PASS: spectral edit, accepted',accepted,'split',split,'max depth',depth,flush=True)
if __name__=='__main__':verify()
