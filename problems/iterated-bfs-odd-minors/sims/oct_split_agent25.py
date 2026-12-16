"""Independent exact finite diagnostics for split rank and the metric relaxation."""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from math import comb


def state(h, masks):
    return h, tuple(sorted(m for m in masks if m))


def delete_bit(m, v):
    return (m & ((1<<v)-1)) | ((m>>(v+1))<<v)


def project(m, keep):
    z = 0
    for i, v in enumerate(keep):
        if m & (1<<v):
            z |= 1<<i
    return z


@lru_cache(None)
def at_least(h, masks, r):
    if r <= 0:
        return True
    if not h or not masks or len(masks)==1 and masks[0]==(1<<h)-1:
        return False
    if r == 1:
        return True
    # Immediate deletion-to-clique bounds, independent of the new theorem.
    if min(h,len(masks)) < r:
        return False
    for v in range(h):
        if not at_least(*state(h-1,[delete_bit(m,v) for m in masks]),r-1):
            return False
        if not at_least(*state(h-1,[delete_bit(m,v) for m in masks if m & (1<<v)]),r-1):
            return False
    for a in set(masks):
        remaining=list(masks);remaining.remove(a)
        if not at_least(*state(h,remaining),r-1):
            return False
        keep=[v for v in range(h) if not a&(1<<v)]
        if not at_least(*state(len(keep),[project(m,keep) for m in remaining if m&a]),r-1):
            return False
    return True


def rank(h,masks):
    h,masks=state(h,masks)
    r=0
    while at_least(h,masks,r+1):
        r+=1
    return r


def metric_relaxation(t,D):
    # Fix terminal a=0, layer distance D. All but one terminal distances coincide.
    labels=set()
    for j in range(1,t):
        for d in range(2*D+1):
            v=[D]*t;v[j]=d;labels.add(tuple(v))
    for d in range((D+1)//2,2*D+1):
        labels.add((D,)+(d,)*(t-1))
    b=tuple(0 if i==1 else D for i in range(t))
    c=tuple(0 if i==2 else D for i in range(t))
    q=deque([b]);dist={b:0}
    while q:
        v=q.popleft()
        if v==c:
            return dist[v]
        for w in labels-dist.keys():
            if all(abs(x-y)<=1 for x,y in zip(v,w)):
                dist[w]=dist[v]+1;q.append(w)
    return None


if __name__=='__main__':
    checked=0;profiles=Counter()
    for h in range(1,5):
        for i in range(0,5):
            for masks in combinations_with_replacement(range(1<<h),i):
                r=rank(h,masks);checked+=1;profiles[h,r]+=1
                assert h>=r*(r+1)//2
                if r:
                    assert h*i>=2**(r-1)
                if r>=2:
                    assert i*comb(h-r*(r-1)//2,r-1)>=comb(h,r-1)
    print('PASS split profiles',checked,dict(profiles))
    for r in range(1,4):
        h=r*(r+1)//2
        masks=[sum(1<<j for j in c) for c in combinations(range(h),r) for _ in range(r+1)]
        assert at_least(h,tuple(sorted(masks)),r)
        assert not at_least(h,tuple(sorted(masks)),r+1)
        print('PASS exact sharp split',r,h,h+len(masks))
    checks=0
    for t in range(3,8):
        for D in range(3,31):
            assert metric_relaxation(t,D)==2*D-2
            checks+=1
    print('PASS metric relaxation',checks,'exact shortest label paths')
