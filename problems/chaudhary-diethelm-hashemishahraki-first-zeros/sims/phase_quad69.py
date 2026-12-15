#!/usr/bin/env python3
"""Exact dyadic rational enclosures for double-zero branches at (2,3,2*pi*n)."""
from rigorous_ml69 import I,Q,PI,log
from cdh69 import gpsi
from math import factorial
import sys

def derivatives(n):
    assert n>=1
    T=2*n*PI
    X=T*T
    lt=log(T)
    psi2=gpsi(Q(2))[1]
    psi1_1=PI**2/6
    K=max(60,16*n+40)
    assert T.low()>1 and T.high()<K
    p=X
    H=Q(0);H2=Q(0);j=0
    B,A,Bt,At,BB,AB,AA=(I.of(0) for _ in range(7))
    for k in range(K):
        z=2*k+3
        while j<z-1:
            j+=1;H+=Q(1,j);H2+=Q(1,j*j)
        psi=psi2+H-1
        tp=psi1_1-H2
        w=lt-psi
        v=p/factorial(z-1)
        if k%2:v=-v
        db=v*w
        dbt=v*((z-1)*w+1)/T
        dbb=v*(w*w-tp)
        B+=db;A+=k*db;Bt+=dbt;At+=k*dbt;BB+=dbb;AB+=k*dbb;AA+=k*k*dbb
        p*=X
    # For k>=K, log T in [0,k], psi(z) in [0,2*k+3]<3*k,
    # so |w|<3*k, 0<psi1(z)<1. Each of the seven factors
    # has absolute value <10*k^4: e.g. k^2*(w^2+psi1)<10*k^4.
    # Since T>1, |k*((2*k+2)*w+1)/T|<10*k^4 as well.
    z=2*K+3
    ratio=Q(K+1,K)**4*X.high()/(z*(z+1))
    assert ratio<Q(1,2)
    tail=(20*K**4*p/factorial(z-1)).sym()
    B,A,Bt,At,BB,AB,AA=(u+tail for u in (B,A,Bt,At,BB,AB,AA))
    assert B.gt(0)
    c=-A/B
    v=At+c*Bt
    h2=AA+2*c*AB+c*c*BB
    q=(v*v-h2)/(2*B)
    return B,c,v,q,h2

def fmt(x,k=25):
    s=10**k
    return x.low()*s//1,-((-x.high()*s)//1),s
if __name__=='__main__':
    for n in range(1,16):
        D,c,v,q,h2=derivatives(n)
        assert D.gt(0) and v.lt(0) and q.gt(0)
        print(n, 'D',fmt(D),'c',fmt(c),'v',fmt(v),'q',fmt(q),'h2',fmt(h2,8),flush=True)
    print('PASS dyadic interval enclosures',flush=True)
