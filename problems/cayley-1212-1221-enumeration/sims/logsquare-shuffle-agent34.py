#!/usr/bin/env python3
"""Exact diagnostics for 1221 marked-triple recursive construction and common-cut count."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb, factorial
import random


def insert_min(w):
    n=len(w)
    for i in range(n+1):
        seen=set()
        for k in range(i,n+1):
            if k>i:
                x=w[k-1]
                if x in seen: break
                seen.add(x)
            for j in range(i,k+1):
                yield w[:i]+(0,)+w[i:j]+(0,)+w[j:k]+(0,)+w[k:]

@lru_cache(None)
def triples(n):
    if n==0: return ((),)
    return tuple(v for w in triples(n-1) for v in insert_min(tuple(x+1 for x in w)))


def is_saturated(w):
    """Compute parents and literal original-word avoidance, not abstract shielding."""
    n=len(w)//3
    assert len(w)==3*n
    p=[[] for _ in range(n)]
    for i,a in enumerate(w,1): p[a].append(i)
    assert all(len(q)==3 for q in p)
    p.append([0,-1,3*n+1])
    parent=[]
    for a,(f,m,l) in enumerate(p[:-1]):
        cs=[b for b,(g,_,h) in enumerate(p) if g<f<l<h]
        if min(cs)<a: return False
        parent.append(min(cs))
    e=[n]+[-1]*(3*n)+[n]
    for a,(f,m,l) in enumerate(p[:-1]):
        e[f]=e[l]=a
        e[m]=parent[a]
    for a,(f,m,l) in enumerate(p[:-1]):
        if any(c>1 for b,c in Counter(e[f+1:l]).items() if b>a): return False
    for a,(_,m,_) in enumerate(p[:-1]):
        witnesses=[b for b,(f,_,l) in enumerate(p[:-1]) if b<parent[a] and f<m<l]
        assert max(witnesses,key=lambda b:p[b][2])==a
    return True

@lru_cache(None)
def late_root(n):
    if n==1: return ((0,0,0),)
    return tuple((n-1,)+w+(n-1,n-1) for w in triples(n-1) if is_saturated(w))


def relabel(w,labels):
    return tuple(labels[x] for x in w)


def shuffle_ordered(w,v,forbidden=None):
    # Choose weakly increasing insertion gap indices for v (its order fixed).
    from itertools import combinations_with_replacement
    gaps=[i for i in range(len(w)+1) if i!=forbidden]
    for ins in combinations_with_replacement(gaps,len(v)):
        out=[]; j=0
        for i in range(len(w)+1):
            while j<len(v) and ins[j]==i:
                out.append(v[j]); j+=1
            if i<len(w): out.append(w[i])
        yield tuple(out)


def split_labels(n,l,m,s,r):
    low=tuple(range(l+m+s))
    for A in combinations(low,l):
        rem=tuple(x for x in low if x not in A)
        for B in combinations(rem,m):
            D=tuple(x for x in rem if x not in B)
            yield A,B,D,tuple(range(l+m+s,n-1))


def construct(l,m,s,r):
    n=1+l+m+s+r
    for A,B,D,C in split_labels(n,l,m,s,r):
        for a,b,d in product(late_root(l),late_root(m),late_root(s)):
            a=relabel(a[::-1],A) # early marker
            b=relabel(b,B)
            d=relabel(d,D) # late marker
            for u in shuffle_ordered(a,C[::-1],forbidden=1):
                for perm in permutations(C):
                    for v in shuffle_ordered(b,perm):
                        for w in shuffle_ordered(d,C,forbidden=3*s-1):
                            yield (n-1,)+u+v+w+(n-1,n-1)


def count_construction(l,m,s,r):
    n=1+l+m+s+r
    expect=comb(l+m+s,l)*comb(m+s,m)*len(late_root(l))*len(late_root(m))*len(late_root(s))*factorial(r)*comb(3*l+r-1,r)*comb(3*m+r,r)*comb(3*s+r-1,r)
    words=set()
    for w in construct(l,m,s,r):
        assert w not in words
        assert is_saturated(w),(l,m,s,r,w)
        words.add(w)
    assert len(words)==expect,(len(words),expect)
    return expect


def common_cut(r):
    # Count triple words with first 2r positions F/M, last r positions L.
    # Use independent pair-token enumeration with fixed decreasing F order.
    counts=[0]*r
    ans=0
    def rec(w,next_f):
        nonlocal ans
        if len(w)==2*r:
            f=[0]*r; m=[0]*r
            seen=set()
            for i,a in enumerate(w):
                if a in seen: m[a]=i
                else: f[a]=i; seen.add(a)
            for p in permutations(range(r)):
                L={a:i for i,a in enumerate(p)}
                if all(not (L[a]>L[b] and f[a]<m[b]) for a in range(r) for b in range(a+1,r)):
                    ans+=1
            return
        if next_f>=0:
            counts[next_f]=1; rec(w+(next_f,),next_f-1); counts[next_f]=0
        for a in range(r):
            if counts[a]==1:
                counts[a]=2; rec(w+(a,),next_f); counts[a]=1
    rec((),r-1)
    assert ans==factorial(2*r)//factorial(r+1),(r,ans)
    return ans


def random_construction(n,rng):
    if n<5: return rng.choice(late_root(n))
    r=rng.randint(1,n-4)
    q=n-1-r
    cuts=sorted(rng.sample(range(1,q),2)); l,m,s=cuts[0],cuts[1]-cuts[0],q-cuts[1]
    low=list(range(q)); rng.shuffle(low)
    A=tuple(sorted(low[:l])); B=tuple(sorted(low[l:l+m])); D=tuple(sorted(low[l+m:])); C=tuple(range(q,n-1))
    a=relabel(random_construction(l,rng)[::-1],A)
    b=relabel(random_construction(m,rng),B)
    d=relabel(random_construction(s,rng),D)
    def rnd_shuf(w,v,forbid):
        gaps=[i for i in range(len(w)+1) if i!=forbid]
        idx=sorted(rng.choices(gaps,k=len(v)))
        out=[]; j=0
        for i in range(len(w)+1):
            while j<len(v) and idx[j]==i:
                out.append(v[j]); j+=1
            if i<len(w): out.append(w[i])
        return tuple(out)
    p=list(C); rng.shuffle(p)
    return (n-1,)+rnd_shuf(a,C[::-1],1)+rnd_shuf(b,p,None)+rnd_shuf(d,C,3*s-1)+(n-1,n-1)

if __name__=='__main__':
    print('one-root late marker counts:',[len(late_root(i)) for i in range(1,6)])
    assert [len(late_root(i)) for i in range(1,6)]==[1,1,8,152,4984]
    print('common cut A-type counts:',[common_cut(i) for i in range(1,6)])
    total=0
    for l,m,s,r in [(1,1,1,1),(1,1,1,2),(1,1,1,3),(1,2,1,1),(2,1,2,1),(3,1,1,1),(1,3,1,1),(1,1,3,1),(2,2,1,2)]:
        c=count_construction(l,m,s,r); total+=c; print((l,m,s,r),c)
    rng=random.Random(34001221)
    for i in range(500):
        n=rng.randrange(5,101); w=random_construction(n,rng)
        assert is_saturated(w),(n,w)
    print('PASS',total,'distinct constructed diagrams + 500 seeded random recursive diagrams')
