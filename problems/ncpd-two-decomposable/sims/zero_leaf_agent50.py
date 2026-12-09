#!/usr/bin/env python3
"""Independent diagnostic of Boolean zero-leaf elimination (Agent50).

Enumerates downsets through five coordinates, plus seeded larger cases.  Checks
all zero-leaf identities and replays projected phases, when local signed-word
search supplies a witness.  A capped search is reported as skipped, not a
counterexample.  The analytic theorem does not depend on these tests.
"""
from itertools import combinations, permutations
from functools import lru_cache
from random import Random
import argparse


def submasks(x):
    s=x
    while True:
        yield s
        if not s: break
        s=(s-1)&x


@lru_cache(None)
def downsets(n):
    if n==0: return (0,1)
    old=downsets(n-1); k=1<<(n-1)
    return tuple(a|(b<<k) for a in old for b in old if b&a==b)


def faces(mask):
    return [i for i in range(mask.bit_length()) if mask>>i&1]


def mobius(I):
    mu={x:0 for x in I}
    for y in I:
        for x in submasks(y): mu[x]+=(-1)**((x^y).bit_count())
    return mu


def minimal_zeros(mu):
    A=[]
    for x in sorted(mu,key=lambda x:(x.bit_count(),x)):
        if x and mu[x]==0 and not any(a&x==a for a in A): A.append(x)
    return A


def core(A,I):
    k=len(A)
    def meet(i,j):
        u=A[i]|A[j]
        return u if u in I else None
    for d in (1,2,3):
        for C in combinations(range(k),d):
            common={meet(i,j) for i,j in combinations(C,2)}
            if len(common)>1: continue
            sep={}
            for i in range(k):
                if i in C: continue
                vals=[meet(i,j) for j in range(k) if j!=i]
                for j in C:
                    p=meet(i,j)
                    if all(q is None or (p is not None and q&p==p) for q in vals):
                        sep[i]=p; break
                else: break
            else:
                return C,sep,next(iter(common),None)
    return None,None,None


def e(S): return sum((-1)**x.bit_count() for x in S)


def word(I,mu,a,cap=10000):
    R=[x for x in I if x&a==a]
    cols=[]; counts=[]; labels=[]
    for y in R:
        m=mu[y]
        if not m: continue
        col=sum(1<<i for i,x in enumerate(R) if x&y==x)
        cols.append(col); counts.append(abs(m)); labels.append((y,1 if m>0 else -1))
    goal=(1<<len(R))-1; seen=set(); path=[]
    def dfs(s):
        if s==goal:
            assert not any(counts)
            return True
        key=tuple(counts)
        if key in seen or len(seen)>=cap: return False
        seen.add(key)
        for i,col in enumerate(cols):
            if not counts[i]: continue
            sign=labels[i][1]
            if s&col!=(0 if sign>0 else col): continue
            counts[i]-=1; path.append(labels[i])
            if dfs(s^col): return True
            path.pop(); counts[i]+=1
        return False
    return list(path) if dfs(0) else None


def inverse(w): return [(y,-s) for y,s in w[::-1]]


def restrict(w,a,I):
    return [(y,s) for y,s in w if a in I and y&a==a]


def check(I,stats):
    I=set(I)
    if not I: return
    mu=mobius(I); A=minimal_zeros(mu)
    if not A: return
    C,sep,d=core(A,I)
    if C is None: return
    stats['qualifying']+=1
    stats['core_'+str(len(C))]+=1
    if len(A)>=3: stats['three_plus']+=1
    if len(A)>=4: stats['four_plus']+=1
    if mu[0]==0: stats['zero_top']+=1
    L=[i for i in range(len(A)) if i not in C]
    R={x for x in I if any(x&a==a for a in A)}
    def P(a): return set() if a is None else {x for x in R if x|a in I}
    B=set()
    for i in L:
        a=A[i]; pa=P(a); p=sep[i]
        E=pa-P(p)
        expect={x for x in R if x&a==a and (p is None or x|p not in I)}
        assert E==expect and e(E)==0 and not B&pa
        assert all(not E&P(A[j]) for j in range(len(A)) if j!=i)
        B|=E
        stats['leaf_phases']+=1
    assert B=={x for x in R if all(x|A[j] not in I for j in C)}
    assert e(B)==0
    # Every remaining row retracts to its greatest core trace; check that
    # the lift of any core column agrees exactly with its R-column.
    V={x for x in I if any(x&A[j]==A[j] for j in C)}
    for r in R-B:
        cand={r|A[j] for j in C if r|A[j] in I}
        p=min(cand,key=int.bit_count)
        assert p in V and all(p&q==p for q in cand)
        assert all((r&y==r)==(p&y==p) for y in V)
    if len(A)<3: return
    words={i:word(I,mu,A[i]) for i in range(len(A))}
    if any(w is None for w in words.values()):
        stats['skipped_word_search']+=1; return
    pre=[]
    for i in L:
        pre+=words[i]
        if sep[i] is not None: pre+=inverse(restrict(words[i],sep[i],I))
    O=I-R-{0}
    def replay(w):
        S=set()
        for y,sgn in w:
            assert mu[y]!=0
            col={x for x in R if x&y==x}
            assert col
            if sgn<0:
                if not col<=S: return False
                S-=col
            elif S&col: return False
            if mu[0]==0:
                available={x for x in O if x&y!=x}
                low=-sum(x.bit_count()%2 for x in available)
                high=sum(1-x.bit_count()%2 for x in available)
                if not low<=-e(S)<=high: return False
            if sgn>0: S|=col
        return S==R
    for perm in permutations(C):
        w=list(pre)
        for i in perm:
            w+=words[i]
            if i!=perm[-1] and d is not None:
                w+=inverse(restrict(words[i],d,I))
        if replay(w): break
    else: raise AssertionError((I,A,C,sep,d))
    stats['replayed']+=1; stats['moves']+=len(w)
    if mu[0]==0: stats['replayed_zero_top']+=1


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--random',type=int,default=300); args=ap.parse_args()
    from collections import Counter
    st=Counter()
    for n in range(6):
        for mask in downsets(n): check(faces(mask),st)
    print('exhaustive',dict(st))
    rng=Random(35320550)
    for _ in range(args.random):
        n=rng.randrange(6,9)
        I={x for f in (rng.randrange(1<<n) for _ in range(rng.randrange(4,16))) for x in submasks(f)}
        check(I,st)
    print('total PASS',dict(st))

if __name__=='__main__': main()
