#!/usr/bin/env python3
"""Independent exact subset/set-partition search; no constructor from Agent 22."""
from functools import lru_cache
from itertools import product, combinations_with_replacement
from math import prod

def neighbors(shape):
    pts = list(product(*(range(n) for n in shape)))
    idx = {p:i for i,p in enumerate(pts)}
    masks = []
    for p in pts:
        m = 0
        for i,n in enumerate(shape):
            for v in range(n):
                if v != p[i]:
                    q = p[:i]+(v,)+p[i+1:]
                    m |= 1<<idx[q]
        masks.append(m)
    return masks

def exact(shape, D):
    adj = neighbors(shape)
    n = len(adj)
    if n > 20:
        raise ValueError('exact subset census capped at 20 vertices')
    full = (1<<n)-1
    if D == 0: return n
    candidates = [[] for _ in adj]
    for s in range(1,full+1):
        if s.bit_count() <= D: continue
        x = s
        while x:
            bit = x & -x
            i = bit.bit_length()-1
            if (adj[i]&s).bit_count() < D: break
            x ^= bit
        if x: continue
        reached = s&-s
        todo = reached
        while todo:
            b = todo&-todo
            todo ^= b
            add = adj[b.bit_length()-1]&s&~reached
            reached |= add
            todo |= add
        if reached != s: continue
        for i in range(n):
            if s>>i&1: candidates[i].append(s)
    minsize = min(s.bit_count() for c in candidates for s in c)
    for c in candidates: c.sort(key=int.bit_count)
    @lru_cache(None)
    def dp(s):
        if s == 0: return 0
        upper = s.bit_count()//minsize
        if not upper: return -n
        i = (s&-s).bit_length()-1
        best = -n
        for c in candidates[i]:
            if c&~s: continue
            best = max(best,1+dp(s^c))
            if best == upper: break
        return best
    return dp(full)

def greedy(shape,D):
    shape = sorted(shape,reverse=True)
    q = 0
    while q<len(shape) and D >= shape[q]-1:
        D-=shape[q]-1
        q+=1
    return shape[:q],shape[q:],D+1

def formula(shape,D):
    a,tail,h = greedy(shape,D)
    if h==1: return prod(tail)
    long = [n for n in tail if n>=h]
    short = [n for n in tail if n<h]
    p,r = divmod(prod(long),h)
    if not short: return p
    if len(short)==1:
        d=short[0]
        return d*p+max(r//(h-d+1),d//(h-r+1))
    if set(short)=={2}:
        t=len(short)
        a=h-r
        return 2**t*p+(2**(t-a) if r and a<=t else 0)
    return None

def majority_formula(shape):
    shape = sorted(shape,reverse=True)
    A=shape[0]
    T=(sum(n-1 for n in shape)+1)//2
    if T<=A-1: return prod(shape[1:])
    return formula(shape,T)

if __name__=='__main__':
    count=0; maj=0; multi=0
    for k in range(1,5):
        for shape in combinations_with_replacement(range(2,8),k):
            if prod(shape)>12: continue
            delta=sum(n-1 for n in shape)
            for D in range(delta+1):
                pred=formula(shape,D)
                if pred is not None:
                    actual=exact(shape,D)
                    assert actual==pred,(shape,D,actual,pred)
                    count+=1
                    _,tail,h=greedy(shape,D)
                    if sum(n<h for n in tail)>=2:multi+=1
            actual=exact(shape,(delta+1)//2)
            assert actual==majority_formula(shape),(shape,actual,majority_formula(shape))
            maj+=1
    print('Exact graph partition search:',count,'thresholds;',maj,'majority cases;',multi,'multi-short cases')
    for shape,D in [((4,2,2),2),((4,2,2),3),((5,2,2),2)]:
        pred=formula(shape,D)
        assert exact(shape,D)==pred,(shape,D,pred)
    print('Three larger exact graph checks pass (two binary short axes).')
