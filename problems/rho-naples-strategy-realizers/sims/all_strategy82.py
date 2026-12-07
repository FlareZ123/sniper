"""Weighted trace-box DP for all successful fixed-word rho-Naples strategies.
One-based sites, zero-based car indices (allowed source budgets 0..i).
Python 3 standard library only.
"""
from functools import lru_cache
from itertools import product
import random
from bisect import bisect_left

def compress_street(a,m):
    """Retain the union of radius-(n-1) preference neighborhoods and
    one permanent unused sentinel per intervening/exterior gap."""
    n=len(a)
    if n==0: return (),0
    blocks=[]
    for x in sorted(a):
        l,h=max(1,x-n+1),min(m,x+n-1)
        if blocks and l<=blocks[-1][1]+1:
            blocks[-1]=(blocks[-1][0],max(h,blocks[-1][1]))
        else: blocks.append((l,h))
    start=1+(blocks[0][0]>1); offsets=[]
    for l,h in blocks:
        offsets.append((l,h,start-l));start+=h-l+2
    mm=start-2+(blocks[-1][1]<m)
    return tuple(x+next(d for l,h,d in offsets if l<=x<=h) for x in a),mm


class AllStrategyDP:
    def __init__(self, a, m=None, allowed=None, weights=None, compress=True):
        self.a = tuple(a); self.n = n = len(a); self.m = m = n if m is None else m
        assert m >= n and all(1 <= x <= m for x in a)
        if compress:
            a,m=compress_street(a,m)
            self.a,self.m=a,m
        self.allowed = [tuple(sorted(set(r))) for r in allowed] if allowed is not None else [tuple(range(i+1)) for i in range(n)]
        assert len(self.allowed)==n and all(all(0<=r<=i for r in s) for i,s in enumerate(self.allowed))
        self.weights = weights
        self.prefix = []
        for j,vals in enumerate(self.allowed):
            vset=set(vals); pref=[0]
            for r in range(j+1):
                pref.append(pref[-1]+((1 if weights is None else weights[j][r]) if r in vset else 0))
            self.prefix.append(pref)
        self.pivots = {}
        self.allcars = {}
        for l in range(1,m+1):
            for h in range(l,min(m,l+n-1)+1):
                k=h-l+1
                cars=[i for i,x in enumerate(a) if l<=x<=h]
                self.allcars[l,h]=len(cars)
                if len(cars)<k:
                    self.pivots[l,h]=(); continue
                cars=cars[:k];j=cars[-1]; hist=[0]*k
                for i in cars[:-1]: hist[a[i]-l]+=1
                before=0; roots=[]
                for p in range(l,h+1):
                    if hist[p-l]==0 and before==p-l:
                        x=a[j]
                        lo,hi=(x-p,j) if p<x else ((0,x-l) if x<p and l>1 else (0,j))
                        hi=min(hi,j)
                        if lo<=hi:
                            w=self.prefix[j][hi+1]-self.prefix[j][lo]
                            if w: roots.append((p,j,lo,hi,w))
                    before+=hist[p-l]
                self.pivots[l,h]=tuple(roots)
        self.count=lru_cache(None)(self._count)
        self.rect=lru_cache(None)(self._rect)
        self.freq=set(a)

    def _count(self,l,h):
        if l>h: return 1
        return sum(w*self.count(l,p-1)*self.count(p+1,h) for p,j,lo,hi,w in self.pivots[l,h])

    def complete(self,l,h):
        return l>h or self.allcars[l,h]==h-l+1

    def _rect(self,l):
        if l>self.m: return 1
        s=0
        for h in range(l-1,min(self.m,l+self.n-1)+1):
            # [l,h] is a filled gap; h+1 is an unused site or the right wall.
            if not self.complete(l,h): continue
            if h<self.m and h+1 in self.freq: continue
            s+=self.count(l,h)*self.rect(h+2)
        return s

    def total(self): return self.rect(1)

    def _unrank_gap(self,k,l,h):
        if l>h: return ()
        assert 0<=k<self.count(l,h)
        for p,j,lo,hi,w in self.pivots[l,h]:
            L,R=self.count(l,p-1),self.count(p+1,h)
            if k>=w*L*R: k-=w*L*R; continue
            q,k=divmod(k,L*R); i,t=divmod(k,R)
            return ((j,self.allowed[j][bisect_left(self.allowed[j],lo)+q]),)+self._unrank_gap(i,l,p-1)+self._unrank_gap(t,p+1,h)
        raise AssertionError('gap count mismatch')

    def _unrank_rect(self,k,l):
        if l>self.m: return ()
        for h in range(l-1,min(self.m,l+self.n-1)+1):
            if not self.complete(l,h) or (h<self.m and h+1 in self.freq): continue
            L,R=self.count(l,h),self.rect(h+2)
            if k>=L*R: k-=L*R; continue
            i,t=divmod(k,R)
            return self._unrank_gap(i,l,h)+self._unrank_rect(t,h+2)
        raise AssertionError('rectangle count mismatch')

    def unrank(self,k):
        assert self.weights is None
        if not 0<=k<self.total(): raise IndexError(k)
        pairs=self._unrank_rect(k,1)
        assert len(pairs)==self.n and len({j for j,v in pairs})==self.n
        return tuple(v for j,v in sorted(pairs))


def literal(a,r,m):
    occupied=set()
    for x,b in zip(a,r):
        y=next((v for v in range(x,max(1,x-b)-1,-1) if v not in occupied),None)
        if y is None: y=next((v for v in range(x+1,m+1) if v not in occupied),None)
        if y is None: return False
        occupied.add(y)
    return True


def verify(a,m,rng):
    n=len(a)
    want={r for r in product(*(range(i+1) for i in range(n))) if literal(a,r,m)}
    d=AllStrategyDP(a,m)
    if m<=25: assert AllStrategyDP(a,m,compress=False).total()==d.total()
    got=[d.unrank(k) for k in range(d.total())]
    assert len(got)==len(want)==len(set(got)) and set(got)==want,(a,m,len(want),d.total())
    allowed=[{r for r in range(i+1) if rng.random()<.75} for i in range(n)]
    weights=[[rng.randrange(-5,6) for r in range(i+1)] for i in range(n)]
    restricted={r for r in want if all(v in allowed[j] for j,v in enumerate(r))}
    d2=AllStrategyDP(a,m,allowed)
    assert {d2.unrank(k) for k in range(d2.total())}==restricted
    import math
    assert AllStrategyDP(a,m,allowed,weights).total()==sum(math.prod(weights[j][v] for j,v in enumerate(r)) for r in restricted)
    return len(want)

if __name__=='__main__':
    import argparse,time
    p=argparse.ArgumentParser();p.add_argument('--square',type=int,default=5);p.add_argument('--rect',type=int,default=6);p.add_argument('--random',type=int,default=300)
    args=p.parse_args(); rng=random.Random(8220261207); start=time.monotonic(); words=total=0
    for m in range(1,max(args.square,args.rect)+1):
        w=t=0
        for n in range(0,m+1):
            if (n==m and n>args.square) or (n<m and (m>args.rect or n>5)):continue
            for a in product(range(1,m+1),repeat=n):
                t+=verify(a,m,rng);w+=1
        words+=w;total+=t
        print(f'm={m} {w} words {t} successful vectors, {time.monotonic()-start:.2f}s',flush=True)
    tv=0
    for _ in range(args.random):
        n=rng.randrange(1,8);m=rng.randrange(n,n+5);a=tuple(rng.randrange(1,m+1) for _ in range(n));tv+=verify(a,m,rng)
    big=0
    for _ in range(100):
        n=rng.randrange(1,8);m=10**30;anchors=[1,m//3,m//2,m-20]
        a=tuple(min(m,max(1,rng.choice(anchors)+rng.randrange(-5,15))) for i in range(n))
        big+=verify(a,m,rng)
    print(f'PASS {words} exhaustive fixed-word cases/{total} successful vectors; {args.random} seeded cases/{tv} vectors; 100 huge streets/{big} vectors; full unranking, allowed sets, signed weights',flush=True)
