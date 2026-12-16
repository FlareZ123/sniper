#!/usr/bin/env python3
"""Literal finite diagnostics for bounded-height anti-palindromic paths."""
from collections import Counter, defaultdict
from itertools import product
import random


def walks(length, start=0):
    if length == 0:
        yield (start,)
    else:
        for nxt in (start-1, start+1):
            if 0 <= nxt <= 3:
                for tail in walks(length-1, nxt):
                    yield (start,) + tail


def full_word(half):
    heights = half + half[-2::-1]
    return tuple((1+b-a)//2 for a,b in zip(heights, heights[1:]))


def deck(word, s):
    return Counter(sum(word[i:i+s]) for i in range(len(word)-s+1))


def decode(word):
    n=len(word); half=[0]
    for k in range(1,n//2+1):
        s=n-k
        diffs=Counter({2*j-s:c for j,c in deck(word,s).items()})
        for i in range(1,k):
            diffs[half[k-i]-half[i]]-=1
        rem=list((+diffs).elements())
        assert len(rem)==2 and rem[0]+rem[1]==0
        half.append(abs(rem[0]))
    return full_word(tuple(half))


def orientation_deck(a):
    return tuple(sum(x!=y for x,y in zip(a,a[k:])) for k in range(1,len(a)))


def orbit(a):
    return min(a,tuple(1-x for x in a))


def check():
    f=[0,1]
    for _ in range(20):f.append(f[-1]+f[-2])
    for L in range(2,17,2):
        assert sum(w[-1]==0 for w in walks(L))==f[L-1]
    words=sizes=0
    for r in range(1,13):
        for h in walks(r):
            w=full_word(h);n=len(w)
            assert all(w[i]+w[-1-i]==1 for i in range(n))
            assert decode(w)==w
            for s in range(1,n+1):
                d=deck(w,s);support={2*j-s for j in d}
                assert support<=({-2,0,2} if s%2==0 else {-3,-1,1,3})
                assert all(d[j]==d[s-j] for j in d)
                sizes+=1
            words+=1
    # Full binary enumeration checks that sentinel-prefix examples have no
    # equicomposable rivals except reversal (at small feasible orders).
    sentinel_checks=0
    for n in (12,14,16):
        r=n//2;sentinel=(0,1,2,3,2,1,0)
        candidates={}
        for tail in walks(r-6):
            w=full_word(sentinel+tail[1:]);key=tuple(tuple(sorted(deck(w,s).items())) for s in range(1,n+1))
            candidates[key]=w
        for b in product((0,1),repeat=n):
            if sum(b)!=r:continue
            # Necessary first moment condition, proved analytically.
            if not all(b[i]+b[-1-i]==1 for i in range(r)):continue
            key=tuple(tuple(sorted(deck(b,s).items())) for s in range(1,n+1))
            if key in candidates:
                assert b in (candidates[key],candidates[key][::-1]);sentinel_checks+=1
        assert sentinel_checks>0
    # Exact coordinate Lipschitz diagnostics (including all full deck sizes).
    rng=random.Random(6005);block_checks=0
    L=8;pool=[h for h in walks(L) if h[-1]==0]
    for _ in range(200):
        blocks=[rng.choice(pool) for _ in range(4)]
        other=blocks[:];other[rng.randrange(len(blocks))]=rng.choice(pool)
        def make(xs):
            h=(0,)
            for x in xs:h+=x[1:]
            return full_word(h)
        a,b=make(blocks),make(other)
        for s in range(1,len(a)+1):
            extreme=(s+(3 if s%2 else 2))//2
            assert abs(deck(a,s)[extreme]-deck(b,s)[extreme])<=4*(L-1)
            block_checks+=1
    # Aperiodic palindrome orientations: full deck equivalence and exact
    # parity-distance lemma at odd r; grouping detects singleton differences.
    orient_cases=pair_checks=singleton_cases=0
    for r in range(3,22):
        half=(r+1)//2
        A=[];C=[]
        for bits in product((0,1),repeat=half-1):
            h=(0,)+bits;a=h+h[:r//2][::-1]
            c=orientation_deck(a);A.append(a);C.append(c)
            w=tuple(x for v in a for x in (v,1-v))
            for k in range(1,r):
                assert c[k-1]%2==0 and deck(w,2*k)[k+1]==c[k-1]//2
                assert deck(w,2*k+1)==Counter({k:r-k,k+1:r-k})
            orient_cases+=1
        for j in range(r-1):
            groups={}
            for i,c in enumerate(C):
                key=c[:j]+c[j+1:]
                if key in groups and C[groups[key]][j]!=c[j]:
                    singleton_cases+=1;assert r in (3,5)
                groups[key]=i
        if r%2:
            pairs=product(range(len(A)),repeat=2) if r<=13 else ((rng.randrange(len(A)),rng.randrange(len(A))) for _ in range(3000))
            for i,j in pairs:
                t=sum(x!=y for x,y in zip(C[i],C[j]));d=sum(x!=y for x,y in zip(A[i],A[j]));
                assert min(d,r-d)<=2*t;pair_checks+=1
    print(f'PASS walks=8, words={words}, sizes={sizes}, sentinel_matches={sentinel_checks}, block_size_checks={block_checks}, orientations={orient_cases}, parity_pairs={pair_checks}, singleton_cases={singleton_cases}')

if __name__=='__main__':check()
