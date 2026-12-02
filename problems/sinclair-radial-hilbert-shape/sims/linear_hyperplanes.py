#!/usr/bin/env python3
"""Exact and closed-form checks for paving matroids with bounded hyperplane overlaps."""
from itertools import product
from math import comb
from exact_blocks import compressed_profiles

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def sizes_for(m,shared,b):
    p=len(m)
    labels=[1<<i for i in range(p)]
    s=[m[i]-sum(sz for mask,sz in shared if mask>>i&1) for i in range(p)]
    for mask,sz in shared: labels.append(mask);s.append(sz)
    if b: labels.append(0);s.append(b)
    assert min(s)>0
    return tuple(s),tuple(labels)

def dual_rank(s,labels,r):
    rank={}
    for a in product(*(range(si+1) for si in s)):
        m=sum(s)-sum(a);rp=min(r,m)
        if m>=r:
            mask=(1<<max(labels).bit_length())-1
            for si,t,h in zip(s,a,labels):
                if si>t:mask&=h
            if mask:rp=r-1
        rank[a]=sum(a)-r+rp
    return rank

def union_count(m,s,labels,k):
    # Inclusion-exclusion over hyperplane intersections, valid also for k=0.
    val=0
    for mask in range(1,1<<len(m)):
        count=sum(si for si,h in zip(s,labels) if h&mask==mask)
        val+=(-1)**(mask.bit_count()+1)*C(count,k)
    return val

def profiles(m,shared,b,r):
    s,labels=sizes_for(m,shared,b);n=sum(s)
    g=[];h=[]
    for k in range(r+1):
        d=r-k
        if k==0 or d==0:g.append(1);h.append(1)
        elif k<d:g.append(C(n,k));h.append(C(n,k)+union_count(m,s,labels,k-1))
        elif k==d:g.append(None);h.append(C(n,k)-sum(C(mi,k)-C(mi,k-1) for mi in m))
        else:g.append(C(n,d));h.append(C(n,d))
    return g,h

def check(g,h,lc=True):
    if lc: assert all(h[i]**2>=h[i-1]*h[i+1] for i in range(1,len(h)-1)),(g,h)
    if None not in g:
        d=[y-x for x,y in zip(g,h)];assert min(d)>=0
        assert all(d[i]>=min(max(d[:i]),max(d[i+1:])) for i in range(1,len(d)-1)),(g,h)

def main():
    patterns=[[],[(3,1)],[(3,1),(6,1)],[(3,1),(5,1),(6,1)],[(7,1)]]
    count=0
    for r in range(6,14):
        for shared in patterns:
            for m in ((r,r,r),(r,r+1,r+3),(r,r+3,2*r)):
                for b in (0,1,3):
                    check(*profiles(m,shared,b,r));count+=1
    print('LINEAR SHAPE FORMULA PASS',count,flush=True)
    count=0
    for r in (6,7,8):
        for shared in patterns:
            for m in ((r,r,r),(r,r+1,r+2)):
                for b in (0,1):
                    s,labels=sizes_for(m,shared,b)
                    G,H=profiles(m,shared,b,r)
                    g,h=compressed_profiles(s,dual_rank(s,labels,r))
                    assert h==H and all(a is None or a==z for a,z in zip(G,g)),(m,shared,b,r,g,h,G,H)
                    check(g,h);count+=1
                    if count%10==0:print('EXACT PROGRESS',count,flush=True)
    print('LINEAR EXACT COMPRESSED PASS',count,flush=True)
    count=0
    for lam in (2,3,4,5):
        for r in (6*lam,6*lam+1,6*(lam+2)**2):
            for shared in ([(7,lam)],[(3,lam),(5,lam),(6,lam)],[(3,lam)]):
                for b in (0,1,7):
                    check(*profiles((r,r+1,r+3),shared,b,r),lc=r>=6*(lam+2)**2);count+=1
    print('BOUNDED OVERLAP FORMULA PASS',count,flush=True)
    count=0
    for r in (12,13):
        for shared in ([(7,2)],[(3,2)],[(3,2),(5,2),(6,2)]):
            m=(r,r,r);s,labels=sizes_for(m,shared,0)
            G,H=profiles(m,shared,0,r);g,h=compressed_profiles(s,dual_rank(s,labels,r))
            assert h==H and all(a is None or a==z for a,z in zip(G,g)),(m,shared,r,g,h,G,H)
            check(g,h,lc=False);count+=1;print('OVERLAP TWO EXACT PROGRESS',count,flush=True)
    print('OVERLAP TWO EXACT COMPRESSED PASS',count,flush=True)
if __name__=='__main__':main()
