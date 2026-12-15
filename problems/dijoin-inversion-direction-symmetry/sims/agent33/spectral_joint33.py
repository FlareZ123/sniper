#!/usr/bin/env python3
"""A49 full-spectrum restriction bound with A33 joint higher-primary maps.
Drop-in signed_bound for run_marked_spectral49.py --full-spectrum.
Place this file and spectral_tail33.py alongside spectral_full49.py or on
PYTHONPATH; the original A132 and A49 dependencies remain unchanged.
"""
from functools import lru_cache as cache
from spectral_full49 import invbound,rectmax,rankmap,sp_order,orth_order,lag
from spectral_tail33 import weighted_tail

@cache(None)
def correction(n,a,k,j,p):
    if not j:return invbound(n,a,k,p)
    if a+k>n:return 0
    b=n-a-k;ans=0
    for u in range(min(a,j)+1):
        ru=rankmap(2,a,j,u)
        for v in range(u,min(a,j)+1):
            uv=ru*rankmap(2,a,j,v)*(1 if u==v else 2)
            for w in range(min(k,j)+1):
                values=[rectmax(n,a-u,min(n,a+j-u-v),k-w,k+j-2*w,j+t)
                        for t in range(p+1)]
                # A larger-cap upper bound is also valid for smaller caps.
                # Suffix minima make the array monotone without weakening it.
                for t in range(len(values)-2,-1,-1):
                    values[t]=min(values[t],values[t+1])
                ans+=uv*rankmap(4,k,j,w)*weighted_tail(b,j,p,values)
    den=1<<(n*j)
    return ans//(den*orth_order(j))+(ans//(den*sp_order(j)) if j%2==0 else 0)

@cache(None)
def restrict(n,a,k,cap,p):
    if a+k>n:return 0
    if cap==0:return invbound(n,a,k,p)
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
