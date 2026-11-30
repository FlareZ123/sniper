#!/usr/bin/env python3
"""Exact certificates for the finite t=2,3 gaps in generalized Kneser gonality.
No floating point or external optimizer. See recursive-rounding-agent10.md.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, lcm, ceil


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


@lru_cache(None)
def eigen(n, k, j, s):
    return sum((-1)**(j-u)*C(j,u)*C(k-u,s-u)*C(n-k-j+u,k-j-s+u)
               for u in range(min(s,j)+1))


@lru_cache(None)
def support(n,k,d):
    """Lower bound on support of nonzero real degree <=d slice function."""
    k=min(k,n-k)
    if d==0:
        return C(n,k)
    if d>=k:
        return 1
    S=support(n-2,k-1,d-1)
    ans=C(n,k)
    for c in range(1,n):
        r=n-c
        q,rem=divmod(n,c)
        B=(n*n-q*c*c-rem*rem)//2
        active=(B*S+k*(n-k)-1)//(k*(n-k))
        if r<d:
            symmetric=min(C(c,k-u) for u in range(max(0,k-c),min(k,r)+1))
        elif c>=d:
            symmetric=sum(C(r-d,u)*min(C(c,k-u-i) for i in range(d+1))
                          for u in range(r-d+1))
        else:
            symmetric=0
        ans=min(ans,max(S,active,symmetric))
    return ans


@lru_cache(None)
def kernel(n,k,D):
    N=C(n,k)
    vals=[]
    for s in range(k+1):
        ds=C(k,s)*C(n-k,k-s)
        w=abs(sum((C(n,j)-C(n,j-1))*eigen(n,k,j,s) for j in range(D+1)))
        vals.append((Q(w,N*ds),ds))
    return sorted(vals,reverse=True)


def projection_bound(n,k,D,size):
    size=min(C(n,k),size)
    z=Q(0)
    for w,count in kernel(n,k,D):
        b=min(size,count)
        z+=w*b
        size-=b
        if size==0:
            break
    return z


SCALE=10**6


def roundup(x):
    return Q(ceil(x*SCALE),SCALE)


def variance_factor(v):
    """Upper bound on (variance+N*dist(mean,Z)^2)/variance."""
    if v>=Q(1,4):
        return Q(2)
    lo,hi=0,SCALE//2
    while lo<hi:
        x=(lo+hi)//2
        if x*(SCALE-x)>=v*SCALE*SCALE:
            hi=x
        else:
            lo=x+1
    return Q(SCALE,SCALE-lo)


def round_integer(n,k,D,Z):
    """Return c certifying a degree-D integer approximation with error <=c Z'.
    Uniformly for all integer f whose degree-D projection error Z' is <= Z.
    None if the sufficient recursive test cannot prove a rounding.
    """
    N=C(n,k)
    if D==0:
        return roundup(variance_factor(Z/N))
    c=round_integer(n-2,k-1,D-1,2*Z)
    if c is None:
        return None
    # Minimum support of either type of triangle discrepancy.
    tri=min(support(n-3,k-1,D-1),support(n-3,k-2,D-1))
    if 18*(c-1)*Z>=tri:
        return None
    A=1+(c-1)*Q(k*(n-k+1),n)
    K=roundup(A*variance_factor(A*Z/N))
    # Any intermediate bound is valid; stopping after 50 is not an assumption.
    for _ in range(50):
        b=projection_bound(n,k,D,int(K*Z))
        if b>=1:
            break
        K2=roundup(1/(1-b))
        if K2>=K:
            break
        K=K2
    return K


def check(t,m,n):
    k=m+t-1
    N=C(n,k)
    alpha=C(n-t,m-1)
    M=N-alpha
    beta=C(2*m,m)//2
    ds=[C(k,s)*C(n-k,k-s) for s in range(t)]
    degree=sum(ds)
    if 2*degree>N:
        return 'majority'
    spec=[sum(eigen(n,k,j,s) for s in range(t)) for j in range(k+1)]
    assert spec[0]==degree
    gap=degree-max(spec[1:])
    if 2*degree-2>=M and 3*gap*(N-3)>=N*M:
        return 'edge'
    lo,hi=2,N//2
    assert gap*hi*(N-hi)>=N*M
    while lo<hi:
        mid=(lo+hi)//2
        if gap*mid*(N-mid)>=N*M:
            hi=mid
        else:
            lo=mid+1
    L=lo-1
    assert gap*(L+1)*(N-L-1)>=N*M
    a=[Q(0)]*t
    for u in range(t-1,-1,-1):
        a[u]=(Q(1)-sum(a[s]*C(k-u,s-u)*C(n-k-t+u,m-1-s+u)
                       for s in range(u+1,t)))/C(n-k-t+u,m-1)
    eps=max(a)
    assert eps>0
    E=beta*L*(L-1)*eps
    if t==2 and n==3*m and L>=6*k:
        # Rank-sensitive improvement, proved in the manuscript.
        assert a[0]<0
        E=min(E,Q(beta*L*L,3)*eps)
    wspec=[1+sum(a[s]*eigen(n,k,j,s) for s in range(t)) for j in range(k+1)]
    assert wspec[0]==Q(N,alpha) and min(wspec)>=0
    if E<1:
        return 'deficit'
    for D in (t,t+1,t+2):
        g=min(wspec[D+1:])
        if g<=0:
            continue
        Z=E/g
        c=round_integer(n,k,D,Z)
        if c is None:
            continue
        err=c*Z
        if err>=support(n,k,2*D):
            continue
        denominator=lcm(*(Q(C(k,j),C(n,j)).denominator for j in range(1,D+1)))
        if (E+err)*denominator>=N:
            continue
        # Any edge type surviving in H must include a nonnegative a_s.
        T=[]
        for s in range(t):
            if a[s]<0:
                continue
            v=support(n-k,k-s,D)
            if s:
                v=min(C(k,s)*v,support(n-k,k-s,D-1))
            T.append(v)
        assert T
        if L+err>=min(T) or (L+err)*eps>=1:
            continue
        return 'round-'+str(D)
    raise AssertionError(('unclosed',t,m,n))


def main():
    total={}
    for t,ms in ((2,range(11,43)),(3,range(11,20))):
        for m in ms:
            n=(t+1)*m
            while True:
                flag=check(t,m,n)
                total[flag]=total.get(flag,0)+1
                if flag=='majority':
                    break
                n+=1
            print('PASS',t,m,'first degree majority',n,flush=True)
    print('All exact finite checks passed:',dict(sorted(total.items())))


if __name__=='__main__':
    main()
