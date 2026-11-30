#!/usr/bin/env python3
"""Exact finite residual checks for the all-t>=4 Wilson-deficit theorem."""
from fractions import Fraction as F
from math import comb

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def degree(n,k,t):
    return sum(C(k,s)*C(n-k,k-s) for s in range(t))

def weights(n,k,t,majorant=False):
    a=[F(0)]*t
    for u in range(t-1,-1,-1):
        b=C(n-k-t+u,k-t)
        assert b>0
        z=sum(a[s]*C(k-u,s-u)*C(n-k-t+u,k-t-s+u)
              for s in range(u+1,t))
        a[u]=(1+z if majorant else 1-z)/b if isinstance(z,F) else F(1+z if majorant else 1-z,b)
    return a

def spectrum(n,k,t):
    return [sum((-1)**(j-u)*C(j,u)*sum(C(k-u,s-u)*C(n-k-j+u,k-j-s+u)
            for s in range(u,t)) for u in range(j+1)) for j in range(k+1)]

def exceptional(m,t):
    k=m+t-1
    n=(t+1)*m
    beta=C(2*m,m)//2
    orders=0;worst=F(0)
    while True:
        N=C(n,k); alpha=C(n-t,m-1)
        d=degree(n,k,t)
        if 2*d>N:
            return orders,worst
        lam=spectrum(n,k,t); assert lam[0]==d
        g=d-max(lam[1:]);M=N-alpha
        if 2*d-2>=M and 3*g*(N-3)>=N*M:
            q=2
        else:
            lo,hi=2,N//2
            assert g*hi*(N-hi)>=N*M
            while lo<hi:
                q=(lo+hi)//2
                if g*q*(N-q)>=N*M:hi=q
                else:lo=q+1
            q=lo
            assert g*q*(N-q)>=N*M
        L=q-1;eps=max([F(0)]+weights(n,k,t))
        deficit=beta*L*(L-1)*eps/(1+(L-1)*eps)
        assert deficit<1,(t,m,n,q,deficit)
        orders+=1;worst=max(worst,deficit);n+=1

def main():
    # Elementary numerical comparisons in the unbounded-region proof.
    assert 47**7*8<40**7*27
    assert 20**7<2**32
    assert 396**103*8**50<293**103*15**50
    assert 64*500*504**3*15**500<16**500
    assert 501*505**3*15<500*504**3*16
    assert 80*200*205**6*3**200<4**200
    assert 201*206**6*3<200*205**6*4
    bad=[]
    for t in range(4,8):
        start=t*(t-2);end=500 if t==4 else 200
        failed=[]
        for m in range(start,end):
            k=m+t-1;n=(t+1)*m
            N=C(n,k);d=degree(n,k,t);beta=C(2*m,m)//2
            assert n>=3*k and k>=2*(t-1) and d>=10
            if 2*d>N:continue
            val=16*beta*F(N,d)**2*max(weights(n,k,t,True))
            if val>=1:failed.append(m)
        print("t",t,"finite m",end-start,"exceptions",failed)
        bad.extend((t,m) for m in failed)
    assert bad==[(4,m) for m in range(11,16)]
    for t,m in bad:
        orders,worst=exceptional(m,t)
        assert worst<F(1,200)
        print("exception passed",t,m,"orders",orders,"max deficit",float(worst))
    print("ALL EXACT RESIDUAL CHECKS PASSED")

if __name__=="__main__":
    main()
