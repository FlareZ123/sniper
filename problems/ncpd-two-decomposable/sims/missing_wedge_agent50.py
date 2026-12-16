#!/usr/bin/env python3
"""Independent diagnostic of three-anchor missing-wedge gluing.

Uses the local signed-word search from zero_leaf_agent50.py only as a source of
finite diagnostic witnesses. The analytic proof needs arbitrary local winners.
The macro closure exhaustively concerns star-only words, NOT unrestricted LL.
"""
from zero_leaf_agent50 import (downsets, faces, mobius, minimal_zeros, word,
                              inverse, restrict, submasks, e)
from itertools import permutations
from collections import Counter, deque
from random import Random
import argparse


def check(I,st):
    I=set(I)
    if not I: return
    mu=mobius(I); A=minimal_zeros(mu)
    if len(A)!=3: return
    st['three']=st['three']+1
    if any((a&b) for i,a in enumerate(A) for b in A[i+1:]): return
    st['disjoint']+=1
    if any(a|b not in I for i,a in enumerate(A) for b in A[i+1:]): return
    st['triangle']+=1
    R={x for x in I if any(x&a==a for a in A)}
    O=I-R-{0}
    def star(a): return {x for x in R if x|a in I}
    a,b,c=A
    ords=[]
    for a,b,c in permutations(A):
        if star(a|b)&star(a|c)==star(a|b|c):
            # This equality on R is exactly absence of the wedge at a.
            assert star(b)&star(c)==star(b|c)
            ords.append((a,b,c))
    if not ords:
        st['all_wedges']+=1
        return
    st['missing_wedge']+=1
    for a,b,c in ords:
        S=star(a)-star(a|b)-star(a|c)
        assert S=={x for x in R if x&a==a and x|b not in I and x|c not in I}
        assert e(S)==0 and not S&star(b) and not S&star(c)
        assert S | (star(b)-star(b|c)) == R-star(c)
        st['identities']+=1
    a,b,c=ords[0]
    wa,wb,wc=(word(I,mu,q) for q in (a,b,c))
    if any(w is None for w in (wa,wb,wc)):
        st['skipped_word_search']+=1; return
    w=(wa+inverse(restrict(wa,a|b,I))+restrict(wa,a|b|c,I)
        +inverse(restrict(wa,a|c,I))+wb+inverse(restrict(wb,b|c,I))+wc)
    S=set()
    for y,sgn in w:
        assert mu[y]!=0
        col={x for x in R if x&y==x}
        assert col
        if sgn<0:
            assert col<=S; S-=col
        else: assert not S&col
        if mu[0]==0:
            available={x for x in O if x&y!=x}
            low=-sum(x.bit_count()%2 for x in available)
            high=sum(1-x.bit_count()%2 for x in available)
            assert low<=-e(S)<=high,(I,A,y,S,low,high)
        if sgn>0: S|=col
    assert S==R
    st['replays']+=1; st['moves']+=len(w)
    if mu[0]==0: st['zero_top']+=1


def profiles():
    # Profile = exactly which nonempty subsets of {A,B,C} can be adjoined to
    # a protected row, in this order A,B,C,AB,AC,BC,ABC. Every row contains
    # an anchor i, so membership is invariant under adjoining i again.
    P=set()
    for i in (1,2,4):
        for p in range(1,128):
            q={j for j in range(1,8) if p>>(j-1)&1}
            if i not in q: continue
            if any(k not in q for j in q for k in submasks(j) if k): continue
            if any((j in q)!=((j|i) in q) for j in range(1,8)): continue
            P.add(p)
    P=sorted(P)
    assert len(P)==10
    wedges=[sum(1<<(j-1) for j in (1,2,4,i|k,i|l))
            for i,k,l in ((1,2,4),(2,1,4),(4,1,2))]
    def reachable(ps):
        goal=(1<<len(ps))-1
        cols={sum(1<<i for i,p in enumerate(ps) if p>>j&1) for j in range(7)}-{0}
        seen={0}; Q=deque([0])
        while Q:
            s=Q.popleft()
            for col in cols:
                if s&col not in (0,col): continue
                t=s^col
                if t not in seen: seen.add(t); Q.append(t)
        return goal in seen,len(seen)
    fail=[]
    for m in range(1<<len(P)):
        ps=[p for i,p in enumerate(P) if m>>i&1]
        ok,n=reachable(ps)
        if not ok:
            assert all(p in ps for p in wedges)
            fail.append(m)
    minimal=[m for m in fail if not any(n!=m and n&m==n for n in fail)]
    print('abstract star profiles',len(P),'failure families',len(fail),
          'minimal failures',len(minimal),'full closure',reachable(P))


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--random',type=int,default=3000); args=ap.parse_args()
    st=Counter()
    for n in range(6):
        for m in downsets(n): check(faces(m),st)
    print('exhaustive',dict(st))
    rng=Random(35320551)
    for _ in range(args.random):
        n=rng.randrange(6,10)
        I={x for f in (rng.randrange(1<<n) for _ in range(rng.randrange(4,20))) for x in submasks(f)}
        check(I,st)
    print('total PASS',dict(st))
    profiles()

if __name__=='__main__': main()
