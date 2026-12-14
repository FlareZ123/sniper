#!/usr/bin/env python3
"""Exact symmetric-graph fibers of common-kernel symplectic reduction."""
from functools import lru_cache as cache
from tight import G,Q,SG,L
from common_reduce6 import all_lag_cap,all_lag_joint
from joint_fast6 import interval_cap,joint_interval

@cache(None)
def sym_counts(p):
    """All symmetric p-by-p matrices, by nullity, via exact bordering."""
    a=[1]
    for m in range(p):
        b=[0]*(m+2)
        for z,c in enumerate(a):
            f=1<<(m-z)
            b[z]+=c*f;b[z+1]+=c*f
            if z:b[z-1]+=2*c*((1<<m)-f)
        a=b
    assert sum(a)==SG(p)
    return tuple(a)

@cache(None)
def graph_fiber(n,s,c,j,l):
    """# graphs K with dim(K cap C)=j, fixed reduced Lagrangian of
    vertical intersection dimension l; c=dim(C cap original vertical).
    """
    N=n-s;p=s-c;q=c;k=j+l
    if not (0<=c<=s<=n and 0<=j<=p and 0<=l<=N and k<=p):return 0
    return sym_counts(p)[k]*Q(k,l)*(1<<(N*(p-k)+l*(2*N-l+1)//2+q*(n-q)+q*(q+1)//2))

@cache(None)
def graph_reduce(n,d,r,g,a,s,joint=True):
    if n<0 or not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    m=(d-r)//2;z=a-s
    if not 0<=s<=min(a,r) or not 0<=z<=m:return 0
    if s==0:return min(interval_cap(n,d,r,g,a,a),joint_interval(n,d,r,g,a,s)) if joint else interval_cap(n,d,r,g,a,a)
    N=n-s;dd=d-s;rr=r-s
    states=[]
    for j in range(s+1):
        gg=g+2*j-s
        if 2*N-dd+gg-1<0:continue
        total=all_lag_joint(N,dd,rr,gg,z) if joint else all_lag_cap(N,dd,rr,gg,z,z)
        if not total:continue
        graph=interval_cap(N,dd,rr,gg,z,z)
        if joint and graph:graph=min(graph,joint_interval(N,dd,rr,gg,z,0))
        caps=[min(graph,total)]+[G(N,l)*SG(N-l) for l in range(1,N+1)]
        states.append((j,total,caps))
    best=0
    for c in range(s+1):
        ans=0
        for j,total,caps in states:
            if j>s-c:continue
            remaining=total
            for f,capacity in sorted(((graph_fiber(n,s,c,j,l),v) for l,v in enumerate(caps)),reverse=True):
                if not f or not remaining:break
                used=min(remaining,capacity);ans+=used*f;remaining-=used
        best=max(best,ans)
    return min(SG(n),best)

if __name__=='__main__':
    import time
    for p in [(44,47,41,2,40,36),(44,47,39,2,41,38),(44,49,39,2,39,34),(44,51,37,2,39,33),(45,49,41,2,39,35),(45,51,39,2,39,33),(44,53,35,2,37,31),(44,55,33,2,36,29),(46,77,7,2,13,6)]:
        t=time.monotonic();j=joint_interval(*p);v=graph_reduce(*p);print(p,'joint',j.bit_length(),'graph reduction',v.bit_length(),'ratio',v/j if j else 0,'sec',time.monotonic()-t,flush=True)
