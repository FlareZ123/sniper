#!/usr/bin/env python3
"""Exact scalar / prime-matrix regression, not an exhaustive R(D) census."""
from math import comb, isqrt

def primes_to(n):
    a=bytearray(b'\x01')*(n+1)
    a[:2]=b'\0\0'
    for p in range(2,isqrt(n)+1):
        if a[p]:
            a[p*p:n+1:p]=b'\0'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if a[p]]

PRIMES=primes_to(200000)

def factors(n):
    assert n < PRIMES[-1]**2, 'factorization cutoff insufficient'
    d={}
    for p in PRIMES:
        if p*p>n:
            break
        if n%p==0:
            e=0
            while n%p==0:
                n//=p
                e+=1
            d[p]=e
    if n>1:
        d[n]=1
    return d

def leg(a,p):
    z=pow(a%p,(p-1)//2,p)
    assert z in (1,p-1)
    return int(z==p-1)

def rank(rows):
    basis={}
    for r in rows:
        while r:
            k=r.bit_length()-1
            if k in basis:
                r^=basis[k]
            else:
                basis[k]=r
                break
    return len(basis)

def check(a,b):
    x,y=2*a+5,2*b+5
    D=comb(a+4,4)+comb(b+4,4)
    M=12*D+1
    L=32*M-25
    assert (x*x-5)**2+(y*y-5)**2==32*M
    assert (x*x+y*y-5)**2-2*(x*y)**2==L
    assert (x*(y*y-5))**2==(-x*x)*((x*x)**2-10*x*x-L)
    for sign in (-1,1):
        X=2*(x+sign*y)**2
        Y=4*(x+sign*y)*(x*x+sign*x*y+y*y-5)
        assert Y*Y==X*(X*X-20*X+128*M)
    fm,fl=factors(M),factors(L)
    assert set(fm)&set(fl)<= {5}
    delta=int(5 in fm)
    assert delta==int(5 in fl)
    if delta:
        assert fm[5]==fl[5]==2 and M//25%5==L//25%5==1
    for p,e in fm.items():
        if p!=5 and p%4==3:
            assert e%2==0 and not leg(5,p)
    for q,e in fl.items():
        if q!=5 and q%8 in (3,5):
            assert e%2==0 and not leg(5,q)
    I=[p for p,e in fm.items() if p!=5 and p%4==1 and (e%2 or not leg(5,p))]
    J=[q for q,e in fl.items() if q!=5 and q%8 in (1,7) and (e%2 or not leg(5,q))]
    K=[sum(leg(q,p)<<k for k,q in enumerate(J)) for p in I]
    KT=[sum(leg(p,q)<<k for k,p in enumerate(I)) for q in J]
    for h,p in enumerate(I):
        for k,q in enumerate(J):
            assert ((K[h]>>k)&1)==((KT[k]>>h)&1)
    m=sum((fm[p]%2)<<k for k,p in enumerate(I))
    l=sum((fl[q]%2)<<k for k,q in enumerate(J))
    assert all((z&l).bit_count()%2==0 for z in K)
    assert all((z&m).bit_count()%2==0 for z in KT)
    Kp=[z|((leg(5,q)<<len(I)) if delta else 0) for z,q in zip(KT,J)]
    rK=rank(K)
    assert rank(KT)==rK
    U=len(I)+len(J)+delta-rK-rank(Kp)
    assert U>=1+(isqrt(M)**2!=M)
    return D,M,L,I,J,K,U,delta

def main():
    for a,b,k in [(1,0,1),(5,4,2),(27,26,3),(81,17,4)]:
        D,M,L,I,J,K,U,d=check(a,b)
        assert not d and all(e==1 for e in factors(M).values()) and all(e==1 for e in factors(L).values())
        assert len(I)==len(J)==k and rank(K)==k-1 and U==2
        print("frozen",a,b,D,M,L,I,J,K,"rank=2")
    n=0
    for a in range(151):
        for b in range(a+1):
            check(a,b)
            n+=1
    # Finite scalar check of the prime-five nonsquare discriminant.
    assert not any((u*u+2*u-1)%5==0 for u in range(5))
    print("PASS",n,"represented-pair scalar and residue-matrix checks; no census of multiplicity")

if __name__=="__main__":
    main()
