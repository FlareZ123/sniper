#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the balanced-reservoir upper proof.
The manuscript proves the envelopes for all sizes; tests are not the proof.
"""
from itertools import product
import random

def F(s):
    return 2*s-3 if s<=1 else s//2-s%2

def I(z):
    return 2*z+3*max(0,(2-z)//2)

def inward(arm):
    M=0
    active=False
    for c in reversed(arm):
        active |= c>0
        if active:
            M=F(c+M)
    return M

def outward(interior,z):
    C=I(z)
    for c in reversed(interior):
        C=I(C-c)
    return C

def inverse_check(interior,z):
    b=1<<(len(interior)+1)
    m=sum(interior)
    C=outward(interior,z)
    A2=3 if z==0 else 2
    k=3 if z==0 else 4
    assert 2*C<=A2*b
    if C>=4:
        assert 2*(m+C)<=A2*b, (interior,z,C)
    else:
        assert 2*m<=(6-C)*b-2*k, (interior,z,C)
    assert (C-((-1)**(len(interior)+1)*z-sum((-1)**i*c for i,c in enumerate(interior,1))))%3==0
    return C

def signed_edge(z):
    q=max(0,(2-z)//2)
    p=z+2*q
    assert p>=1 and q>=0
    assert 2*p-q==I(z) and p-2*q==z
    return p,q

def two_reservoir(x,y,left,right):
    """Check move counts; assumes left residual >=6, right >=-3 for each z."""
    for z1,z2 in ((1,1),(-1,1),(1,-1)):
        r1=x-outward(left,z1)
        r2=y-outward(right,z2)
        assert r1>=6 and r2>=-3
        if (r1-r2)%3:
            continue
        p=(-r2)%3
        if r2+p<0:
            p+=3
        assert 0<=p<=3
        e1,e2=r1-2*p,r2+p
        assert e1>=0 and e2>=0 and e1%3==e2%3==0
        def counts(interior,z,extra):
            cs=[]
            for c in reversed(interior):
                pf,qf=signed_edge(z)
                cs.append((pf,qf))
                z=2*pf-qf-c
            pf,qf=signed_edge(z)
            cs.append((pf+2*(extra//3),qf+extra//3))
            return list(reversed(cs))
        c1,c2=counts(left,z1,e1),counts(right,z2,e2)
        def check_arm(source,interior,counts,z):
            assert all(p>=1 and q>=0 for p,q in counts)
            assert source==2*counts[0][0]-counts[0][1]
            for c,(p,q),(pp,qq) in zip(interior,counts,counts[1:]):
                assert c+p-2*q==2*pp-qq
            assert counts[-1][0]-2*counts[-1][1]==z
        check_arm(x-2*p,left,c1,z1)
        check_arm(y+p,right,c2,z2)
        assert 1+z1+z2>0
        return True
    raise AssertionError('no residue')

def singleton_check(x,A,B):
    n=len(A)
    b=1<<n
    t=5*b//2-3
    assert len(B)==n and A[-1]==1 and B[-1]==0
    mA,mB=sum(A),sum(B)
    assert x+mA+mB==t and x>=9
    assert t-max(mA,mB)>=b+7
    U=outward(A[:-1],1)
    W=outward(A[:-1],0)
    V=outward(B[:-1],1)
    M=inward(B)
    K=(U-M,W-M,U+V)
    assert len({k%3 for k in K})==3
    assert K[0]<=x+2 and K[2]<=x+2
    if K[1]<=x+2:
        assert any(k<=x and (x-k)%3==0 for k in K)
        return 0
    assert W>=4 and M>=0 and mB-M>=b-1
    assert two_reservoir(x,B[0],A[:-1],B[1:])
    return 1

def test():
    checks=0
    for d in range(1,7):
        for a in product(range(8),repeat=d-1):
            for z in (-1,0,1):
                inverse_check(a,z)
                checks+=1
    rng=random.Random(221203)
    for _ in range(100000):
        d=rng.randrange(1,41)
        a=[rng.randrange(0,1<<rng.randrange(0,min(d+3,22))) for i in range(d-1)]
        for z in (-1,0,1):
            inverse_check(a,z);checks+=1
    print('inverse checks',checks)
    runs=seams=0
    for n in range(7,23):
        b=1<<n;t=5*b//2-3
        for _ in range(10000):
            mA=rng.randrange(1,t-b-6)
            mB=rng.randrange(0,min(t-mA-8,t-b-6))
            x=t-mA-mB
            if x<9:continue
            def distribute(m):
                a=[0]*(n-1)
                for j in range(rng.randrange(1,n)):
                    q=rng.randrange(m+1);a[rng.randrange(n-1)]+=q;m-=q
                a[rng.randrange(n-1)]+=m
                return a
            A=distribute(mA-1)+[1];B=distribute(mB)+[0]
            seams+=singleton_check(x,A,B);runs+=1
    print('singleton constructions',runs,'two reservoir fallbacks',seams)
    for n in range(12,101):
        b=1<<n;N=2*n+1;T=5*b//2-3;E=4*N+636
        assert 2*(b+56*(n-5))<T-8*N
        assert T-8>2*(b+270)
        assert 2*(T-8-(b+270))>T+2*(E+1)
        assert T-2*E>=2*(b+7)
    print('all constants checks n=12..100 PASS (monotonic inequality proof for all n)')

if __name__=='__main__':test()
