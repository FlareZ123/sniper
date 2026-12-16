#!/usr/bin/env python3
"""Exact all-length two-row parity-group closure; Python standard library.
Row 0 has two active cut edges and row 1 one. Interior degree parity is
(1,0); active degree >=4 needs >=2,>=3 distinct interior neighbors.
A minimum shore has no exterior group of mass three.
"""
from collections import deque
from functools import lru_cache
from itertools import product

N = 2
ZERO = (0, 0)

@lru_cache(None)
def canonical(a):
    return min(tuple(sorted(tuple((x[i]-y[i])%4 for i in range(N))
                            for x in a)) for y in a)

@lru_cache(None)
def add(a,b):
    return canonical(tuple(sorted({tuple((x[i]+y[i])%4 for i in range(N))
                                   for x in a for y in b})))

@lru_cache(None)
def group(n,p):
    a=tuple(tuple((x[i]+(p if i==N-1 else 0))%4 for i in range(N))
            for x in product(*[range(min(3,k)+1) for k in n]) if sum(x)%2==p)
    assert a
    return canonical(a)

def check(min_mass):
    # Generator record: response, degree parity, exterior-stub counts
    # (saturated at 3), positive pair present, cross credit (cap 3),
    # exterior group present. Capping capacities >=6 to 4 or 5 preserves
    # all these data, since each capped coordinate is >=4 with same parity.
    G=set()
    for n in product(range(6),repeat=N):
        if sum(n)<min_mass:continue
        for p in range(2):
            G.add((group(n,p),tuple(k%2 for k in n),tuple(min(3,k) for k in n),
                   False,min(3,min(n)),True))
    for p in range(2):
        G.add((group((1,1),p),(1,1),(0,0),p==0,1,False))
        for i in range(N):
            n=tuple(2*int(j==i) for j in range(N))
            G.add((group(n,p),(0,0),(0,0),False,0,False))
    start=((ZERO,),(0,0),(0,0),False,0,False)
    seen={start};queue=deque([start]);bad=[]
    while queue:
        a,pa,ec,pp,C,rich=queue.popleft()
        if pa==(1,0) and ec[0]+pp>=2 and ec[1]+pp>=3 and C>=2 and rich:
            # This is every geometrically eligible nonfull response.
            assert min_mass==3 and len(a)==7
            bad.append((a,pa,ec,pp,C,rich))
        for b,pb,ed,qp,D,R in G:
            c=add(a,b)
            if len(c)==8:continue # full coset stays full
            q=(c,tuple(x^y for x,y in zip(pa,pb)),
               tuple(min(3,x+y) for x,y in zip(ec,ed)),pp|qp,min(3,C+D),rich|R)
            if q not in seen:seen.add(q);queue.append(q)
    assert (len(seen),len(bad))==((115,2) if min_mass==3 else (76,0))
    print('PASS minimum exterior mass',min_mass,'nonfull states',len(seen),
          'eligible nonfull',len(bad))

if __name__=='__main__':
    check(3);check(4)
