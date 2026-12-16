#!/usr/bin/env python3
"""Exact certificate for the Agent 1 bounds. No external dependencies.
Inherits Director's closed-coverage lower bound and A2's effective thresholds.
Run in the directory containing director_closed_coverage_certificate.py.
"""
from functools import lru_cache
from fractions import Fraction as Q
from director_closed_coverage_certificate import C, lower as orig_lower, SMALL
import sys

@lru_cache(maxsize=500000)
def lower(M,x,b,o,s):
    d=orig_lower(M,x,b,o)
    if d>x or s<=o:return d
    if x==1:return 1
    z=(s-o)*C(x,2)
    if (M-x)*C(x,2)+x*C(x-1,2)<z:return x+1
    lo,hi=max(d,2),x
    while lo<hi:
        m=(lo+hi)//2
        if (M-x)*C(m,2)+x*C(m-1,2)>=z:hi=m
        else:lo=m+1
    return lo

@lru_cache(maxsize=500000)
def advance(M,c,b,o,s,first):
    c=min(M,c)
    if c<=0:return 0
    if first:
        d=lower(M,M,b,o,s)
        return -1 if d>M else M-d
    z=0
    for x in range(c,0,-1):
        if x-1<=z:break
        d=lower(M,x,b,o,s)
        if d<=x:z=max(z,x-d)
    return z

@lru_cache(maxsize=100000)
def greedy(n,b,o,s):
    cap=n-o
    for r in range(n-o+1):
        M=n-o-r;cap=min(M,cap)
        if cap<=0:return r
        cap=advance(M,cap,b,o,s,r==0)
        if cap<0:return -1
    raise AssertionError((n,b,o,s))

@lru_cache(maxsize=100000)
def sequential(n,b,s):
    r=greedy(n,b,0,s)
    if r<0:return -1
    return max((i+j for i in range(1,r+1) if (j:=greedy(n,b,i,s))>=0),default=-1)

def insert(front,x,y):
    if any(a<=x and b<=y for a,b in front):return
    front[:]=[(a,b) for a,b in front if not (x<=a and y<=b)]
    front.append((x,y))

@lru_cache(maxsize=100000)
def interleave(n,b,s,A):
    level={(0,0):[(n,n)]}
    for k in range(min(n,A)+1):
        nex={};M=n-k
        for (r,o),front in level.items():
            for x,y in front:
                if (x==0 and y==0 and r and o) or M==0:return k
                if k==A:continue
                if x:
                    z=advance(M,x,b,o,s,r==0)
                    if z<0:return -1
                    key=(r+1,o);a=z;c=min(y,M-1)
                    if key[0]>key[1]:key=key[::-1];a,c=c,a
                    insert(nex.setdefault(key,[]),a,c)
                if y:
                    z=advance(M,y,b,r,s,o==0)
                    if z<0:return -1
                    key=(r,o+1);a=min(x,M-1);c=z
                    if key[0]>key[1]:key=key[::-1];a,c=c,a
                    insert(nex.setdefault(key,[]),a,c)
        level=nex
    return None

@lru_cache(maxsize=500000)
def F(M,d,k):
    r=k//2;s=k-r;den=C(M,d);assert den>0
    z=C(M-r,d)+C(M-s,d)
    return Q(z-C(M-k,d),den),Q(z,2*den)

def dense(M,e,w,d,A):
    for k in range(2,min(M-1,A-e)+1):
        f,g=F(M-1,d,k)
        if e+k+(M-k)*(f-Q(w,M)*(f-g))<A+1:return True
    return False

def low(M,e,w,d,q,A):
    for k in range(2,min(d,A-e)+1):
        f,g=F(d,q,k);outside=M-d-1
        a=outside*f;so=f-g
        if d>k:
            h,j=F(d-1,q,k);a+=(d-k)*h
            si=Q(d-k,d)*(h-j)
        else:si=Q(0)
        z=max(0,w-1)
        if si<=so:x=min(z,d);y=z-x
        else:y=min(z,outside);x=z-y
        assert 0<=x<=d and 0<=y<=outside
        if e+k+a-x*si-y*so<A+1:return True
    return False

@lru_cache(maxsize=400000)
def hybrid(M,e,d,q,A):
    if q<2 or d>A-e:return False
    D=A-e-d+q
    if D<d:return False
    U=M-d-2
    if U<0:return True
    if q+1>d:return False
    fl=F(d,q+1,d)[0]
    for k in range(min(U+1,A-e-d)+1):
        if U+1-k==0:return True
        r=d//2;s=d-r;x=k//2;y=k-x;mx=fl
        for h in range(q,d+1):
            j=max(0,D+1-h)
            if j>U:continue
            a=Q(C(d-r,h),C(d,h))*Q(C(U-x,j),C(U,j))
            z=Q(C(d-s,h),C(d,h))*Q(C(U-y,j),C(U,j))
            mx=max(mx,a+z)
        if e+d+k+(U+1-k)*mx<A+1:return True
    return False

@lru_cache(maxsize=100000)
def paircase(M,e,w,q,A):
    if q>M-2:return True
    assert q>=1 and 0<=w<=M
    lo,hi=q+1,M-1
    if not dense(M,e,w,hi,A):return False
    while lo<hi:
        m=(lo+hi)//2
        if dense(M,e,w,m,A):hi=m
        else:lo=m+1
    return all(low(M,e,w,d,q,A) or hybrid(M,e,d,q,A) for d in range(q+1,lo))

def anchor(n,b,A):
    for s in range(b-3):
        if sequential(n,b,s)<=A:return True
        if s and paircase(n,0,0,s,A):return True
        if s==b-4:return False
        M=n-2-s;q=b-4-s;w=b-2-s
        if w>=2 and 2+(2*M)//w<=A:continue
        if not paircase(M,2,w,q,A):return False
    return False

def repair6(n,T,D,A,forced):
    U=n-T-1
    if U<0:return T<=A
    fl=Q(1,4) if forced else (F(T,3,T)[0] if T>=3 else Q(0))
    for k in range(min(n-T,A-T)+1):
        if n-T-k==0:return True
        r=k//2;s=k-r;mx=fl
        for h in range(1,T+1):
            j=max(0,D+1-h)
            if j>U:continue
            g=Q(1,2**h) if forced else F(T,h,T)[1]
            mx=max(mx,g*Q(C(U-r,j)+C(U-s,j),C(U,j)))
        if T+k+(n-T-k)*mx<A+1:return True
    return False

def six(n):
    A=(n-1)//2
    if not paircase(n-2,2,4,2,A):return False
    if not paircase(n,0,0,2,A):return False
    D=(3*(A+1)-n-1)//4
    if D<2:return False
    L=next(d for d in range(2,n) if dense(n,0,0,d,A))
    if D<L-1:return False
    for d in range(2,L):
        if not repair6(n,d,D,A,False):return False
        if not all(repair6(n,T,D,A,True) for T in range(d,min(n,d+D-2)+1)):return False
    return True

def scan(lo,hi):
    unresolved=[];caps=[];counts=[0]*5
    for n in range(lo,hi+1):
        bad=[];cap=(n+2)//2
        for b in range(4,cap+1):
            if n>=SMALL.get(b,10**6):counts[0]+=1;continue
            if b==6 and n>=115 and six(n):counts[1]+=1;continue
            a=sequential(n,b,0)
            if a<b:cap=b-1;break
            A=3*(n-1)//b
            if a<=A:counts[2]+=1;continue
            if interleave(n,b,0,A) is not None:counts[3]+=1;continue
            if b>=5 and anchor(n,b,A):counts[4]+=1;continue
            bad.append(b)
        caps.append(cap)
        if bad:unresolved.append((n,bad))
        print(n,cap,bad,flush=True)
    print('counts inherited,b6,sequential,interleaved,anchor:',counts)
    print('UNRESOLVED',unresolved)
    print('cap range',min(caps),max(caps))
    return unresolved

if __name__=='__main__':
    assert all(six(n) for n in range(115,161))
    print('PASS b6 115..160',flush=True)
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 145
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 225
    assert not scan(lo,hi)
    print('PASS sharp maximum 3(n-1) for every n in requested interval')
