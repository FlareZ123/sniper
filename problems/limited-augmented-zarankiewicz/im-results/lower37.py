#!/usr/bin/env python3
"""Uniform explicit lower constructions for strict limited z_L, widths 5,6.
No solver or external data. Pair endpoints are cell IDs n*i+j.
"""
from itertools import combinations

def mask(cols):return sum(1<<j for j in cols)

def check(B,E,n):
    m=len(B);O=list(B);seen=set()
    assert all(1<=b<1<<n for b in B)
    assert sum(b.bit_count() for b in B)==m+n*(n-1)//2
    assert all((b&c).bit_count()<=1 for b,c in combinations(B,2))
    for u,v in E:
        i,j=divmod(u,n);p,q=divmod(v,n)
        assert i!=p and j!=q # stronger: no degenerate pairs
        for h in (u,v):
            i,j=divmod(h,n)
            assert 0<=i<m and h not in seen and not (B[i]>>j&1)
            seen.add(h);O[i]|=1<<j
    for u,v in E:
        i,j=divmod(u,n);p,q=divmod(v,n)
        assert not(O[i]>>q&1 and O[p]>>j&1)
        for k in range(m):
            if k in (i,p):continue
            for l in range(n):
                if l in (j,q):continue
                assert not all(O[r]>>c&1 for r,c in ((k,l),(k,j),(k,q),(i,l),(p,l)))
    return True

class Build:
    def __init__(self,n,blocks,types):
        self.n=n;self.blocks=blocks;self.types=types;self.B=[];self.h={};self.E=[]
    def row(self,t,base):
        i=len(self.B);self.B.append(mask(base))
        for b in self.types[t]:
            self.h.setdefault((t,b),[]).extend(self.n*i+j for j in self.blocks[b] if j not in base)
    def take(self,key,k):
        a=self.h[key];assert len(a)>=k>=0
        ans=a[:k];del a[:k];return ans
    def join(self,a,b,k=None):
        if k is None:k=len(self.h[a]);assert k==len(self.h[b])
        self.E.extend(zip(self.take(a,k),self.take(b,k)))
    def finish(self):
        assert not any(self.h.values());return self.B,self.E

def five(m):
    assert m>=24
    k,r=divmod(m+2,8);d=r%2;a=2*k;b=3*k-1+(r+1)//2;c=3*k-1+r//2
    A,B,T=range(3);S,V,U=range(3)
    z=Build(5,((0,1),(2,3),(4,)),((A,B),(B,T),(A,T)))
    alpha=int(not(k==3 and d==1));beta=1
    sa=k-2-alpha-d;sb=k-2-beta+d
    assert min(sa,sb)>=0
    for x in (0,1):
        for y in (2,3):z.row(S,(x,y))
    z.row(S if alpha else U,(0,1));z.row(S if beta else V,(2,3))
    for x in (2,3):z.row(V,(x,4))
    for x in (0,1):z.row(U,(x,4))
    for _ in range(sa):z.row(S,(0,))
    for _ in range(sb):z.row(S,(2,))
    for _ in range(b-3+beta):z.row(V,(2,))
    for _ in range(c-3+alpha):z.row(U,(0,))
    assert len(z.B)==m
    z.join((S,A),(V,T),len(z.h[S,A]));z.join((S,B),(U,T),len(z.h[S,B]))
    z.join((V,T),(U,A),len(z.h[V,T]));z.join((U,T),(V,B),len(z.h[U,T]))
    z.join((V,B),(U,A))
    B,E=z.finish();assert len(E)==m+k-5;return B,E

# Type order AB, AC, BC; block order within each type as written.
SEEDS={
20:((6,7,7),((0,0),(0,2),(0,3)),(2,1)),
21:((7,7,7),((0,1),(1,1),(1,2)),None),
22:((7,8,7),((1,0),(1,2),(0,3)),(1,0)),
23:((7,8,8),((0,1),(0,3),(0,4)),None),
24:((8,8,8),((0,2),(1,2),(1,3)),(0,0)),
25:((8,9,8),((2,0),(2,2),(0,4)),None),
}

def six(m):
    assert m>=20
    k,r=divmod(m-20,6);R,S,omit=SEEDS[20+r]
    blocks=((0,1),(2,3),(4,5));types=((0,1),(0,2),(1,2));z=Build(6,blocks,types)
    for t,(a,b) in enumerate(types):
        for x in blocks[a]:
            for y in blocks[b]:z.row(t,(x,y))
    for b,t in enumerate((0,0,1)):z.row(t,blocks[b])
    for t,bs in enumerate(types):
        for i,b in enumerate(bs):
            for _ in range(S[t][i]+k):z.row(t,(blocks[b][0],))
    if omit is not None:
        t,i=omit;z.take((t,types[t][i]),1)
    assert len(z.B)==m
    z.join((0,1),(1,2));z.join((0,0),(2,2));z.join((1,0),(2,1))
    B,E=z.finish();assert len(E)==(3*m-15)//2;return B,E

if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 120
    for n,start,f in ((5,24,five),(6,20,six)):
        for m in range(start,lim+1):
            B,E=f(m);check(B,E,n)
        print('PASS literal construction',n,start,lim)
