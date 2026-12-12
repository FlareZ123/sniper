#!/usr/bin/env python3
"""Second Agent 1 exact certificate; imports the first checkpoint's proof arithmetic."""
from interleaved_agent1 import *

@lru_cache(maxsize=100000)
def pair_repair(M,e,w,q,l,A):
    if q<3 or l<q:return False
    f,j=F(l,q-1,l)
    Z=(M-l-2)*f-max(0,w-l-2)*(f-j)
    z=Z.numerator//Z.denominator
    return e+l+(z+1)//2<=A

@lru_cache(maxsize=100000)
def disjoint(M,e,l,A):
    D=A-e-l+1
    if D<1 or l<2:return False
    P=M-l
    if P<=2:return e+l<=A
    d=max(0,D+1-(l+1)//2)
    if d>P-1:return True
    for k in range(min(P,A-e-l)+1):
        if k==P:return True
        j=F(P-1,d,k)[1]
        Z=Q(P-k,P)*(P-2)*j
        z=Z.numerator//Z.denominator
        for h in range(A-e-l-k+1):
            if e+l+k+h+z<=A:return True
            V=P-k-h
            if V<=0:break
            c=min(V,max(0,d-(k+1)//2-h)+1)
            z=max(0,z-max(1,(c*((z+1)//2)+V-1)//V))
    return False

@lru_cache(maxsize=100000)
def nested(M,e,w,q,A):
    if paircase(M,e,w,q,A):return True
    if q<2:return False
    for l in range(q,M-1):
        if paircase(M,e,w,l,A):return True
        if disjoint(M,e,l,A):continue
        if q>=3 and pair_repair(M,e,w,q,l,A):continue
        return False
    return False

def anchor2(n,b,A):
    for s in range(b-3):
        if sequential(n,b,s)<=A or interleave(n,b,s,A) is not None:return True
        if s and paircase(n,0,0,s,A):return True
        if s==b-4:return False
        M=n-2-s;q=b-4-s;w=b-2-s
        if w>=2 and 2+(2*M)//w<=A:continue
        if not nested(M,2,w,q,A):return False
    return False

@lru_cache(maxsize=100000)
def gb(M,e,g,A):
    if g<4:return False
    return nested(M,e,0,g-2,A)

def gamma_split(n,b,A):
    return all(gb(n,0,t,A) or gb(n-t,t,b-t,A) for t in range(1,b+1))

@lru_cache(maxsize=100000)
def biased6(n,d,d2,D,A):
    a=d-2;b=d2-2;T=d+d2-2;U=n-T-1
    if U<0:return T<=A
    for p0 in range(10,21):
        p=Q(p0,20);q=1-p;fl=max(p*q,2*(p*q)**2)
        for k in range(min(n-T,A-T)+1):
            if n-T-k==0:return True
            r=k//2;s=k-r;mx=fl
            for i in range(a+1):
                for j in range(b+1):
                    for f in range(2):
                        h=i+j+f
                        if f==0 and (i==0 or j==0):continue
                        if h==0:continue
                        g=(p**i*q**j+q**i*p**j)/2/(2**f)
                        ell=max(0,D+1-h)
                        if ell>U:continue
                        mx=max(mx,g*Q(C(U-r,ell)+C(U-s,ell),C(U,ell)))
            if T+k+(n-T-k)*mx<A+1:return True
    return False

# Witnesses found by searching all L-1<=D<=floor((A-2)/2).
DS=[14,16,13,15,13,15,13,14,13,14,13,13,13,13,12,13,12,13,12,12,12,12,12,12,12,12,11,12,11,12]

def six2(n,D):
    A=(n-1)//2
    if not paircase(n-2,2,4,2,A) or not paircase(n,0,0,2,A):return False
    L=next(d for d in range(2,n) if dense(n,0,0,d,A))
    if D<max(2,L-1) or 2*D+2>A:return False
    for d in range(2,L):
        if not repair6(n,d,D,A,False):return False
        for d2 in range(d,D+1):
            if not (repair6(n,d+d2-2,D,A,True) or biased6(n,d,d2,D,A)):return False
    return True

def scan2(lo,hi):
    counts=[0]*6;bad=[];caps=[]
    for n in range(lo,hi+1):
        miss=[];cap=(n+2)//2
        for b in range(5,cap+1):
            if n>=SMALL.get(b,10**6):counts[0]+=1;continue
            if b==6 and n>=85:counts[1]+=1;continue
            A=3*(n-1)//b;a=sequential(n,b,0)
            if a<b:cap=b-1;break
            if a<=A:counts[2]+=1;continue
            if interleave(n,b,0,A) is not None:counts[3]+=1;continue
            if gamma_split(n,b,A):counts[4]+=1;continue
            if anchor2(n,b,A):counts[5]+=1;continue
            miss.append(b)
        caps.append(cap)
        if miss:bad.append((n,miss))
        print(n,cap,miss,flush=True)
    print('counts inherited,b6,sequential,interleaved,gamma,anchor:',counts)
    print('UNRESOLVED b>=5',bad)
    print('cap range',min(caps),max(caps))
    return bad

if __name__=='__main__':
    assert len(DS)==30
    for n,D in enumerate(DS,85):
        assert six2(n,D),(n,D)
        print('b6',n,D,'PASS',flush=True)
    print('PASS b6 85..114',flush=True)
    assert not scan2(85,144)
    print('PASS b>=5 at all orders 85..144; combine b4 n>=91 and checkpoint 145')
