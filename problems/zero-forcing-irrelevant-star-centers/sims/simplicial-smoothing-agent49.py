#!/usr/bin/env python3
"""Exact replay of simultaneous simplicial witnesses and irrelevant smoothing.
Uses only the Python standard library. All labeled graphs through order five,
seeded graphs through order eleven, and selected sharp families.
"""
from itertools import combinations
import random


def close(a, blue, with_forces=False):
    n=len(a); allv=(1<<n)-1; seq=[]
    while True:
        for u in range(n):
            if blue>>u&1:
                w=a[u]&~blue
                if w and not w&(w-1):
                    blue|=w; seq.append((u,w.bit_length()-1)); break
        else:
            return (blue,seq) if with_forces else blue
        if blue==allv:return (blue,seq) if with_forces else blue


def minimize(a,S):
    allv=(1<<len(a))-1
    assert close(a,S)==allv
    for v in range(len(a)):
        if S>>v&1 and close(a,S^(1<<v))==allv:S^=1<<v
    return S


def simplicial(a,v):
    N=a[v]
    return all(not(N>>u&1) or not((N^(1<<u))&~a[u]) for u in range(len(a)))


def one_witness(a,v):
    allv=(1<<len(a))-1; S=minimize(a,allv)
    while not(S>>v&1):
        _,seq=close(a,S,True)
        starts=sum(1<<u for u,_ in seq)
        ends=allv^starts
        assert ends>>v&1 and close(a,ends)==allv
        T=minimize(a,ends)
        if not(T>>v&1):assert T.bit_count()<S.bit_count()
        S=T
    F=allv^close(a,S^(1<<v))
    assert F>>v&1 and close(a,(allv^F)|(1<<v))==allv
    return F


def induced(a,Q):
    ix=[v for v in range(len(a)) if Q>>v&1]
    return ix,[sum((1<<j) for j,w in enumerate(ix) if a[v]>>w&1) for v in ix]


def simultaneous(a,L):
    allv=(1<<len(a))-1; F=0; treated=0
    for v in range(len(a)):
        if not L>>v&1:continue
        assert simplicial(a,v)
        treated|=1<<v
        if F>>v&1:pass
        elif a[v]&F:
            assert (a[v]&F).bit_count()>=2
            F|=1<<v
        else:
            Q=sum(1<<w for w in range(len(a)) if not(F>>w&1 or a[w]&F))
            ix,b=induced(a,Q)
            E=one_witness(b,ix.index(v))
            F|=sum(1<<w for i,w in enumerate(ix) if E>>i&1)
        assert F&treated==treated
        assert all(F>>w&1 or (a[w]&F).bit_count()!=1 for w in range(len(a)))
        assert close(a,(allv^F)|treated)==allv
    return F


def minimal_forts(a):
    fs=[]
    for F in range(1,1<<len(a)):
        if any(f&F==f for f in fs):continue
        if all(F>>i&1 or (N&F).bit_count()!=1 for i,N in enumerate(a)):fs.append(F)
    return fs


def smooth(a,x):
    u,v=[i for i in range(len(a)) if a[x]>>i&1]
    b=a.copy();b[u]|=1<<v;b[v]|=1<<u
    ix,c=induced(b,((1<<len(a))-1)^(1<<x))
    return ix,c,u,v


def lift(F,ix):return sum(1<<w for j,w in enumerate(ix) if F>>j&1)


def check(a,rng,all_subsets):
    n=len(a); fs=minimal_forts(a); relevant=0
    for f in fs:relevant|=f
    simp=sum(1<<i for i in range(n) if simplicial(a,i))
    assert simp&~relevant==0
    L=simp; ns=0
    while L:
        simultaneous(a,L);ns+=1
        if all_subsets:L=(L-1)&simp
        else:break
    if not all_subsets:
        for _ in range(4):
            L=simp&rng.randrange(1<<n)
            if L:simultaneous(a,L);ns+=1
    X=[]; nsmooth=0; Xedge=[]
    for x,N in enumerate(a):
        if N.bit_count()!=2 or relevant>>x&1:continue
        X.append(x);ix,b,u,v=smooth(a,x)
        assert not(a[u]>>v&1)
        assert relevant>>u&1 and relevant>>v&1
        assert all((F>>u&1)==(F>>v&1) for F in fs)
        assert {lift(F,ix) for F in minimal_forts(b)}==set(fs)
        Xedge.append((u,v));nsmooth+=1
    # Edges are simple and form a linear forest, using disjoint-set checks.
    parent=list(range(n));deg=[0]*n
    def root(u):
        while parent[u]!=u:u=parent[u]
        return u
    for u,v in Xedge:
        assert u not in X and v not in X and root(u)!=root(v)
        parent[root(u)]=root(v);deg[u]+=1;deg[v]+=1
    assert max(deg,default=0)<=2
    disjoint=all(not(F&G) for i,F in enumerate(fs) for G in fs[:i])
    if disjoint:assert max(deg,default=0)<=1
    if X:
        b=a.copy()
        for u,v in Xedge:b[u]|=1<<v;b[v]|=1<<u
        ix,c=induced(b,((1<<n)-1)^sum(1<<x for x in X))
        assert {lift(F,ix) for F in minimal_forts(c)}==set(fs)
    return ns,nsmooth,len(Xedge),int(disjoint)


def graph(n,edges):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return a


def main():
    rng=random.Random(492026); stats=[0]*4; ng=0
    def trial(a,exhaustive):
        nonlocal ng,stats
        s=check(a,rng,exhaustive);stats=[x+y for x,y in zip(stats,s)];ng+=1
    for n in range(1,6):
        es=list(combinations(range(n),2))
        for m in range(1<<len(es)):
            trial(graph(n,[e for j,e in enumerate(es) if m>>j&1]),True)
    for _ in range(2000):
        n=rng.randrange(6,12);p=rng.uniform(.05,.95)
        trial(graph(n,[e for e in combinations(range(n),2) if rng.random()<p]),False)
    # Two cycles with length-two bridge; each case supplies an irrelevant midpoint.
    for p in range(3,8):
        for q in range(3,8):
            a=graph(p+q+1,[(i,(i+1)%p) for i in range(p)]+[(p+i,p+(i+1)%q) for i in range(q)]+[(0,p+q),(p,p+q)])
            assert not any(F>>(p+q)&1 for F in minimal_forts(a))
            trial(a,False)
    print('PASS graphs',ng,'simultaneous witnesses',stats[0],'single smoothings',stats[1],'linear-forest edges',stats[2],'disjoint families',stats[3])

if __name__=='__main__':main()
