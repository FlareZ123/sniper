#!/usr/bin/env python3
"""Exact unrestricted fractional-spread completions, h=3,5; no optimizer."""
from collections import Counter
from itertools import product
def span(cols):
    out=[0]
    for c in cols:out += [x^c for x in out]
    return out
def check(n):
    Q=1<<n; L=Q//2; R=Q*L; den=L; poly={2:7,3:11}[n]
    def mul(x,y):
        p=0
        while y:
            if y&1:p^=x
            y>>=1; x<<=1
            if x&Q:x^=poly
        return p
    M=[[mul(x,y) for y in range(Q)] for x in range(Q)]
    def tr(x):
        z=0
        for _ in range(n):z^=x;x=M[x][x]
        return z
    T=span([1] if n==2 else [2,4]);assert set(T)=={x for x in range(Q) if tr(x)==0}
    U=[frozenset((x,y,M[s][x],M[s][y]>>1) for x in T for y in range(Q)) for s in range(Q)]
    W=[frozenset((x,M[s][x],y,M[s][y]>>1) for x in T for y in range(Q)) for s in range(Q)]
    central=frozenset((0,b,b,d) for b in range(Q) for d in range(L))
    seeds=([(2,[0,0],[7]),(3,[0,0],[5])] if n==2 else
           [(3,[3,0,3],[19,26]),(4,[1,3,2],[7,2]),(6,[1,0,1],[19,2]),
            (7,[3,1,1],[9,7]),(2,[0,3,3],[21,3]),(5,[2,3,0],[6,29])])
    cover={central:den};assert len(central)==R
    for A in U+W:cover[A]=den//2
    for lam,G,CD in seeds:
        gs=span(G);cds=span(CD)
        B=frozenset((x,b,M[lam][b]^(cd//L),gs[b]^(cd%L))
                    for x,cd in zip(T,cds) for b in range(Q))
        O={frozenset((x,b^M[t][x],c^M[s][x],d^((M[s][b]^M[t][c]^M[M[s][t]][x])>>1))
                     for x,b,c,d in B) for s,t in product(range(Q),repeat=2)}
        assert len(O)==L*L and all(len(A)==R for A in O)
        for A in O:assert A not in cover;cover[A]=1
    zero=(0,0,0,0);points=Counter()
    for A,w in cover.items():
        assert len(A)==R and zero in A
        for v in A:
            if v!=zero:points[v]+=w
    assert len(points)==R*R-1 and set(points.values())=={den}
    assert sum(cover.values())==(R+1)*den
    S=set().union(*(U+W));S.remove(zero)
    assert all(not(A&S) for A in cover if A not in U+W)
    print(f"h={2*n-1} mass={Q} component support={2*Q} full support={len(cover)} weights={Counter(cover.values())} / {den}: PASS")
if __name__=="__main__":
    check(2);check(3)
