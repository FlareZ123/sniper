"""Polynomial-state exact transfer for fixed parent depth."""
from fractions import Fraction as F
from functools import lru_cache
from staircase_corner53 import count, parts, size, transfer

def early(h,u):
    full=(1<<h)-1;N=size(full);L=u+1
    @lru_cache(None)
    def H(a,z):
        p=parts(a)[::-1]
        if len(p)>=u:return F(1)
        q=sum(x>=u-i for i,x in enumerate(p))
        if z>q:return F(0)
        m=size(a); den=N+L-m-z
        v=F(L-z,den)*H(a,z+1) if z<L else F(0)
        for x in range(h):
            b=1<<x
            if a&b:continue
            if x and not a&(b>>1):continue
            nxt=a^b^(b>>1)
            v+=F(N-m,den)*F(count(full^nxt),count(full^a))*H(nxt,z)
        return v
    return H(0,0),H.cache_info().currsize
if __name__=='__main__':
    for h in range(1,11):
        for u in range(1,h+1):
            v,s=early(h,u)
            assert v==transfer(h,u)
    print('55 early-stop/direct recurrence cases PASS')
    for h in (12,20,30):
        for u in (1,2,3):
            v,s=early(h,u); print(h,u,s,float(v))
