#!/usr/bin/env python3
"""Characteristic-free five-component layer formula; exact finite comparisons."""
from functools import lru_cache
from block_layers_agent4 import bounded, partitions, layer, full_image, defect
@lru_cache(None)
def b(d):
    if any(x<0 for x in d):return 0
    a={0:1}
    for z in d:
        q={}
        for h,v in a.items():
            for i in range(min(h,z)+1):
                k=h+z-2*i;q[k]=q.get(k,0)+v
        a=q
    return a.get(0,0)
def s(m,r,extra=()):
    if r<0 or any(x<0 for x in m):return 0
    return sum(b(tuple(2*(x-y) for x,y in zip(m,a))+extra) for a in bounded(m,r))
def layer5(m,r):
    assert len(m)==5 and all(x>=1 for x in m) and r>=0 and (sum(m)-r)%2==0
    n=tuple(x-1 for x in m)
    nplus=[tuple(x+(i==j) for j,x in enumerate(n)) for i in range(5)]
    jpart=sum(b((r,)+x)**2 for x in nplus)-b((r,)+n+(1,))**2
    rhopart=s(m,r)-sum(s(x,r-1) for x in nplus)+s(n,r-1,(2,))+s(n,r-2)
    return jpart+rhopart
if __name__=='__main__':
    cnt=0
    for k in range(5,13):
        for m in partitions(k):
            if len(m)!=5:continue
            rs=[layer5(m,k-2*j) for j in range(k//2+1)]
            assert all(x>=0 for x in rs)
            assert sum(rs)==full_image(m)-defect(m),(m,rs,full_image(m)-defect(m))
            if k<=10:
                assert rs==[layer(m,j) for j in range(k//2+1)],(m,rs)
            cnt+=1
    print('PASS five-component formula',cnt)
