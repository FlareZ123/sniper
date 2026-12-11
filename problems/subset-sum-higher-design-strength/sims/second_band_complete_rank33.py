#!/usr/bin/env python3
"""Exact finite remainders for second-band complete active-rank reduction."""
from math import isqrt


def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def U(p,s):return s*(s+1)//2-sum(s-i+1 for i in range(p,s+1,p))

def mass(p,k,D,J,l):
    return sum(max(0,(k-i-(J-i*l)%D)//D+1) for i in range(1,k+1) if i%p)


def rank2():
    n=ng=surv=0
    for p in range(5,73,2):
        if not prime(p):continue
        for r in range(1,p):
            if r*(r+1)>=4*p:continue
            k=2*p+r
            for N in range(3,p+4,2):
                if N%p==0:continue
                M=U(p,p+r)-(p*N-1)//2*U(p,r)
                if M<=0:continue
                for D in range(3,N+1,2):
                    if N%D:continue
                    n+=1
                    C=p*M
                    lo=sum((k-i+1)//D for i in range(1,k+1) if i%p)
                    hi=sum((k-i+D)//D for i in range(1,k+1) if i%p)
                    if not lo<=C<=hi:continue
                    for J in range(D):
                        ng+=1
                        if all(mass(p,k,D,J,l)==C for l in range(2,D)):
                            surv+=1
                            print('survivor',p,r,N,D,J,M,C)
    assert surv==0
    print('elementary rank2: N,D profiles',n,'target profiles',ng,'survivors',surv)


def zero_nonzero_quotient():
    n=0
    for p in (7,11,13,17,19):
        for r in range(1,p+1):
            k=2*p+r
            for T in range(p):
                n+=1
                assert any(sum(max(0,(k-i-(T-i*x)%p)//p+1) for i in range(5,k+1,5))%p
                           for x in range(p)),(p,r,T)
    print('zero-complementary-direction nonzero quotient:',n,'scalar profiles, survivors 0')


def zero_zero_quotient():
    n=0
    for p in range(7,101,2):
        if not prime(p):continue
        for r in range(1,p):
            if r*(r+1)>=4*p:continue
            k=2*p+r
            for N in range(5,p+4,2):
                if N%p==0:continue
                M=U(p,p+r)-(p*N-1)//2*U(p,r)
                if M<=0:continue
                for q in range(5,p,2):
                    if N%q or not prime(q):continue
                    n+=1
                    S=sum(k+1-i for i in range(q,k+1,q))
                    assert S!=p*M,(p,r,N,q,M,S)
    print('zero-complementary-direction zero quotient:',n,'scalar profiles, survivors 0')


if __name__=='__main__':
    rank2()
    zero_nonzero_quotient()
    zero_zero_quotient()
