#!/usr/bin/env python3
"""Exact independent checks of singleton-padding polynomials and classifications."""
import math
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache

def bc(n,k):return math.comb(n,k) if 0<=k<=n else 0
def falling(x,h):return math.prod(x-i for i in range(h))
def parts(n,lo=1):
    if n==0:
        yield ()
    else:
        for i in range(lo,n+1):
            for p in parts(n-i,i):
                yield (i,)+p

@lru_cache(None)
def profile_C(profile):
    p={(0,0):1}
    for a in profile:
        q=defaultdict(int)
        for (d0,h0),c0 in p.items():
            for d in range(a):
                for h in range(d//2+1):
                    q[d0+d,h0+h]+=c0*bc(a,d+1)*bc(d-h,h)
        p=dict(q)
    return p

def padding_residue(profile,s,D):
    coeff=profile_C(profile)
    if D<0 or D>sum(a-1 for a in profile):return Fraction(0)
    assert s>=2
    J=s+D-1
    val=Fraction(0)
    for h in range(D//2+1):
        den=2**h*math.prod(D-(0 if D%2 else 1)-2*j for j in range(h))
        rr=Fraction(falling(J+1,h),den)
        if not D%2:rr*=Fraction(s-1+h,s-1)
        val+=(-1)**h*coeff.get((D,h),0)*rr
    return val

@lru_cache(None)
def profile_dist(profile):
    p=[1]
    for a in profile:
        q=[0]*(len(p)+a-1)
        for i,x in enumerate(p):
            for j in range(a):q[i+j]+=x
        p=q
    return p

def source_residue(profile,s,D):
    J=s+D-1;N=sum(a-1 for a in profile)
    counts=profile_dist(profile)
    return sum((-1)**m*bc(J+s+m-1,s+m)*bc(N-m,D-m)*
               sum(c*bc(q,m) for q,c in enumerate(counts)) for m in range(D+1))

def one_three_zero(b,s,D):
    if not (2<=D<=b+2 and s>=max(2,b+1)):return False
    u=b-D+2
    A=4*D*(D-1)+6*u*D+3*u*(u-1)
    if D%2:return A==2*(D+s)*(D-1)
    return 2*D*s*(s+D)==A*(s-1)

def residue2(a,b,J):
    r=J-1;k=a+b
    return (-1)**r*bc(k,J+1)-sum((-1)**t*math.comb(r,t)*
        (bc(b,t+2)*bc(a,r-t)+bc(a,t+2)*bc(b,r-t)) for t in range(r+1))

def check():
    count=zcount=ratio_count=0
    for N in range(1,13):
        for pp in parts(N):
            profile=tuple(p+1 for p in pp)
            A=sum(a*a for a in profile); L=sum(profile); rlen=len(profile)
            cap=sum((a-1)//2 for a in profile)
            C=profile_C(profile)
            for D in range(N+1):
                H=min(D//2,cap)
                assert all(C.get((D,h),0)>0 for h in range(H+1))
                assert all(C.get((D,h),0)==0 for h in range(H+1,D//2+1))
                for h in range(H):
                    assert (D-2*h)*C[D,h] <= Fraction(A)*(Fraction(N,2)+L+Fraction(rlen*(rlen-1),8))*C[D,h+1]
                    ratio_count+=1
                for s in range(max(2,len(profile)),21):
                    x=padding_residue(profile,s,D);y=source_residue(profile,s,D)
                    assert (x==0)==(y==0),(profile,s,D,x,y)
                    count+=1;zcount+=int(x==0)
    assert (count,zcount,ratio_count)==(47622,89,5820)
    print("source",count,"zeros",zcount,"ratios",ratio_count)
    count1=0
    for b in range(25):
        profile=(2,)*b+(3,)
        for s in range(max(2,b+1),80):
            for D in range(2,b+3):
                assert one_three_zero(b,s,D)==(padding_residue(profile,s,D)==0),(b,s,D)
                count1+=1
    assert count1==20474
    print("one 3",count1)
    count2=0
    for k in range(4,151):
        for J in range(3,k):
            for a in range(2,min(k//2,3)+1):
                got=residue2(a,k-a,J)==0
                expected=(4*k==J*(J+1)+4+2*(-1)**(J-1)) if a==2 else (k in (9,10) and J==5)
                assert got==expected,(a,k,J)
                count2+=1
    assert count2==21753
    print("two parts",count2)

if __name__=="__main__":check()
