#!/usr/bin/env python3
"""Exact witnesses and compact run certificates for every 3 <= r < 1024.
No floating point. See GolombOscillation57.lean and manuscript for proof.
"""
from itertools import accumulate

def golomb(n):
    g=[0,1,2,2]
    counts=[1,2]
    m=3
    while len(g)<=n:
        assert 0<g[m]<m
        counts.append(g[m]);g.extend([m]*g[m]);m+=1
    return g,counts

def almost(r,n):
    a=[0,1,2,2,2]
    counts=[1,3]
    m=3
    while len(a)<=n:
        assert m+1<len(a)
        k=a[m+1]-a[max(0,m+1-r)]
        assert k>0
        counts.append(k);a.extend([m]*k);m+=1
    return a,counts

def runat(n,counts):
    if n==0:return 0
    for m,c in enumerate(counts,1):
        if n<=c:return m
        n-=c
    return 0

def runsum(n,counts):
    ans=0
    for m,c in enumerate(counts,1):
        ans+=m*min(n,c);n=max(0,n-c)
    assert n==0
    return ans

g,gr=golomb(1023)
assert sum(gr)>=1023 and all(c==runat(m,gr) for m,c in enumerate(gr,1))
small=[]
for r in range(3,27):
    M=r if r<5 else g[r-1]
    a,_=almost(r,1000)
    for n in range(1,1001):
        sn=sum(a[max(0,n-r+1):n+1]); b=sn*(r-1); e=(r+1)*M
        if b>e and (b-e)**2>r*n*n*(r-1)**2:break
    else:raise AssertionError(r)
    _,ar=almost(r,n)
    assert sum(ar)>=n and ar[:2]==[1,3]
    assert all(c==runat(m+1,ar)-runat(max(0,m+1-r),ar) for m,c in enumerate(ar,1) if m>=3)
    assert sn==runsum(n,ar)-runsum(max(0,n-r),ar)
    small.append((r,n,ar))
    print('small',r,n,sn,M)
blocks=[]; lo=27
while lo<=1023:
    def ok(hi):
        b=(2+runsum(lo-1,gr))*(lo-1); e=(lo+1)*runat(hi-1,gr)
        return b>e and (b-e)**2>hi**3*(lo-1)**2
    assert ok(lo)
    hi=lo
    while hi<1023 and ok(hi+1):hi+=1
    blocks.append((lo,hi));lo=hi+1
    print('block',*blocks[-1])
assert blocks[0][0]==27 and blocks[-1][1]==1023
assert all(b+1==c for (a,b),(c,d) in zip(blocks,blocks[1:]))
print('PASS:',len(small),'small orders and',len(blocks),'blocks covering 27..1023')
if __name__=='__main__':
    import sys
    if '--lean' in sys.argv:
        print('def gRuns : List Nat :=',gr)
        print('def blocks : List (Nat × Nat) := ['+', '.join(f'({a}, {b})' for a,b in blocks)+']')
        for r,n,ar in small:
            print(f'def aRuns{r} : List Nat := {ar}')
        print('def smallCases : List (Nat × Nat × List Nat) := ['+', '.join(f'({r}, {n}, aRuns{r})' for r,n,ar in small)+']')
