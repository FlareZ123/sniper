#!/usr/bin/env python3
"""Independent exact finite diagnostics for the many-unitary theorem.
No external packages; checks all small generating step sets, all equal-step
source sets in the theorem range, and actual inverse-subset BFS on random
small alphabets. The unbounded result is proved in the accompanying note.
"""
from collections import deque
from itertools import combinations
from math import gcd
from random import Random


def diameter(n, steps):
    ds = [-1]*n
    ds[0] = 0
    queue = deque([0])
    while queue:
        v = queue.popleft()
        for d in steps:
            u = (v-d) % n
            if ds[u] == -1:
                ds[u] = ds[v]+1
                queue.append(u)
    return None if -1 in ds else max(ds)


def source_cost(n, d, H):
    """Minimum cost of n-1 inverse expansions (DP over source sequences)."""
    dp = [0]*len(H)
    for _ in range(n-2):
        dp = [min(v+(r-d-s)%n for v, r in zip(dp, H)) for s in H]
    return n-1+min(dp)


def temporal(n, letters):
    """Earliest greedy infection; moving frame, unlimited same-phase closure."""
    full = (1 << n)-1
    targets = {(p+d)%n for p, d in letters}
    if gcd(n, *(d for _, d in letters)) > 1:
        return None
    best = (n-1)*n
    for x in targets:
        mask = 1 << x
        for t in range(best-n+2):
            prev = -1
            while prev != mask:
                prev = mask
                for p, d in letters:
                    y = (t+p)%n
                    if mask & (1 << ((y+d)%n)):
                        mask |= 1 << y
            if mask == full:
                best = min(best, t+n-1)
                break
    return best


def subset_bfs(n, letters):
    """Literal reverse subset graph BFS from all singleton target sets."""
    full = (1<<n)-1
    q = deque(1<<x for x in range(n))
    ds = {x: 0 for x in q}
    while q:
        mask = q.popleft()
        if mask == full:
            return ds[mask]
        images = [(mask>>1)|((mask&1)<<(n-1))]
        for p,d in letters:
            if mask & (1<<((p+d)%n)):
                images.append(mask | (1<<p))
            else:
                images.append(mask & ~(1<<p))
        for u in images:
            if u and u not in ds:
                ds[u] = ds[mask]+1
                q.append(u)
    return None


def in_range(n,m):
    return n >= 7 and 2 <= m <= (n//2 if n%2 else n//2-(1 if n%4==0 else 2))


def bound(n,m):
    d=next(d for d in range(m,n) if gcd(n,d)==1)
    return (n-2)*(n-d+1)-(m-2),d


def consecutive(n,H):
    return any(set(H)=={(r+i)%n for i in range(len(H))} for r in H)


def main():
    diameter_count=0
    no_pair_count=0
    for n in range(3,17):
        for m in range(2,n):
            for S in combinations(range(1,n),m):
                diam=diameter(n,S)
                if gcd(n,*S)>1:
                    assert diam is None
                    continue
                assert diam <= n//2, (n,S,diam)
                diameter_count+=1
                if all(gcd(n,a,b)>1 for a,b in combinations(S,2)):
                    no_pair_count+=1
                    assert diam <= n//2-1
    print('generating step sets',diameter_count,'no generating pair',no_pair_count,flush=True)
    # Explicit no-generating-pair example, which first occurs at n=30.
    assert diameter(30,(6,10,15))==7
    for n in (30,60,90,210):
        S=tuple(n//p for p in (2,3,5) if n%p==0)
        if gcd(n,*S)==1:
            assert all(gcd(n,a,b)>1 for a,b in combinations(S,2))
            assert diameter(n,S)<=n//2-1
    equal_count=0
    for n in range(7,17):
        for m in range(2,n):
            if not in_range(n,m):
                continue
            T,delta=bound(n,m)
            maxima=0
            for d in range(1,n):
                if gcd(n,d)>1:
                    continue
                # Normalize one source to zero; covers every cyclic class.
                for Hrest in combinations(range(1,n),m-1):
                    H=(0,)+Hrest
                    v=source_cost(n,d,H)
                    eq=d==delta and consecutive(n,H)
                    assert v<=T and (v==T)==eq,(n,m,d,H,v,T)
                    maxima+=eq
                    equal_count+=1
            assert maxima==m,(n,m,maxima)
    print('equal-step normalized source sets',equal_count,flush=True)
    rng=Random(9703724)
    random_count=0
    for n in range(7,14):
        for m in range(2,n):
            if not in_range(n,m): continue
            T,delta=bound(n,m)
            pool=[(p,d) for p in range(n) for d in range(1,n)]
            for _ in range(30):
                letters=rng.sample(pool,m)
                r=temporal(n,letters)
                b=subset_bfs(n,letters)
                assert r==b,(n,letters,r,b)
                if r is not None:
                    assert r<=T,(n,letters,r,T)
                    if len({d for p,d in letters})>1: assert r<=n*(n//2)
                    if r==T:
                        assert all(d==delta for p,d in letters)
                        assert consecutive(n,[p for p,d in letters])
                random_count+=1
            witness=[(p,delta) for p in range(m)]
            assert temporal(n,witness)==subset_bfs(n,witness)==T
    print('literal subset-BFS random crosschecks',random_count,flush=True)
    for m in range(2,8):
        print('n=16, m, extremum, displacement:',m,*bound(16,m))

if __name__=='__main__':
    main()
