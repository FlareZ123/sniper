#!/usr/bin/env python3
"""Exact finite remainders for thin-order singleton exclusion (n<P^2).
No group or target enumeration. Uses only integer arithmetic.
"""
from math import isqrt

LIMIT=4999

def prime(q):
    return q>=2 and all(q%d for d in range(2,isqrt(q)+1))

def omega(d):
    ans=0
    for p in range(3,isqrt(d)+1,2):
        if d%p==0:
            ans+=1
            while d%p==0: d//=p
    return ans+(d>1)

def row(n):
    a=[1]
    for i in range(1,n//2+1): a.append(a[-1]*(n-i+1)//i)
    return a

def binom(a,n,k):
    return 0 if k<0 or k>n else a[min(k,n-k)]

def non_elementary():
    count=0
    for p in range(23,127,2):
        if not prime(p): continue
        for q in range(5,isqrt(p)+1,2):
            if not prime(q) or q*q>=p: continue
            n=p*q*q
            M=n//q
            for k in range(7*p+1,(n-3)//2+1):
                ell,r=divmod(k,q)
                a=r+1
                count+=1
                assert (M-2)*(a*(a-1)*(M-1-ell)+(q-a)*(q-a-1)*ell)!=2*q*(q-1)*ell*(M-1-ell), (p,q,k)
    assert count==30295
    print('non-elementary scalar sizes',count,'PASS')

def margins():
    profiles=sizes=absolute=contrast=0
    failures=[]
    for q in range(7,LIMIT//3+1,2):
        if not prime(q): continue
        N=q
        while 3*N<=LIMIT:
            for D in range(3,min(q//2,LIMIT//N)+1,2):
                H=D*N
                M=H//q
                profiles+=1
                mdelta=3*(D-1)*2**(omega(D)-1)
                b,r3,rq,r3q=row(H-2),row(H//3),row(M),row(H//(3*q))
                rd,re,rqm1,rqm2=row(N-1),row(N//q-1),row(M-1),row(M-2)
                for s in range(7,(H-1)//2+1):
                    sizes+=1
                    B=binom(b,H-2,s-1)
                    U3=binom(r3,H//3,s//3)
                    Uq=binom(rq,M,s//q)
                    U3q=binom(r3q,H//(3*q),s//(3*q))
                    E=2*D*D*U3+(N-1)*Uq+6*D*D*N*U3q
                    j,h=divmod(s,q)
                    ue=binom(re,N//q-1,s//(D*q))
                    L=-h*binom(rqm1,M-1,j)+(q-1)*binom(rqm2,M-2,j-1)
                    T1=4*(q-1)*ue*ue*mdelta*mdelta
                    T2=(q*q//4)*L*L
                    T3=binom(rd,N-1,s//D)+(N-1)*ue if L==0 else 0
                    T=max(T1,T2,T3)
                    if T<H+1: absolute+=1
                    elif B>E*T: contrast+=1
                    else: failures.append((H,D,q,N,s,T))
            N*=q
    assert (profiles,sizes,absolute,contrast,len(failures))==(1206,1560303,6,1560287,10)
    print('contrast profiles',sizes,'absolute',absolute,'strict contrast',contrast,'remainder',len(failures))
    return failures

def exact(failures):
    count=0
    for H,D,q,N,s,T in failures:
        for p in range(H+1,T+1):
            if not prime(p): continue
            M=p*H//q
            for a in range(2,q-1):
                if a*(q-a)%(D*D): continue
                count+=1
                A=2*q*(q-1)
                B=-(q-1)*((q+2*a)*M-4*a)
                C=a*(a-1)*(M-1)*(M-2)
                disc=B*B-4*A*C
                if disc<0: continue
                d=isqrt(disc)
                if d*d!=disc: continue
                for num in {-B-d,-B+d}:
                    if num%(2*A): continue
                    ell=num//(2*A)
                    k=q*ell+a-1
                    if k//p!=s or not 7*p<k<=(p*H-3)//2 or (k+1)%D or (k+1)%p==0: continue
                    raise AssertionError((H,D,q,N,s,p,a,ell,k))
    assert count==2300
    print('quadratic reconstructions',count,'PASS')

if __name__=='__main__':
    non_elementary()
    exact(margins())
