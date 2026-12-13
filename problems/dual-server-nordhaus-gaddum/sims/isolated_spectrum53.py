#!/usr/bin/env python3
"""Exact rational sufficient conditions for isolated-vertex product exclusions.

K has m vertices and every t-subset has a common open neighbor. A is the
claimed upper bound on its dual-server number. A returned spectrum is an
unexcluded numerical possibility, not a graph or counterexample.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def miss(n,d,k):
    if k==0:return F(1)
    if n<k or d>n:raise ValueError((n,d,k))
    return F(C(n-d,k),C(n,k))
@lru_cache(None)
def joint(n,d,r,s):return miss(n,d,r)+miss(n,d,s)-miss(n,d,r+s)

def global_test(m,A,d):
    for z in range(2,min(m,A)+1):
        r=z//2;s=z-r
        if m==z or z+(m-z)*joint(m-1,d,r,s)<A+1:return True
    return False

def ordinary_half(m,t,A):
    # gamma(complement K)>=t+1; gamma<= (m+#isolates)/2.
    return A>=2 and 2*(t+1)-m>=2

@lru_cache(None)
def local_test(m,t,A,d,k,L,M):
    # Reference P size k, T=C(P) size L; all vertices outside P see >=M T.
    if L<2 or M<1 or L+k>m:return True # infeasible spectrum
    if M>=L:return True
    # Robust pair/color sampling or ordinary repair.
    def expmiss(q,z):
        return (m-L-k)*miss(L,M,q)+(L-z)*miss(L-1,M,q) if L>z else (m-L-k)*miss(L,M,q)
    def expunion(r,s):
        z=r+s
        return (m-L-k)*joint(L,M,r,s)+((L-z)*joint(L-1,M,r,s) if L>z else 0)
    # Strictly decreasing spectrum gives lower lambda_h (known d,L,M).
    def low(h):
        if h==1:return d
        v=max(0,t-h+1)
        if h<=k:v=max(v,L+k-h)
        if h<=k+1:v=max(v,M+k+1-h)
        return v
    def cap(opposite):
        return max([0]+[h for h in range(1,t+1) if low(h)>opposite])
    for z in range(2,min(L,A)+1):
        for r in range(1,z//2+1):
            s=z-r
            if z+expunion(r,s)<A+1:return True
            B=A-z
            if B<=0:continue
            X,Y=expmiss(r,z),expmiss(s,z)
            # Repair red then blue, with p and q extra seeds; all initial red
            # deficits in p chunks of size cap(s), blue in q chunks cap(r+p).
            # Reverse order handled by swapping X,Y and r,s.
            for xx,yy,rr,ss in ((X,Y,r,s),(Y,X,s,r)):
                for p in range(B+1):
                    q=B-p
                    h=p*cap(ss);j=q*cap(rr+p)
                    if xx/(h+1)+yy/(j+1)<1:return True
    # T monochromatic total dominating; blue on residual ordinary domination.
    x=m-L
    if L<A and x:
        dr=max(0,d-L)
        if dr>=1 and L+x//2<=A:return True
        for s in range(1,min(x,A-L)+1):
            if s==x or L+s+(x-s)*miss(x-1,dr,s)<A+1:return True
        # First choose blue s, then repair all deficient whites in chunks.
        for s in range(1,min(x,A-L)+1):
            if s==x:return True
            B=A-L-s
            h=B*cap(L)
            if (x-s)*miss(x-1,dr,s)<h+1:return True
    return False

def pair_common_white(m,d):
    # T=N(v), |T|=d, dominates all vertices by pair-common property.
    # Every isolate of K-T has all T neighbors. A maximum matching in
    # the nonisolated part F gives one white per matching edge; the unmatched
    # vertices form an independent set. If nu<=d-2 then at most nu unmatched
    # vertices have <=1 T-neighbor (otherwise greedily match nu+1 of them).
    # The remaining unmatched see both colors in T with probability >=p2.
    x=m-d;values=[];p=d//2;q=d-p
    for i in range(1,x+1):
        y=x-i
        if y==1:continue # a nonisolated graph cannot have order one
        if y==0:values.append(i);continue
        for nu in range(1,y//2+1):
            high=max(0,y-3*nu) if nu<=d-2 else 0
            gain=(2*p*q*high+d*(d-1)-1)//(d*(d-1))
            values.append(max((y+1)//2,i+nu+gain))
    return min(values)


def residual(m,t,A):
    if A>=m or ordinary_half(m,t,A):return []
    bad=[]
    for d in range(t,m):
        if global_test(m,A,d) or (t>=2 and pair_common_white(m,d)>=m-A):continue
        @lru_cache(None)
        def path(k,L):
            if k==t:return (L,)
            for M in range(t-k,L):
                if local_test(m,t,A,d,k,L,M):continue
                q=path(k+1,M)
                if q is not None:return (L,)+q
            return None
        q=path(1,d)
        if q is not None:bad.append(q)
    return bad

def cones(n,P):
    # Inclusion-minimal threshold pairs oriented both ways. r>=2, <=n;
    # y<=3 covered by trivial bound and r=n -> complement r=2.
    out=[]
    for b in range(4,n+1):
        a=max(b,P//b+1)
        if a>n:continue
        if not any(x<=a and y<=b for x,y in out):out.append((a,b))
    return sorted(set(out+[(b,a) for a,b in out]))

if __name__=='__main__':
 import sys,time
 lo=int(sys.argv[1]) if len(sys.argv)>1 else 16;hi=int(sys.argv[2]) if len(sys.argv)>2 else lo
 for n in range(lo,hi+1):
    t0=time.time();P=3*(n-1);bad=[];yes=[]
    for a,b in cones(n,P):
        r=residual(n-1,b-2,a-2)
        if r:bad.append((a,b,len(r),r[:3]))
        else:yes.append((a,b))
    print(n,'closed',yes,'residual',bad,'secs',round(time.time()-t0,3),flush=True)
