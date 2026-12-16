#!/usr/bin/env python3
"""Independent exact regression tests for A94's sharp prime-power constructions.
No reliance on A94's implementation. This tests examples, not the general proof.
"""
from collections import deque
from itertools import combinations

def rank1(n, letters):
    pairs = list(combinations(range(n), 2))
    idx = {p:i for i,p in enumerate(pairs)}
    rev = [[] for _ in pairs]
    seen = [False] * len(pairs)
    q = deque()
    for i, (x,y) in enumerate(pairs):
        for f in letters:
            a,b = f[x], f[y]
            if a == b:
                if not seen[i]:
                    seen[i] = True
                    q.append(i)
            else:
                j = idx[tuple(sorted((a,b)))]
                rev[j].append(i)
    while q:
        for i in rev[q.popleft()]:
            if not seen[i]:
                seen[i] = True
                q.append(i)
    return all(seen)

def family(p,k,t):
    r=p**k; n=r+t; d=p**(k-1)
    s,z=(0,1) if k==1 else (d,0)
    colors=tuple(range(r))+(s,)*t
    f=tuple((a+1)%r for a in colors)
    maps=[f]
    for j in range(k-1):
        def h(a):
            digit=a//(p**j)%p
            if p==2 and j==0:
                return a|1
            if p==2 and j==1:
                return a if a&1 else a-digit*2
            if j==0:
                return a-1 if digit==2 else a
            return a-digit*p**j
        maps.append(tuple(h(a) for a in colors))
    chain=[s]+list(range(r,n))+[z]
    for u,v in zip(chain,chain[1:]):
        maps.append(tuple(v if x==u else x for x in range(n)))
    assert len(set(maps))==t+k+1
    return n,maps

def main():
    num=deletions=0
    for p in (2,3,5,7,11,13,17,19):
        k=1
        while p**k <= 85:
            if p**k>=3:
                for t in (0,1,2,4,9,13):
                    n,maps=family(p,k,t)
                    assert rank1(n,maps), (p,k,t,'not sync')
                    for i in range(len(maps)):
                        assert not rank1(n,maps[:i]+maps[i+1:]), (p,k,t,i,'not essential')
                        deletions+=1
                    num+=1
            k+=1
    print(f'PASS: {num} constructions; {deletions} deletions')

if __name__=='__main__':main()
