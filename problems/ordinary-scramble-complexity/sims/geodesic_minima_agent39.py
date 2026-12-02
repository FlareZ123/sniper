#!/usr/bin/env python3
"""Finite diagnostics for the weak-compatibility geodesic orientation theorem.
No external dependencies.  These checks supplement, not replace, the proof.
"""
from itertools import combinations
from random import Random
from collections import Counter


def le(x,y):
    return not x & ~y


def distance(x,y):
    return (x^y).bit_count()


def weak(n,rows):
    for X,Y,Z in combinations(rows,3):
        pats={((X>>u&1)<<2)|((Y>>u&1)<<1)|(Z>>u&1) for u in range(n)}
        if {0,3,5,6}<=pats or {1,2,4,7}<=pats:
            return False
    return True


def antichains(n):
    """All antichains of the n-element Boolean lattice."""
    def dfs(A,rem):
        yield A
        for i,x in enumerate(rem):
            yield from dfs(A+[x],[y for y in rem[i+1:] if not le(x,y) and not le(y,x)])
    return dfs([],list(range(1<<n)))


def classify(A):
    """Check every triple's betweenness; produce the geodesic or the square."""
    for a,b,c in combinations(A,3):
        assert any(le(x&y,z) and le(z,x|y) for x,y,z in [(a,b,c),(a,c,b),(b,c,a)])
    if len(A)<2:
        return 'small',A
    S,T=max(combinations(A,2),key=lambda st:distance(*st))
    W=S^T
    D=sorted([x^S for x in A],key=int.bit_count)
    assert all(le(x,W) for x in D)
    assert D[0]==0 and D[-1]==W
    if all(le(x,y) for x,y in zip(D,D[1:])):
        assert len(set(D))==len(D)
        return 'chain',[x^S for x in D]
    assert len(A)==4 and D[1]&D[2]==0 and D[1]|D[2]==W
    return 'square',A


def exhaustive():
    c=Counter()
    for n in range(1,6):
        for A in antichains(n):
            # Include an outside root and a common vertex in every row.
            A=[x | (1<<n) for x in A]
            c['antichains']+=1
            if not weak(n+2,A):
                continue
            c['weak']+=1
            kind,B=classify(A);c[kind]+=1
            if len(A)>4:
                c['long']+=1;assert kind=='chain'
    assert c['square']
    return c


def cutcost(X,E):
    return sum(w for u,v,w in E if bool(X>>u&1)!=bool(X>>v&1))


def cutlist(n,E):
    D=[(X,cutcost(X,E)) for X in range(2,1<<n,2)]
    lam=min(w for X,w in D)
    if not lam:return 0,0,[]
    d=(4*lam-1)//3
    return lam,d,[X for X,w in D if w<=d]


def minima(A):
    return [x for x in A if not any(y!=x and le(y,x) for y in A)]


def orientation_check(n,E,d,F,chosen,c):
    U=(1<<n)-1
    assert all(x&y for x,y in combinations(chosen,2))
    rooted=[X for X in chosen if not X&1]
    A=minima(rooted)
    if A:
        common=U
        for X in A:common&=X
        assert common
    kind,B=classify(A)
    c['orientations']+=1;c['minima']+=len(A);c[kind]+=1
    assert all(any(le(Y,X) for Y in A)==(X in rooted) for X in F)
    if len(A)>4:
        c['long']+=1;assert kind=='chain'
    if kind!='chain':return
    S,T=B[0],B[-1];W=S^T
    classes=[(int(bool(S>>u&1)),int(bool(T>>u&1))) for u in range(n)]
    cross=[(u,v,w) for u,v,w in E if classes[u]!=classes[v]]
    assert sum(w for u,v,w in cross)<=2*d
    fixed=set(u for u,v,w in cross)|set(v for u,v,w in cross)
    assert len(fixed)<=4*d
    # Replay marker relation and graph-gluing frontier, including all fixed names.
    switch={}
    for i,(X,Y) in enumerate(zip(B,B[1:]),1):
        for v in range(n):
            if (X^Y)>>v&1:
                assert v not in switch;switch[v]=i
    assert set(switch)=={v for v in range(n) if W>>v&1}
    for i,X in enumerate(B):
        reconstructed=0
        for v in range(n):
            if (S>>v&1) ^ (v in switch and switch[v]<=i):reconstructed|=1<<v
        assert X==reconstructed
        D=X^S
        frontier=[(u,v,w) for u,v,w in E if classes[u]==classes[v] and bool(D>>u&1)!=bool(D>>v&1)]
        assert sum(w for u,v,w in frontier)<=d
        c['frontiers']+=1
    # MSO upward closure uses marker cuts, not all D(c) in endpoint interval.
    assert all(any(le(Y,X) for Y in B)==(X in rooted) for X in F)


def exhaustive_orientations(n,E,d,F,c):
    U=(1<<n)-1
    def dfs(i,A):
        if i==len(F):
            orientation_check(n,E,d,F,A,c);return
        for X in (F[i],U^F[i]):
            if all(X&Y for Y in A):dfs(i+1,A+[X])
    dfs(0,[])


def graph_cases():
    rng=Random(3943);c=Counter()
    graphs=[]
    for n in range(2,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            graphs.append((n,[(u,v,1) for j,(u,v) in enumerate(pairs) if mask>>j&1]))
    for n in range(5,9):
        for _ in range(80):
            graphs.append((n,[(u,v,rng.randrange(1,16)) for u,v in combinations(range(n),2) if rng.random()<.6]))
    for n,E in graphs:
        lam,d,F=cutlist(n,E)
        if not lam:continue
        c['graphs']+=1;assert weak(n,F)
        assert len(F)<=1+(n-1)+((n-1)*(n-2))//2
        if len(F)<=16:exhaustive_orientations(n,E,d,F,c)
    # Odd cycles have arbitrary many positive minima for the longer-side choice.
    for m in range(2,21):
        n=2*m+1;U=(1<<n)-1
        E=[(i,(i+1)%n,1) for i in range(n)]
        # Every cheap nontrivial shore avoiding root is one interval in 1..n-1.
        F=[((1<<(j-i+1))-1)<<i for i in range(1,n) for j in range(i,n)]
        assert all(cutcost(X,E)==2 for X in F)
        A=[X if X.bit_count()>=m+1 else U^X for X in F]
        orientation_check(n,E,2,F,A,c)
        assert len(minima([X for X in A if not X&1]))==m
        # More general arbitrary maximal pairwise-intersecting orientations.
        for _ in range(5):
            F2=F[:];rng.shuffle(F2);A=[]
            for X in F2:
                opts=[Y for Y in (X,U^X) if all(Y&Z for Z in A)]
                assert opts
                A.append(rng.choice(opts))
            orientation_check(n,E,2,F,A,c)
    assert c['long']
    return c


if __name__=='__main__':
    print('antichain cases:',dict(exhaustive()))
    print('graph and orientation cases:',dict(graph_cases()))
