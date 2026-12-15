#!/usr/bin/env python3
"""Joint finite-inventory, max-excess, total-excess correction bound."""
from functools import lru_cache as cache
from spectral132 import rankmap,sp_order,orth_order,lag
from spectral_inventory33 import invbound,rectmax
from spectral_profiles33 import profile_table,profile_masses
from spectral_joint33 import correction as previous_correction

@cache(None)
def correction(n,a,k,j,p):
    if not j:return invbound(n,a,k,p,0,0)
    if a+k>n:return 0
    if p>2:return previous_correction(n,a,k,j,p)
    b=n-a-k;T=1<<(2*b*j)
    profiles=profile_table(n,j,p)[b]
    masses=[tuple(profile_masses(x,T)) for x in profiles]
    grid={(M,E) for row in masses for M,E,v in row if v}
    values={cell:0 for cell in grid}
    for u in range(min(a,j)+1):
        ru=rankmap(2,a,j,u)
        for v in range(u,min(a,j)+1):
            uv=ru*rankmap(2,a,j,v)*(1 if u==v else 2)
            for w in range(min(k,j)+1):
                uvw=uv*rankmap(4,k,j,w)
                alo=a-u;ahi=min(n,a+j-u-v)
                klo=k-w;khi=k+j-2*w
                for M,E in grid:
                    values[M,E]+=uvw*rectmax(n,alo,ahi,klo,khi,j,M,E)
    ans=max(sum(v*values[M,E] for M,E,v in row if v) for row in masses)
    den=1<<(n*j)
    return min(previous_correction(n,a,k,j,p),
               ans//(den*orth_order(j))+(ans//(den*sp_order(j)) if j%2==0 else 0))

@cache(None)
def restrict(n,a,k,cap,p):
    if a+k>n:return 0
    if cap==0:return invbound(n,a,k,p,0,0)
    if cap>=n:return lag(n)
    return min(lag(n),restrict(n,a,k,cap-1,p)+correction(n,a,k,cap,p))

@cache(None)
def signed_bound(n,d,g,lo,hi,kcap=2):
    c=2*n-d;cap=c+g-1
    if c<0 or cap<0 or lo>hi:return 0
    p=max(1,kcap)
    return max((restrict(n,a,k,cap,p)
                for a in range(max(0,lo-c),min(n,max(1,hi))+1)
                for k in range(min(kcap,n-a)+1)),default=0)
