#!/usr/bin/env python3
"""A49 full-spectrum restriction upper count.
Uses A132 exact rank-update multiplicities and nilpotent/Hermitian counts.
The simultaneous border theorem bounds every OTHER nonbinary primary's
Jordan-chain count by p=max(1,kcap); rank-j corrections raise it by at most j.
"""
from functools import lru_cache as cache
from spectral132 import (nilmax,hermmax,allsub,hermiso,other_block as old_other_block,
                         invbound as old_invbound,rankmap,sp_order,orth_order,lag)

@cache(None)
def other_block(b,p):
    if p>=b//2:return old_other_block(b)
    ans=0
    for e in range(3,b+1):
        if b%e:continue
        d=b//e
        # Nonself pair: one primary has F_(2^e)-dimension d.
        val=allsub(2**e,d) if p>=d else max((nilmax(2**e,d,a) for a in range(1,min(p,d)+1)),default=0)
        ans=max(ans,val)
        if e%2==0:
            # Self pair: Hermitian field F_(2^e), dimension 2d.
            q=2**(e//2)
            val=hermiso(q,2*d,d) if p>=2*d else max((hermmax(q,2*d,a) for a in range(1,min(p,2*d)+1)),default=0)
            ans=max(ans,val)
    return ans

@cache(None)
def other_bound(b,p):
    if b==0:return 1
    return max((other_block(j,p)*other_bound(b-j,p) for j in range(3,b+1)),default=0)

@cache(None)
def invbound(n,a,k,p):
    if min(a,k)<0 or a+k>n:return 0
    if p>=n//2:return old_invbound(n,a,k)
    best=0
    for b0 in (range(a,n-k+1) if a else (0,)):
        B0=nilmax(2,b0,a)
        if not B0:continue
        for b2 in (range(k+k%2,n-b0+1,2) if k else (0,)):
            B2=hermmax(2,b2,k)
            if B2:
                best=max(best,B0*B2*other_bound(n-b0-b2,p))
    return best

@cache(None)
def rowmax(n,a,klo,khi,p):
    return max((invbound(n,a,k,p) for k in range(klo,min(n-a,khi)+1)),default=0)

@cache(None)
def rectmax(n,alo,ahi,klo,khi,p):
    return max((rowmax(n,a,klo,khi,p) for a in range(alo,min(n-klo,ahi)+1)),default=0)

@cache(None)
def correction(n,a,k,j,p):
    if not j:return invbound(n,a,k,p)
    if a+k>n:return 0
    ans=0
    for u in range(min(a,j)+1):
        ru=rankmap(2,a,j,u)
        for v in range(u,min(a,j)+1):
            uv=ru*rankmap(2,a,j,v)*(1 if u==v else 2)
            for w in range(min(k,j)+1):
                ans+=uv*rankmap(4,k,j,w)*rectmax(n,a-u,min(n,a+j-u-v),k-w,k+j-2*w,p+j)
    num=ans<<(2*(n-a-k)*j);den=1<<(n*j)
    return num//(den*orth_order(j))+(num//(den*sp_order(j)) if j%2==0 else 0)

@cache(None)
def restrict(n,a,k,cap,p):
    if a+k>n:return 0
    if cap==0:return invbound(n,a,k,p)
    if cap>=n:return lag(n)
    return min(lag(n),restrict(n,a,k,cap-1,p)+correction(n,a,k,cap,p))

@cache(None)
def signed_bound(n,d,g,lo,hi,kcap=2):
    """kcap=max(0,l-c-H); H counts gains nontrivial at EVERY nonbinary root.
    Unlike the quadratic cap, the other-primary cap allows one newly
    introduced Jordan chain during a regular border.
    """
    c=2*n-d;cap=c+g-1
    if c<0 or cap<0 or lo>hi:return 0
    p=max(1,kcap)
    return max((restrict(n,a,k,cap,p)
                for a in range(max(0,lo-c),min(n,max(1,hi))+1)
                for k in range(min(kcap,n-a)+1)),default=0)
