#!/usr/bin/env python3
"""Literal synchronous perfect-matching completion for K(2r,2,r)."""
from functools import lru_cache
from itertools import combinations

def prop(n, burned):
    adj = [0]*n
    for a,b in burned:
        adj[a] |= 1<<b
        adj[b] |= 1<<a
    @lru_cache(None)
    def perfect(mask):
        if mask == 0: return True
        x = mask & -mask
        v = x.bit_length()-1
        opts = adj[v] & (mask ^ x)
        while opts:
            y = opts & -opts
            opts ^= y
            if perfect(mask ^ x ^ y): return True
        return False
    allmask = (1<<n)-1
    return {e for e in combinations(range(n),2) if e in burned or perfect(allmask ^ (1<<e[0]) ^ (1<<e[1]))}

def schedule(r):
    n=2*r
    allv=set(combinations(range(n),2))
    seeds=[(i,r+i) for i in range(r-1)] + [(0,r+j) for j in range(1,r)] + [(0,1)] + [None,None]
    burned=set(); sizes=[]; actual=[]
    for t,source in enumerate(seeds,1):
        if burned == allv: break
        if source is None or source in burned: source=min(allv-burned)
        assert source not in burned
        actual.append(source)
        burned=prop(n,burned) | {source}
        sizes.append(len(burned))
        if t==n-1:
            assert all((i,r+j) in burned for i in range(r) for j in range(r-1))
            assert (r-1,2*r-1) in burned
        if t==n:
            assert all((i,r+j) in burned for i in range(r) for j in range(r))
            assert all(e in burned for e in combinations(range(r,n),2))
    assert burned == allv and len(actual)==n+1, (r,sizes)
    return sizes

if __name__=='__main__':
    for r in range(3,12):
        sizes=schedule(r)
        print(f'r={r} rounds={len(sizes)} vertices={sizes[-1]} last4={sizes[-4:]} PASS')
