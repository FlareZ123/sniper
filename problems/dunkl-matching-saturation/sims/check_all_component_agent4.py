#!/usr/bin/env python3
"""Characteristic-free common-support layer dimensions via two EN resolutions."""
from functools import lru_cache
from itertools import combinations
from block_layers_agent4 import partitions, full_image, defect, layer
from check_five_component_agent4 import b,s,layer5
@lru_cache(None)
def layer_all(m,r):
    k=sum(m);c=len(m)
    assert c>=4 and all(x>0 for x in m) and 0<=r<=k and (k-r)%2==0
    if r==0:return b(m)**2
    kernel=0;ideal=0
    for p in range(c-3):
        sign=(-1)**p
        for I in combinations(range(c),4+p):
            v=tuple(x-(i in I) for i,x in enumerate(m))
            kernel+=sign*sum(b((r,)+v+(p-2*a,))**2 for a in range(p//2+1))
            ideal+=sign*sum(s(v,r-1-q,(2*(p-q-2*h),)) for q in range(p+1) for h in range((p-q)//2+1))
    return kernel+s(m,r)-ideal
if __name__=='__main__':
    cnt=0;layers=0
    for k in range(1,14):
        for m in partitions(k):
            if len(m)<4:continue
            rs=[layer_all(m,k-2*j) for j in range(k//2+1)]
            assert all(x>=0 for x in rs),(m,rs)
            assert sum(rs)==full_image(m)-defect(m),(m,rs,full_image(m)-defect(m))
            if len(m)==5:
                assert rs==[layer5(m,k-2*j) for j in range(k//2+1)]
            if k<=9:
                assert rs==[layer(m,j) for j in range(k//2+1)],(m,rs)
            cnt+=1;layers+=len(rs)
        print(k,'PASS cumulative',cnt,layers,flush=True)
    print('PASS all-component formula',cnt,layers)
