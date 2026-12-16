#!/usr/bin/env python3
"""Independent exact integer diagnostics for the weighted-triangle proof."""
from math import gcd, comb
from random import Random

def triangle(e,k,J):
    z=[0]*e
    for i in range(1,k+1):
        if gcd(i,e)!=1: continue
        ii=pow(i,-1,e)
        for j in range(k-i+1): z[(J-j)*ii%e]+=1
    return z

def check_periodization():
    rng=Random(43);n=0;layers=0
    for e in range(3,60,2):
        phi=sum(gcd(i,e)==1 for i in range(e))
        for _ in range(30):
            k=rng.randrange(1,5*e);J=rng.randrange(e);m=2*(k//e)+rng.randrange(3,12)
            L,t=divmod(k,e)
            P=triangle(e,t,J);V=triangle(e,e-2-t,e-1-J)
            U=triangle(e,k,J)
            assert U==[phi*L*(L+1)//2+(L+1)*a-L*b for a,b in zip(P,V)]
            n+=1
            W=[0]*e
            for s in range(L+1):
                Z=triangle(e,k-s*e,J)
                for i,z in enumerate(Z): W[i]+=(-1)**s*comb(m,s)*z
            B=(-1)**L*comb(m-2,L);C=(-1)**L*(comb(m-2,L-1) if L else 0)
            assert len({w-B*a-C*b for w,a,b in zip(W,P,V)})==1
            layers+=1
    return n,layers

def check_fibers():
    n=0
    for q,a in [(3,2),(3,3),(3,4),(5,2),(5,3),(7,2),(11,2)]:
        d=q**(a-1);e=q*d;phi=d-d//q
        for u in range(1,q+1):
            t=d*u-1
            for v in range(q):
                J=d*v+(d-1)//2;P=triangle(e,t,J);V=triangle(e,e-2-t,e-1-J)
                for l in range(d):
                    assert 2*sum(P[l::d])==phi*u*u
                    assert 2*sum(V[l::d])==phi*(q-u)**2
                assert P[0]+P[1]==(phi*u if v<u else 0)
                assert V[0]+V[1]==(0 if v<u else phi*(q-u))
                n+=1
    return n

def check_weight_gap():
    n=0
    for p in (13,17,31,43,101,211,521):
        for d in (3,5,7,9,11,25):
            q=next(j for j in range(3,d+1,2) if d%j==0)
            for L in range(2,min((p-1)//2,12)+1):
                B=comb(p-2,L);C=comb(p-2,L-1);s=(-1)**L
                assert (B-s*(L+1))%p==0 and (C+s*L)%p==0
                A=(B-s*(L+1))//p;F=(C+s*L)//p
                for u in range(1,q+1):
                    k=d*(q*L+u)-1
                    assert p*L*d*(A*u-F*(q-u))==C*(p*d*u-(k+1))-s*L*(k+1)
                    n+=1
    return n

if __name__=='__main__':
    a,b=check_periodization()
    print('periodization',a,'weighted all-layer identities',b,'prime-power lift profiles',check_fibers(),'top integral-weight balances',check_weight_gap())
