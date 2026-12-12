#!/usr/bin/env python3
"""Independent exact diagnostics for deficit budgets and neutral epochs.

Enumerates every literal labelled triple word through n=4, checks the
minimum-container shielding species, and tests every deletion-prefix
root/component budget and leaf charge. Separately tests the neutral transfer
by literal small state transitions and its closed factorial-moment formula.
"""
from itertools import product
from functools import lru_cache
from math import comb


def triples(n):
    # Each letter has three identical occurrences in the triple-labelled word.
    if n==0:
        yield ()
        return
    def rec(counts, word):
        if len(word)==3*n:
            yield tuple(word); return
        for i in range(n):
            if counts[i]<3:
                counts[i]+=1; word.append(i)
                yield from rec(counts,word)
                word.pop(); counts[i]-=1
    yield from rec([0]*n,[])


def diagram(word,n):
    pos=[[] for _ in range(n)]
    for i,a in enumerate(word): pos[a].append(i)
    F=[p[0] for p in pos]; M=[p[1] for p in pos]; L=[p[2] for p in pos]
    parent=[]
    for a in range(n):
        co=[b for b in range(n) if F[b]<F[a]<L[a]<L[b]]
        if any(b<a for b in co): return None
        parent.append(min(co,default=n))
    def descendant(a,b):
        while a<b: a=parent[a]
        return a==b
    for b in range(n):
        for a in range(parent[b]):
            if F[a]<M[b]<L[a] and not descendant(a,b): return None
    deficit=sum(not any(F[b]<x<L[b] for b in range(a)) for a in range(n) for x in (F[a],L[a]))
    return F,M,L,parent,deficit


def prefix(F,L,m):
    roots=[a for a in range(m) if not any(F[b]<F[a]<L[a]<L[b] for b in range(m))]
    roots.sort(key=lambda a:F[a]); r=len(roots)
    c=0; end=-1
    for a in roots:
        if F[a]>end: c+=1
        end=max(end,L[a])
    # Goodness: every maximal interval has a private interval of positive length.
    for a in roots:
        points=sorted({F[b] for b in roots}|{L[b] for b in roots})
        assert any(F[a]<=x<y<=L[a] and sum(F[b]<=x<y<=L[b] for b in roots)==1 for x,y in zip(points,points[1:]))
    return roots,r,c


def check_diagrams():
    total=valid=prefixes=0
    for n in range(1,5):
        for w in triples(n):
            total+=1; d=diagram(w,n)
            if d is None: continue
            valid+=1; F,M,L,pa,D=d
            leaves=len(set(range(n))-set(pa))
            oldr=oldc=Dj=0; births=zleaf=uleaf=exceptions=0
            for a in range(n):
                roots,r,c=prefix(F,L,a+1)
                f=sum(not any(F[b]<x<L[b] for b in range(a)) for x in (F[a],L[a]))
                Dj+=f; prefixes+=1
                assert r+c<=Dj
                s=oldr+1-r
                leaf=a not in pa
                assert leaf==(s==0)
                if c>oldc:
                    assert c==oldc+1 and f==2 and leaf
                    births+=1
                if leaf and f==0:
                    assert c<oldc; zleaf+=1
                if leaf and f==1: uleaf+=1
                if f!=0 or r!=oldr or c!=oldc: exceptions+=1
                oldr,oldc=r,c
            assert Dj==D and leaves==births+zleaf+uleaf
            assert leaves+oldc<=D and exceptions<=3*D
    print('Literal triples:',total,'valid:',valid,'deletion prefixes:',prefixes)


def B(p,m): return comb(p+m-1,m)


def literal(p,sigma,m):
    @lru_cache(None)
    def rec(p,j):
        if j==len(sigma):
            ans=1
            for x,y in zip(p,m): ans*=B(x,y)
            return ans
        h=sigma[j]; ans=0
        for a in range(1,p[h-1]+1):
            for b in range(1,p[h+1]+1):
                q=list(p);q[h-1]=a;q[h]+=1;q[h+1]=b
                ans+=p[h]*rec(tuple(q),j+1)
        return ans
    return rec(tuple(p),0)


def formula(p,sigma,m):
    degree=list(m); ans=1
    for h in reversed(sigma):
        for i in (h-1,h,h+1): degree[i]+=1
        ans*=degree[h]
    for x,y in zip(p,degree): ans*=B(x,y)
    return ans


def check_moments():
    tests=0
    for r in (3,4,5):
        for n in range(6):
            for sigma in product(range(1,r-1),repeat=n):
                for p in ((1,)*r, tuple(1+(i%3) for i in range(r))):
                    for m in ((0,)*r, tuple(i%3 for i in range(r))):
                        assert literal(p,sigma,m)==formula(p,sigma,m)
                        tests+=1
    print('Neutral factorial-moment exact comparisons:',tests)

def check_overlap():
    n=0
    for p,o,l,m in product(range(1,7),range(1,7),range(6),range(6)):
        left=sum(B(a,l)*B(o+p-a+1,m) for a in range(1,p+1))
        right=sum(B(p,l+v+1)*B(o,m-v) for v in range(m+1))
        assert left==right
        n+=1
    print('Coupled overlap-drop identities:',n)

if __name__=='__main__':
    check_diagrams();check_moments();check_overlap()
