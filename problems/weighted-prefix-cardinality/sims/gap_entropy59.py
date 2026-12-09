#!/usr/bin/env python3
"""Exact rational event certificates for the gap-process entropy inequality."""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product, combinations
import random

P = Q(2, 3)


def ud(code):
    c = set(code)
    frontier = {v[len(u):] for u in c for v in c
                if len(u) < len(v) and v.startswith(u)}
    seen = set()
    while frontier:
        if '' in frontier or frontier & c:
            return False
        seen |= frontier
        nxt = {v[len(u):] for u in frontier for v in c if v.startswith(u)}
        nxt |= {u[len(v):] for u in frontier for v in c if u.startswith(v)}
        frontier = nxt - seen
    return True


class GapLaw:
    def __init__(self, code, p=P):
        assert 0 < p < 1 and len(code) > 0
        assert len(set(code)) == len(code) and all('b' in w for w in code)
        self.p, self.q = p, 1-p
        self.records = [tuple(map(len, w.split('b'))) for w in code]
        weights = [p**w.count('a')*(1-p)**w.count('b') for w in code]
        self.f = sum(weights)
        self.theta = [v/self.f for v in weights]
        self.b = sum(z*(len(g)-1) for g,z in zip(self.records,self.theta))
        self.tail = Counter()
        for g,z in zip(self.records,self.theta):
            self.tail[g[-1]] += z
        self.maxgap = max(max(g) for g in self.records)*2

    @lru_cache(None)
    def next_words(self, tail, h):
        """Probability of h beginning just before the first b of next word."""
        if not h:
            return Q(1)
        return sum((z*self.match((tail+g[0],)+g[1:-1], g[-1], h)
                    for g,z in zip(self.records,self.theta)), Q(0))

    def match(self, gaps, tail, h):
        k = min(len(h),len(gaps))
        if gaps[:k] != h[:k]:
            return Q(0)
        return self.next_words(tail,h[k:])

    @lru_cache(None)
    def event(self, h):
        """Stationary b-Palm frequency of the fixed tuple of gaps h."""
        if not h:
            return Q(1)
        ans = Q(0)
        for g,z in zip(self.records,self.theta):
            first = sum((v*self.match((t+g[0],)+g[1:-1],g[-1],h)
                         for t,v in self.tail.items()), Q(0))
            inside = sum((self.match(g[i:-1],g[-1],h)
                          for i in range(1,len(g)-1)), Q(0))
            ans += z*(first+inside)
        return ans/self.b

    def geometric(self,h):
        return self.q**len(h)*self.p**sum(h)

    @staticmethod
    def rational_deficit(v,u,alpha):
        if u == v:
            return Q(0)
        x = alpha*(u-v)**2/(2*max(u,v))
        return x/(1+x)

    def bounds(self,h):
        """Certified lower bounds on 1-F, assuming literal UD."""
        v = self.event(h)
        u = self.geometric(h)
        block = self.rational_deficit(v,u,self.b/len(h))
        ucond = self.event(h[:-1])*self.geometric(h[-1:])
        cond = self.rational_deficit(v,ucond,self.b)
        if not v:
            x = self.b*u/len(h)
            block = max(block,x/(1+x))
            x = self.b*ucond
            cond = max(cond,x/(1+x))
        return block,cond


def brute_event(law,h):
    """Independent tiny-instance enumeration, with previous + r words."""
    r = len(h)
    total = Q(0)
    for inds in product(range(len(law.records)), repeat=r+1):
        gs = []
        weight = Q(1)
        for idx in inds:
            weight *= law.theta[idx]
        tail = law.records[inds[0]][-1]
        for idx in inds[1:]:
            g = law.records[idx]
            gs.extend([tail+g[0],*g[1:-1]])
            tail = g[-1]
        count = sum(tuple(gs[i:i+r]) == h for i in range(len(law.records[inds[1]])-1))
        total += weight*count
    return total/law.b


def scalar_barrier(k):
    """A100's non-UD example; all-bias Kraft cannot detect this collision."""
    return [w for n in (3,4) for w in map(''.join,product('ab',repeat=n))
            if w.count('b')==1]+['aabb','abab','abba']+['b'*i+'a' for i in range(4,k)]


def test():
    words = [''.join(t) for k in range(1,4) for t in product('ab',repeat=k) if 'b' in t]
    count=events=0
    for mask in range(1,1<<len(words)):
        c=[w for i,w in enumerate(words) if mask>>i&1]
        if not ud(c):
            continue
        count+=1
        law=GapLaw(c)
        for r in (1,2):
            hs=list(product(range(law.maxgap+1),repeat=r))
            assert sum(map(law.event,hs))==1
            for h in hs:
                assert max(law.bounds(h)) <= 1-law.f,(c,h,law.bounds(h),1-law.f)
                events+=1
        if len(c)<=3:
            for h in product(range(3),repeat=3):
                assert law.event(h)==brute_event(law,h)
        law.event.cache_clear();law.next_words.cache_clear()
    print('exhaustive UD codes through length 3:',count,'event bounds:',events)
    rng=random.Random(59)
    for trial in range(150):
        c=[]
        pool=[''.join(t) for k in range(1,8) for t in product('ab',repeat=k) if 'b' in t]
        rng.shuffle(pool)
        for w in pool[:rng.randint(2,30)]:
            if ud(c+[w]):c.append(w)
        law=GapLaw(c)
        for _ in range(30):
            h=tuple(rng.randrange(law.maxgap+2) for _ in range(rng.randint(1,4)))
            assert max(law.bounds(h))<=1-law.f
        law.event.cache_clear();law.next_words.cache_clear()
    print('random exact UD event checks:',150*30)
    for k in (5,8,16,32):
        c=scalar_barrier(k);law=GapLaw(c)
        h=(0,)
        assert law.event(h)<Q(1,5)
        assert max(law.bounds(h))>1-law.f
        print('barrier',k,'F deficit',1-law.f,'v0',float(law.event(h)),
              'gap bound',float(max(law.bounds(h))))
        law.event.cache_clear();law.next_words.cache_clear()
    candidates=[]
    for n,target in [(3,12),(4,44)]:
        pool=[''.join(t) for t in product('ab',repeat=n) if len(set(t))==2]
        candidates.append([c for s in range(len(pool)+1) for c in combinations(pool,s)
                           if sum(2**w.count('a') for w in c)==target])
    assert tuple(map(len,candidates))==(10,652)
    assert not any(ud(a+b) for a in candidates[0] for b in candidates[1])
    print('weighted-profile barrier: all',len(candidates[0])*len(candidates[1]),'literal realizations rejected')


if __name__=='__main__':
    test()
