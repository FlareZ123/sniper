#!/usr/bin/env python3
"""Exact point, pair, dual and complement checks; no external libraries."""
from collections import Counter
from itertools import combinations
import sys
MOD={2:7,3:11,4:19,5:37,6:67,7:131,8:283}
def span(cols):
    v=[0]
    for c in cols: v += [x^c for x in v]
    return v
def check(n):
    q=1<<n; L=q//2; R=q*L
    def mul(a,b):
        c=0
        while b:
            if b&1:c^=a
            b>>=1; a<<=1
            if a&q:a^=MOD[n]
        return c
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    def tr(a):
        z=0
        for _ in range(n):z^=a;a=M[a][a]
        assert z in (0,1)
        return z
    T=[x for x in range(q) if tr(x)==0]
    U=[frozenset((x,y,M[s][x],M[s][y]>>1) for x in T for y in range(q)) for s in range(q)]
    W=[frozenset((x,M[s][x],y,M[s][y]>>1) for x in T for y in range(q)) for s in range(q)]
    zero=(0,0,0,0)
    assert all(len(A)==R and zero in A for A in U+W)
    assert len(set(U+W))==2*q
    for C in (U,W):assert all(len(A&B)==2 for A,B in combinations(C,2))
    assert all(len(A&B)==L for A in U for B in W)
    cnt=Counter(v for A in U+W for v in A if v!=zero)
    assert len(cnt)==q*(R-1) and set(cnt.values())=={2}
    S=set()
    inv={x:next(y for y in range(q) if M[x][y]==1) for x in range(1,q)}
    for x in T:
        for b in range(q):
            for c in range(q):
                if not x:
                    if bool(b)^bool(c):S.update((x,b,c,d) for d in range(L))
                else:S.add((x,b,c,M[M[b][c]][inv[x]]>>1))
    assert S==set(cnt)
    dualU=[frozenset((M[s][y]>>1,M[s][z],y,z) for z in T for y in range(q)) for s in range(q)]
    dualW=[frozenset((M[s][y]>>1,y,M[s][z],z) for z in T for y in range(q)) for s in range(q)]
    for C,D in zip(U+W,dualU+dualW):
        basis=[]; seen={zero}
        for v in sorted(C):
            if v not in seen:
                basis.append(v)
                seen|={tuple(a^b for a,b in zip(v,w)) for w in seen}
        assert len(basis)==2*n-1 and seen==C and len(D)==R
        for a,b,c,d in D:
            for x,y,z,t in basis:
                assert tr(M[x][a<<1]^M[y][b]^M[z][c]^M[t<<1][d])==0
    dcnt=Counter(v for A in dualU+dualW for v in A if v!=zero)
    assert len(dcnt)==len(cnt) and set(dcnt.values())=={2}
    if n in (3,4):
        X,C,D=(([2,4],[4,6],[1,2]) if n==3 else ([1,2,4],[0,0,0],[3,5,7]))
        xs,cs,ds=span(X),span(C),span(D)
        assert set(xs)==set(T)
        comp={(x,b,(b if n==3 else M[b][b])^c,d)
              for x,c,d in zip(xs,cs,ds) for b in range(q)}
        assert len(comp)==R and not comp&S
        print("full-rank complement example: PASS")
    print(f"n={n} h={2*n-1} mass={q} support={2*q} covered={len(cnt)}: PASS")
if __name__=="__main__":
    for n in map(int,sys.argv[1:] or ["2","3","4","5","6"]):check(n)
