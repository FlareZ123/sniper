#!/usr/bin/env python3
"""Exact formula tests: paving matroid with disjoint long hyperplanes."""
from math import comb
from itertools import combinations_with_replacement
from exact_blocks import compressed_profiles,partition_dual_rank

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def profiles(s,b,r):
    assert len(s)>=2 and min(s)>=r>=3 and b>=0
    n=sum(s)+b; t=r//2
    special=(len(s)==2 and b==0 and r%2==1)
    loss=int(special and t%2==0 and s[0]==s[1] and C(n-t-1,t)==C(s[0]-1,t)*C(s[0]-t-1,t))
    h=[];g=[]
    for k in range(r+1):
        d=r-k
        if k==0 or d==0: h.append(1);g.append(1)
        elif k==1: h.append(n+1);g.append(n)
        elif k<d:
            h.append(C(n,k)+sum(C(m,k-1) for m in s)-int(special and k==t))
            g.append(C(n,k)-int(special and k==t)*loss)
        elif k==d:
            h.append(C(n,k)-sum(C(m,k)-C(m,k-1) for m in s))
            g.append(None) # central classical coefficient not needed for the shape proof
        else:
            h.append(C(n,d));g.append(C(n,d)-int(special and d==t)*loss)
    return g,h

def check_shape(g,h):
    assert all(x is None or x<=y for x,y in zip(g,h))
    assert all(h[i]**2>=h[i-1]*h[i+1] for i in range(1,len(h)-1)),(g,h)
    if None not in g:
        d=[y-x for x,y in zip(g,h)]
        assert all(d[i]>=min(max(d[:i]),max(d[i+1:])) for i in range(1,len(d)-1)),(g,h)

def check():
    count=0
    for r in range(3,10):
        for p in (2,3,4):
            for s in combinations_with_replacement(range(r,r+5),p):
                for b in range(6):
                    check_shape(*profiles(s,b,r));count+=1
    print('SHAPE FORMULA PASS',count,flush=True)
    count=0
    for r in range(3,8):
        for p in (2,3):
            for s in combinations_with_replacement(range(r,r+2),p):
                for b in (0,1,2):
                    sizes=s+((b,) if b else ())
                    caps=(r-1,)*p+((b,) if b else ())
                    rank=partition_dual_rank(sizes,caps,r)
                    g,h=compressed_profiles(sizes,rank)
                    G,H=profiles(s,b,r)
                    assert h==H and all(a is None or a==z for a,z in zip(G,g)),(s,b,r,g,h,G,H)
                    check_shape(g,h);count+=1
                    if count%20==0:print('EXACT PROGRESS',count,flush=True)
    print('EXACT COMPRESSED PASS',count,flush=True)
if __name__=='__main__':check()
