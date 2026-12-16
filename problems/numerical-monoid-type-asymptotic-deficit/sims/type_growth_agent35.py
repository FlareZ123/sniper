"""Exact independent Apéry check for the sharp-growth family of Agent 35."""
from heapq import heappush, heappop
from math import comb
from itertools import product

def instances(e,r):
    d=e-1; M=r**(d-1); m=r*M; H=M+1
    c=m+r; g=[H*m+1]+[H*m+1+r*r**i for i in range(d-1)]
    dist=[None]*m;dist[0]=0; pq=[(0,0)]
    while pq:
        w,a=heappop(pq)
        if dist[a]!=w:continue
        for x in [c]+g:
            b=(a+x)%m; z=w+x
            if dist[b] is None or z<dist[b]:
                dist[b]=z;heappush(pq,(z,b))
    assert all(w is not None for w in dist)
    predicted=[None]*m; witnesses=[]
    for k in range(r):
        shifts=sorted(sum(a[i]*r**(i-1) for i in range(1,d)) for a in product(range(k+1),repeat=d) if sum(a)==k)
        assert len(shifts)==len(set(shifts))==comb(k+d-1,d-1)
        assert shifts[0]==0 and shifts[-1]<M
        for s,nxt in zip(shifts,shifts[1:]+[M]):
            for u in range(s,nxt):
                predicted[k+r*u]=k*(H*m+1)+r*u+(u-s)*m
            if k==r-1:
                witnesses.append(k+r*(nxt-1))
    assert predicted==dist
    pf=[a for a in range(m) if all(dist[(a+x)%m]<dist[a]+x for x in [c]+g)]
    assert len(witnesses)==comb(r+d-2,d-1)
    assert set(witnesses)<=set(pf)
    assert len(pf)==comb(r+d-2,d-1)+r-1
    return m,len(pf),len(witnesses)

if __name__=='__main__':
    for e in range(3,8):
        for r in range(2,8):
            if r**(e-1)>50000:continue
            print(e,r,*instances(e,r))
