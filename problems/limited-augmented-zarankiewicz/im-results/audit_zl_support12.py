#!/usr/bin/env python3
"""Independent exact enumeration of all relevant occupied-hole subsets."""
from itertools import combinations
from gen_zl_support12 import CASES, graph

for m,n,rows,k,witness in CASES:
    H,E=graph(m,n,rows)
    base={i*n+j for i in range(m) for j in range(n) if rows[i]>>j&1}
    assert all((rows[i]&rows[j]).bit_count()<=1 for i,j in combinations(range(m),2))
    assert len(base)==(n*(n-1)//2+3*m)//2
    spec=[((1<<u)|(1<<v),bad) for u,v,bad in E]
    total=noisolate=0
    for occ in combinations(range(len(H)),2*k):
        x=sum(1<<j for j in occ);s=0
        for ends,bad in spec:
            if ends&x==ends and all(f&x!=f for f in bad):s|=ends
        total+=1
        noisolate+=(s==x)
    assert noisolate==0
    if witness:
        U=[a for pair in witness for a in pair]
        assert len(U)==len(set(U))==2*(k-1) and not base.intersection(U)
        O=base|set(U)
        for u,v in witness:
            assert u in H and v in H
            i,j=divmod(u,n);p,q=divmod(v,n)
            assert i!=p and j!=q
            assert not {i*n+q,p*n+j}<=O
            for a in range(m):
                for b in range(n):
                    if a not in (i,p) and b not in (j,q):
                        assert not {a*n+b,a*n+j,a*n+q,i*n+b,p*n+b}<=O
    print(f'{m}x{n} {rows}: {total} subsets, {noisolate} without an isolated endpoint; witness checked={witness is not None}',flush=True)
