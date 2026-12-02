#!/usr/bin/env python3
"""Exact regression for the 5/4 near-mincut two-anchor/two-chain theorem."""
from itertools import combinations, product
from random import Random
from collections import deque


def hamming(x,y):
    return (x^y).bit_count()


def pattern_cases():
    # Row restrictions to three hypothetical incomparable profile vertices.
    checked=antichains=triple=quad=0
    for mask in range(1<<8):
        rows=[s for s in range(8) if mask>>s&1]
        checked+=1
        if not all(any(s>>u&1 and not (s>>v&1) for s in rows) for u in range(3) for v in range(3) if u!=v): continue
        antichains+=1
        singles=[1<<u for u in range(3)]
        doubles=[7^s for s in singles]
        if all(s in rows for s in singles):
            used=singles; required=[7,1,2,4]; triple+=1
        elif all(s in rows for s in doubles):
            used=doubles; required=[0,3,5,6]; triple+=1
        else:
            missing1=[u for u in range(3) if singles[u] not in rows]
            missing2=[u for u in range(3) if doubles[u] not in rows]
            assert len(missing1)==len(missing2)==1 and missing1==missing2
            u,v=[z for z in range(3) if z!=missing1[0]]
            used=[singles[u],singles[v],doubles[u],doubles[v]]
            required=[0,15]+[sum((s>>w&1)<<j for j,s in enumerate(used)) for w in range(3)]
            quad+=1
        assert all(hamming(a,b)>=2 for a,b in combinations(required,2))
        assert len(set(required))==len(required)
    return checked,antichains,triple,quad


def cheap_splits(n,E,p=None):
    full=(1<<n)-1
    S=[]
    for X in range(2,full+1,2):
        c=sum(w for u,v,w in E if bool(X>>u&1)!=bool(X>>v&1))
        S.append((c,X))
    lam=min(c for c,X in S)
    if lam==0: return lam,[]
    if p is None: p=(5*lam-1)//4
    return lam,[X for c,X in S if c<=p]


def profiles(n,S,a,b):
    full=(1<<n)-1
    D=[X if X>>a&1 else full^X for X in S if bool(X>>a&1)!=bool(X>>b&1)]
    P=[sum((X>>u&1)<<i for i,X in enumerate(D)) for u in range(n)]
    return D,P


def incomparable(x,y):
    return bool(x&~y and y&~x)


def chains(n,S,a,b):
    D,P=profiles(n,S,a,b)
    # Width two poset => bipartite incomparability graph. Test constructive cover.
    U=[u for u in range(n) if u not in (a,b)]
    A={u:[v for v in U if incomparable(P[u],P[v])] for u in U}
    col={}
    for u in U:
        if u in col: continue
        col[u]=0; Q=[u]
        for v in Q:
            for w in A[v]:
                if w not in col: col[w]=1-col[v]; Q.append(w)
                else: assert col[w]!=col[v]
    L=[[a]+sorted([u for u in U if col[u]==c],key=lambda u:(-P[u].bit_count(),u))+[b] for c in (0,1)]
    for X in D:
        for l in L:
            B=[X>>u&1 for u in l]
            assert B==sorted(B,reverse=True)
    return len(D)


def orientations(n,S):
    full=(1<<n)-1
    A=[]; count=0
    # Enumerate consistent orientations for the small diagnostic instances only.
    def dfs(i):
        nonlocal count
        if i==len(S):
            count+=1
            for a in range(n):
                rooted=[X for X in A if not X>>a&1]
                core=full
                for X in rooted: core&=X
                assert core # rooted pairwise-intersection Helly
                if rooted:
                    b=(core&-core).bit_length()-1
                    assert all(X&((1<<a)|(1<<b)) for X in A)
            return
        for X in (S[i],full^S[i]):
            if all(X&Y for Y in A):
                A.append(X);dfs(i+1);A.pop()
    dfs(0);return count


def charge_tests():
    rng=Random(390125)
    cases=0
    # Required even-parity signature cells, plus arbitrary extra cells/vertices.
    for q,R in ((3,[0,3,5,6]),(4,[0,3,5,9,12])):
        for _ in range(1000):
            patterns=R+[rng.randrange(1<<q) for _ in range(rng.randrange(9))]
            edges=[(u,v,rng.randrange(1,8)) for u,v in combinations(range(len(patterns)),2) if rng.random()<.5]
            lhs=sum(w*((patterns[u] in R)+(patterns[v] in R)) for u,v,w in edges if patterns[u]!=patterns[v])
            rhs=sum(w*hamming(patterns[u],patterns[v]) for u,v,w in edges)
            assert lhs<=rhs;cases+=1
    return cases


def graph_cases():
    rng=Random(390125)
    graphs=[]
    for n in range(2,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            graphs.append((n,[(u,v,1) for i,(u,v) in enumerate(pairs) if mask>>i&1]))
    for n in range(4,9):
        for _ in range(60):
            graphs.append((n,[(u,v,rng.randrange(1,16)) for u,v in combinations(range(n),2) if rng.random()<.55]))
    # Exact comb realization at the old 6/5 boundary: weighted triangular prism.
    for t in (1,2,5,11):
        E=[(u,v,3*t) for B in ((0,1,2),(3,4,5)) for u,v in combinations(B,2)]+[(u,u+3,4*t) for u in range(3)]
        lam,S=cheap_splits(6,E,12*t)
        assert lam==10*t
        full=63
        F=set(S)|{full^X for X in S}
        assert 7 in F and all((1<<u)|(1<<(u+3)) in F for u in range(3))
        graphs.append((6,E))
    total=anchors=cuts=orients=0
    for n,E in graphs:
        lam,S=cheap_splits(n,E)
        if not lam: continue
        total+=1
        for a,b in combinations(range(n),2):
            cuts+=chains(n,S,a,b);anchors+=1
        if len(S)<=14:
            orients+=orientations(n,S)
    # Sharp 5/4 failure: 4-rim weighted wheel (rim 3t, spokes 2t).
    for t in (1,2,7):
        E=[(u,(u+1)%4,3*t) for u in range(4)]+[(u,4,2*t) for u in range(4)]
        lam,S=cheap_splits(5,E,10*t)
        assert lam==8*t
        _,P=profiles(5,S,0,2)
        assert all(incomparable(P[u],P[v]) for u,v in combinations((1,3,4),2))
    return total,anchors,cuts,orients


if __name__=='__main__':
    print('pattern families/antichains/triple/quad:',*pattern_cases())
    print('charge tests:',charge_tests())
    print('graphs/anchor pairs/split cell checks/consistent orientations:',*graph_cases())
