#!/usr/bin/env python3
"""Exact finite strictness example for all-switch exterior state support."""
from functools import lru_cache
A=(51,6,60,8,16,32,64)
r,q,a,u,v,p=10,7,3,6,4,0
S=[s for s in range(128)if all(not(s>>i&1)or A[i]&~s==0 for i in range(7))]
@lru_cache(None)
def matching(R,L):
    if not R:return 0
    bit=R&-R;i=bit.bit_length()-1;R0=R^bit
    return max([matching(R0,L)]+[1+matching(R0,L^(1<<j))for j in range(7)if (L&A[i])>>j&1])
old=[];new=[]
for L in range(128):
    for R in range(128):
        if R.bit_count()!=v or (L&R).bit_count()!=p or not 0<=u-L.bit_count()<=r-q:continue
        if any(u-(s&L).bit_count()+(s&R).bit_count()>r-a for s in S):continue
        old.append((L,R))
        if all((R&~s).bit_count()+(L&s).bit_count()-matching(R&~s,L&s)<=q-a for s in S):new.append((L,R))
assert len(S)==22 and old==[(56,71)] and not new
s=56;L,R=old[0];assert (R&~s).bit_count()+(L&s).bit_count()==7 and matching(R&~s,L&s)==2
print('EXTERIOR strict state', (a,u,v,p),'switches',len(S),'old patterns',len(old),'new patterns',len(new),'leftover independence',7-2,'cap',q-a)
