#!/usr/bin/env python3
"""Closed formula for a rank-r paving matroid with one large hyperplane."""
from math import comb
from exact_blocks import compressed_profiles, partition_dual_rank

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def profiles(m,b,r):
    assert m>=r>=3 and b>=1
    n=m+b
    t=r//2
    h0=[];hb=[]
    for k in range(r+1):
        d=r-k
        if k<d:
            h0.append(C(n,k))
            hb.append(C(n,k)+C(m,k-1)-C(m,k-b))
        elif k>d:
            h0.append(C(n,d));hb.append(C(n,d))
        else:
            D=lambda j:C(m,j)-C(m,j-1)
            delta=sum(D(t-a) for a in range(2,min(b-1,t)+1,2)
                      if C(m-r+a+b,a)==C(b-1,a)*C(m-r+a,a))
            hb.append(C(n,t)-D(t));h0.append(hb[-1]-delta)
    return h0,hb

def check():
    count=0
    for m in range(3,60):
        for b in range(1,35):
            for r in range(3,m+1):
                g,h=profiles(m,b,r)
                d=[x-y for x,y in zip(h,g)]
                assert g==g[::-1] and min(d)>=0
                assert all(h[i]**2>=h[i-1]*h[i+1] for i in range(1,r))
                assert all(d[i]>=min(max(d[:i]),max(d[i+1:])) for i in range(1,r))
                count+=1
    print('FORMULA/SHAPE PASS',count,flush=True)
    count=0
    for m in range(3,12):
        for b in range(1,8):
            for r in range(3,m+1):
                rank=partition_dual_rank((m,b),(r-1,b),r)
                g,h=compressed_profiles((m,b),rank)
                assert (g,h)==profiles(m,b,r),(m,b,r,g,h)
                count+=1
    print('EXACT COMPRESSED FORMULA PASS',count,flush=True)
if __name__=='__main__':check()
