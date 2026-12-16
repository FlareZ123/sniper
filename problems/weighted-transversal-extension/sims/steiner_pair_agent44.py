#!/usr/bin/env python3
"""Exact cyclic Steiner-pair witnesses for sharp uniform equality, r=3,5."""
from collections import Counter
from fractions import Fraction
from itertools import combinations

GENERATORS = {
    3: ([(0,1,3)], [(0,1,5)]),
    5: ([(0,1,2,3,5),(0,1,2,6,9),(0,1,2,7,8),(0,1,3,4,7),(0,1,3,6,8),(0,1,5,7,9)],
        [(0,1,2,3,9),(0,1,2,4,7),(0,1,2,5,6),(0,1,3,4,8),(0,1,3,5,7),(0,1,4,6,9)])
}

def check(r):
    n=2*r+1; s=r+1; X=set(range(n)); D={n,n+1}
    expand=lambda L:{tuple(sorted((x+i)%n for x in S)) for S in L for i in range(n)}
    A,B=map(expand,GENERATORS[r]); assert A.isdisjoint(B)
    all_r=set(combinations(range(n),r)); all_faces=set(combinations(range(n),r-1))
    for C in (A,B):
        counts=Counter(T for S in C for T in combinations(S,r-1))
        assert set(counts)==all_faces and set(counts.values())=={1}
        for T in all_r:
            assert sum(not(set(T)&set(S)) for S in C)==(T not in C)
    marked=A|B
    rows=[tuple(sorted(X-set(S))) for S in all_r-marked]
    rows += [S+(n,) for S in A]+[S+(n+1,) for S in B]
    def mask(S):return sum(1<<x for x in S)
    def minimal(rows):
        edges=list(map(mask,rows));out=set()
        for T in range(1<<(n+2)):
            if all(T&e for e in edges) and all(any(T&e==1<<x for e in edges) for x in range(n+2) if T>>x&1):out.add(T)
        return out
    old=minimal(rows);new=minimal(rows+[tuple(D)])
    expected_pure={mask(X-set(S)) for S in all_r-marked}
    expected_mixed={mask(set(S)|{n+1}) for S in A}|{mask(set(S)|{n}) for S in B}
    assert old==expected_pure|expected_mixed and new==expected_mixed
    W=lambda Z:sum((Fraction(1,s**T.bit_count()) for T in Z),Fraction(0))
    assert W(new)/W(old)==Fraction(2,s+1)
    assert set().union(*map(set,rows))==X|D
    print(f'r={r} n={n} blocks={len(A)}+{len(B)} rows={len(rows)} old={len(old)} pure={len(expected_pure)} new={len(new)} ratio={W(new)/W(old)} PASS')

if __name__=='__main__':
    for r in GENERATORS:check(r)
