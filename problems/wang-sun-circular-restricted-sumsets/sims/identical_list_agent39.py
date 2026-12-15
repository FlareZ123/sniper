#!/usr/bin/env python3
"""Exact finite regression for the universal multiset proof, not a proof by enumeration."""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations

def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n + 1):
            for tail in comps(n-i,k-1):
                yield (i,)+tail

def arrange_cycle(v):
    n=sum(v)
    x=max(range(len(v)),key=v.__getitem__)
    r=v[x]
    if 2*r>n:
        return None
    bins=[[] for _ in range(r)]
    j=0
    for a,c in enumerate(v):
        if a==x:
            continue
        for _ in range(c):
            bins[j%r].append(a)
            j+=1
    assert all(bins)
    return [a for b in bins for a in [x]+b]

def arrange_path(v):
    n=sum(v)
    if 2*max(v)>n+1:
        return None
    if 2*max(v)<=n:
        return arrange_cycle(v)
    x=max(range(len(v)),key=v.__getitem__)
    others=[a for a,c in enumerate(v) if a!=x for _ in range(c)]
    return [a for y in others for a in (x,y)]+[x]

def pair_split(v):
    n=sum(v); assert n%2==0
    if n==0:
        return []
    m=n//2
    if max(v)>m:
        return None
    w=[a for a,c in enumerate(v) for _ in range(c)]
    pairs=list(zip(w[:m],w[m:]))
    assert all(a!=b for a,b in pairs)
    return pairs

def odd_split(v, cycle):
    n=sum(v); assert n%2==1 and n>=3
    m=n//2
    if max(v)>m+(not cycle):
        return None
    w=list(v)
    if cycle:
        selected=[a for a,c in enumerate(v) if c==m]
        for a,c in enumerate(v):
            if len(selected)==3:
                break
            if c and a not in selected:
                selected.append(a)
        assert len(selected)==3 and len(set(selected))==3
    else:
        selected=[max(range(len(v)),key=v.__getitem__)]
    for a in selected:
        w[a]-=1
    pairs=pair_split(w)
    assert pairs is not None
    return pairs, selected

def proper(w, cycle):
    return all(a!=b for a,b in zip(w,w[1:])) and (not cycle or w[0]!=w[-1])

def profile(w,k):
    c=Counter(w)
    return tuple(c[i] for i in range(k))

def addset(X,Y,mod):
    return {tuple((a+b)%p for a,b,p in zip(x,y,mod)) for x in X for y in Y}

def minkowski(X,t,mod):
    R={tuple(0 for _ in mod)}
    for _ in range(t):
        R=addset(R,X,mod)
    return R

def word_sum(w,A,mod):
    return tuple(sum(A[a][i] for a in w)%p for i,p in enumerate(mod))

def test():
    count=0
    for k in range(1,8):
        for n in range(2,15):
            for v in comps(n,k):
                for cycle, arr in ((False,arrange_path),(True,arrange_cycle)):
                    w=arr(v)
                    assert (w is not None)==(max(v)<=((n if cycle else n+1)//2)),(v,cycle)
                    if w is not None:
                        assert proper(w,cycle) and profile(w,k)==v,(v,w)
                    if n%2==0:
                        pairs=pair_split(v)
                        assert (pairs is not None)==(w is not None)
                        if pairs is not None:
                            assert profile([a for p in pairs for a in p],k)==v
                    else:
                        split=odd_split(v,cycle)
                        assert (split is not None)==(w is not None)
                        if split is not None:
                            pairs,one=split
                            assert profile([a for p in pairs for a in p]+one,k)==v
                    count+=1
    print("Constructive profile/partition checks:",count)
    count=0
    for k in range(1,5):
        for n in range(2,9):
            words=[tuple(w) for w in product(range(k),repeat=n)]
            for cycle in (False,True):
                literal={profile(w,k) for w in words if proper(w,cycle)}
                capped={v for v in comps(n,k) if max(v)<=((n if cycle else n+1)//2)}
                assert literal==capped
                count+=1
    print("Literal word/profile set equalities:",count)
    count=0
    for mod in ((3,),(5,),(7,),(2,3),(3,3),(3,5)):
        universe=list(product(*(range(p) for p in mod)))
        p=min(min(q for q in range(2,t+1) if t%q==0) for t in mod)
        for k in range(1,min(4,len(universe))+1):
            for A in combinations(universe,k):
                B={word_sum(w,A,mod) for w in combinations(range(k),2)}
                D={word_sum(w,A,mod) for w in combinations(range(k),3)}
                for n in range(2,7):
                    m=n//2
                    even=minkowski(B,m,mod)
                    if n%2:
                        expectL=addset(even,set(A),mod)
                        expectC=addset(minkowski(B,m-1,mod),D,mod)
                    else:
                        expectL=expectC=even
                    words=[w for w in product(range(k),repeat=n) if proper(w,False)]
                    L={word_sum(w,A,mod) for w in words}
                    C={word_sum(w,A,mod) for w in words if w[0]!=w[-1]}
                    assert (L,C)==(expectL,expectC),(mod,A,n)
                    assert len(L)>=min(p,n*(k-2)+1+n%2)
                    assert len(C)>=min(p,n*(k-2)+(-1)**n*(1+n%2))
                    count+=1
    print("Literal group image identity/bound checks:",count)

    pts=[(F(0),F(0)),(F(1,3),F(1,4)),(F(1,2),F(1,2)),(F(5,6),F(7,8)),(F(1),F(1))]
    def pl(t,points):
        z=t//1; x=t-z
        for (u,y),(v,w) in zip(points,points[1:]):
            if u<=x<=v:
                return z+y+(x-u)*(w-y)/(v-u)
        raise AssertionError(t)
    h=lambda t:pl(t,pts)
    hi=lambda t:pl(t,[(y,x) for x,y in pts])
    S=lambda t:t+F(1,2)
    Si=lambda t:t-F(1,2)
    T=lambda t:h(hi(t)+F(1,3))
    Ti=lambda t:h(hi(t)-F(1,3))
    a=lambda t:Ti(S(t))
    b=lambda t:Si(T(T(t)))
    assert S(T(F(0)))==F(3,4) and T(S(F(0)))==F(7,8)
    for i in range(-120,121):
        t=F(i,60)
        assert T(T(T(t)))==t+1==S(S(t))
        assert a(b(t))==T(t)
        assert a(b(a(t)))==S(t)==b(a(b(t)))
    print("Explicit noncommutative maps: exact rational checks passed")

if __name__=="__main__":
    test()
