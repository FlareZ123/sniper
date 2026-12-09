"""Fixed-tail partial fractions, exact all-r cutoff, and excess census."""
from fractions import Fraction as Q
from collections import defaultdict, Counter
from functools import cache
from math import comb, factorial, prod
import sys

@cache
def poles(mu):
    if not mu: return {(-1,1):Q(1)}
    E=sum(mu); m=Counter(mu); T=defaultdict(Q)
    if m[1]:
        prev=list(mu);prev.remove(1)
        for (j,k),c in poles(tuple(prev)).items(): T[j,k+1]+=j*k*c
    for b in sorted(m):
        if b==1:continue
        prev=list(mu);prev.remove(b);prev.append(b-1);prev.sort()
        for (j,k),c in poles(tuple(prev)).items():T[j,k]+=(m[b-1]+1)*c
    q=E-1
    if q:
        U=defaultdict(Q)
        for (j,k),c in T.items():
            if not c:continue
            assert j!=q
            for h in range(k):U[j,k-h]+=c*Q(j,j-q)*Q(-q,j-q)**h
            U[q,1]+=c*Q(q,q-j)**k
        T=U
    result={jk:c for jk,c in T.items() if c}
    M=len(mu)
    lead=Q((-1)**M*factorial(M),prod(factorial(n)*factorial(b)**n for b,n in m.items()))
    assert result[-1,M+1]==lead
    assert all(k<=M+1 if j==-1 else k<=M if j==1 else 2<=j<=E-1 and k<=E-j for j,k in result)
    return result

def value(T,r):return sum(c*comb(r+k-1,k-1)*j**r for (j,k),c in T.items())

def threshold(T):
    j,k=max(T,key=lambda jk:(abs(jk[0]),jk[1]))
    L=abs(T[j,k]);q=abs(j)
    others=[(abs(h),ell,abs(c)) for (h,ell),c in T.items() if (h,ell)!=(j,k)]
    def good(R):
        if any(h*(R+ell)>q*(R+k) for h,ell,c in others):return False
        return sum(c*comb(R+ell-1,ell-1)*Q(h,q)**R for h,ell,c in others)<L*comb(R+k-1,k-1)
    if good(0):return 0
    hi=1
    while not good(hi):hi*=2
    lo=0
    while lo+1<hi:
        mid=(lo+hi)//2
        if good(mid):hi=mid
        else:lo=mid
    return hi

def parts(n,m=1):
    if n==0:yield ()
    else:
        for b in range(m,n+1):
            for tail in parts(n-b,b):yield (b,)+tail

@cache
def direct(r,mu):
    if r<0:return 0
    if not mu:return (-1)**r
    E=sum(mu);m=Counter(mu);v=(E-1)*direct(r-1,mu)
    for b in sorted(m):
        prev=list(mu);prev.remove(b)
        if b==1:v+=(r+1)*direct(r+1,tuple(prev))
        else:
            prev.append(b-1);prev.sort()
            v+=(m[b-1]+1)*direct(r,tuple(prev))
    return v

if __name__=="__main__":
    N=int(sys.argv[1]) if len(sys.argv)>1 else 18
    all_count=all_test=checks=0
    for e in range(10):
        for mu in parts(e):
            T=poles(mu)
            for r in range(13):
                assert value(T,r)==direct(r,mu);checks+=1
    print("PASS independent recurrence",checks)
    for e in range(N+1):
        count=test=0;maxR=0;zeros=[]
        for mu in parts(e):
            T=poles(mu);R=threshold(T);count+=1;test+=R;maxR=max(maxR,R)
            for r in range(R):
                v=value(T,r);assert v.denominator==1
                if not v: zeros.append((r,tuple(b+1 for b in mu)))
        all_count+=count;all_test+=test
        if e<=18:
            expected={3:[(3,(2,3))],5:[(0,(2,5))],10:[(0,(2,4,7))],12:[(0,(5,9))]}
            assert zeros==expected.get(e,[])
        print(e,count,test,maxR,zeros,flush=True)
    print("PASS",all_count,all_test)
