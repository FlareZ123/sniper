#!/usr/bin/env python3
"""Exact finite comparisons for A14 cyclic gateways and ordered-sum survivor theorem."""
from itertools import combinations, product
from functools import lru_cache
from collections import deque
from bisect import bisect_right
from random import Random

def compositions(n, m):
    if m == 1:
        if n >= 1:
            yield (n,)
    else:
        for i in range(1, n-m+2):
            for tail in compositions(n-i, m-1):
                yield (i,)+tail

def acyclic(adj, mask):
    while mask:
        q = mask
        while q:
            bit = q & -q
            u = bit.bit_length()-1
            if (adj[u] & mask) == (mask ^ bit):
                mask ^= bit
                break
            q ^= bit
        else:
            return False
    return True

def states(adj,k):
    return [sum(1<<i for i in s) for s in combinations(range(len(adj)), k)
            if acyclic(adj,sum(1<<i for i in s))]

def literal(adj,k):
    ss=states(adj,k)
    st=set(ss); n=len(adj)
    edges={}
    for s in ss:
        dest=[]
        for u in range(n):
            if s>>u&1:
                b=adj[u]&~s
                while b:
                    v=b&-b; b^=v
                    t=(s^(1<<u))|v
                    if t in st: dest.append(t)
        edges[s]=dest
    result={}
    for s in ss:
        seen={s};todo=[s]
        for x in todo:
            for y in edges[x]:
                if y not in seen:
                    seen.add(y);todo.append(y)
        result[s]=seen
    return result

def order(adj, mask):
    out=[]
    while mask:
        for u in range(len(adj)):
            if mask>>u&1 and adj[u]&mask == mask^(1<<u):
                out.append(u);mask^=1<<u;break
        else: raise AssertionError("not acyclic")
    return out

class Carousel:
    def __init__(self,w):
        self.w=w;self.m=len(w);self.p=self.m//2
        self.pref=[0]
        for v in w:self.pref.append(self.pref[-1]+v)
        self.n=self.pref[-1]
        self.block=[bisect_right(self.pref,i)-1 for i in range(self.n)]
        self.adj=tuple(sum(1<<v for v in range(self.n) if u!=v and
                  ((self.block[u]==self.block[v] and u<v) or
                   1<=(self.block[v]-self.block[u])%self.m<=self.p))
                   for u in range(self.n))
    def l(self,j):
        q,r=divmod(j,self.m)
        return q*self.n+self.pref[r]
    def r(self,j):return self.l(j+self.p+1)-1
    def o(self,j):return self.r(j)-self.l(j+1)+1
    def canon(self,x):
        v=order(self.adj,x)[0]
        t=tuple(sorted(i if i>=v else i+self.n for i in range(self.n) if x>>i&1))
        s=self.block[v]
        assert t[0]==v and t[-1]<=self.r(s)
        return s,t
    def gateways(self,k):
        return {t:sum(1<<(i%self.n) for i in [self.l(t),*range(self.l(t+1),self.l(t+1)+k-1)])
                for t in range(self.m) if self.o(t)>=k-1}
    def run(self,z,k):
        s,a=self.canon(z)
        for _ in range(self.m):
            yield s,a
            if self.o(s)<k:return
            s+=1;a=tuple(max(x,self.l(s)+i) for i,x in enumerate(a))
        raise AssertionError("all forward case must be separated")
    def reach(self,z,k,ss):
        if k<=1 or all(self.o(t)>=k for t in range(self.m)):
            return set(ss)
        gs=self.gateways(k)
        todo=[z];seen={z};res=set()
        canonical={y:self.canon(y) for y in ss}
        for u in todo:
            for s,a in self.run(u,k):
                for y,(j,b) in canonical.items():
                    if (s-j)%self.m==0:
                        d=((s-j)//self.m)*self.n
                        if all(ai<=bi+d for ai,bi in zip(a,b)):res.add(y)
                for t in range(s-self.p,s):
                    if a[-2]<=self.r(t):
                        v=gs[t%self.m]
                        if v not in seen:
                            seen.add(v);todo.append(v)
        return res

def test_carousel(w):
    g=Carousel(w);pairs=0;configs=0
    for k in range(g.n+1):
        reach=literal(g.adj,k)
        for s,expected in reach.items():
            got=g.reach(s,k,reach)
            assert got==expected, ("carousel",w,k,s,sorted(got^expected))
            pairs+=len(reach);configs+=1
    return configs,pairs

def tournament(n, bits):
    adj=[0]*n
    for idx,(i,j) in enumerate(combinations(range(n),2)):
        if bits>>idx&1:adj[i]|=1<<j
        else:adj[j]|=1<<i
    return tuple(adj)

def ordered_sum(parts):
    n=sum(map(len,parts));adj=[];off=0
    for p in parts:
        e=off+len(p)
        suffix=((1<<n)-1)^((1<<e)-1)
        adj.extend((row<<off)|suffix for row in p)
        off=e
    return tuple(adj)

def test_sum(parts):
    adj=ordered_sum(parts);n=len(adj)
    starts=[];off=0
    for p in parts:
        starts.append(off);off+=len(p)
    local=[]
    for p in parts:
        local.append([literal(p,r) for r in range(len(p)+1)])
    comparisons=0
    for k in range(n+1):
        reach=literal(adj,k)
        for a,expected in reach.items():
            for b in reach:
                pref=0;ok=True
                for i,p in enumerate(parts):
                    mask=(1<<len(p))-1
                    aa=(a>>starts[i])&mask;bb=(b>>starts[i])&mask
                    x=aa.bit_count();y=bb.bit_count()
                    ao=order(p,aa);bo=order(p,bb)
                    found=False
                    for r in range(max(0,y-pref),min(x,y)+1):
                        l=sum(1<<v for v in ao[:r])
                        h=sum(1<<v for v in bo[len(bo)-r:])
                        if h in local[i][r][l]:
                            found=True;break
                    if not found:ok=False;break
                    pref+=x-y
                assert ok==(b in expected),("sum",parts,k,a,b,ok)
                comparisons+=1
    return comparisons

def main():
    cc=cp=cs=oc=op=0
    for m in (3,5,7,9):
        for n in range(m,10):
            for w in compositions(n,m):
                a,b=test_carousel(w);cc+=1;cs+=a;cp+=b
    rng=Random(141214)
    for _ in range(60):
        m=rng.choice((3,5,7,9))
        n=rng.randint(m,11)
        w=[1]*m
        for __ in range(n-m):w[rng.randrange(m)]+=1
        a,b=test_carousel(tuple(w));cc+=1;cs+=a;cp+=b
    for n in range(2,8):
        for q in range(2,min(4,n)+1):
            for sizes in compositions(n,q):
                # Include each labeled orientation of every <=3-vertex block
                # jointly, plus deterministic random orientations otherwise.
                if max(sizes)<=3:
                    choices=[range(1<<(s*(s-1)//2)) for s in sizes]
                else:
                    choices=[[rng.randrange(1<<(s*(s-1)//2)) for _ in range(3)] for s in sizes]
                for bits in product(*choices):
                    op+=test_sum(tuple(tournament(s,b) for s,b in zip(sizes,bits)));oc+=1
    for _ in range(50):
        q=rng.randrange(2,5);sizes=[1]*q
        for __ in range(rng.randint(0,8-q)):sizes[rng.randrange(q)]+=1
        op+=test_sum(tuple(tournament(s,rng.randrange(1<<(s*(s-1)//2))) for s in sizes));oc+=1
    print("PASS carousel instances",cc,"source configurations",cs,"ordered pairs",cp)
    print("PASS ordered-sum instances",oc,"ordered pairs",op)

if __name__=="__main__":main()
