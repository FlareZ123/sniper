#!/usr/bin/env python3
"""Exact finite part of the proof of Jalan's distinct-period hierarchy.

Checks k=3,4,5 for all integer periods, and k=6,7 with all periods >=3.
The manuscript's halving/weighted-density lemma supplies the other cases.
No external packages, numerical approximations, or heuristic acceptance.
"""
from fractions import Fraction as Q
from math import ceil, gcd
from functools import lru_cache

T = [Q(0)] + [sum((Q(1,2**j+1) for j in range(k-1)), Q(0)) + Q(1,2**(k-1))
                  for k in range(1,9)]


def merge(teams):
    m = {}
    for p,x in teams:
        m[p] = m.get(p,0) + x
    return tuple(sorted(m.items()))


def density(s):
    return sum((Q(x,p) for p,x in s), Q(0))


def order(s):
    return sorted(range(len(s)), key=lambda i: Q(s[i][1],s[i][0]), reverse=True)


def sufficient(s,k):
    """Use established thresholds T_j, j<k, on a subset of whole teams."""
    d=Q(0)
    for j,i in enumerate(order(s),1):
        if j>=k:break
        p,x=s[i];d+=Q(x,p)
        if d>=T[j]:return True
    return False


def fold(s,i):
    a,x=s[i]
    assert 0<x<a
    return merge(((p*(a-x)+a-1)//a,y) for j,(p,y) in enumerate(s) if j!=i)


@lru_cache(None)
def prove(s,k):
    if sufficient(s,k):return True
    for i in order(s):
        v=fold(s,i)
        if density(v)>=1 and prove(v,k):return True
    return False


def compressed(p,steps):
    for a,x in steps:
        p=(p*(a-x)+a-1)//a
    return p


def cutoff(s,k,S):
    """A returned integer c guarantees every unseen period >= c suffices.

    Return None only if no bound was obtained by the tested fold sequences.
    Returning next_period means every possible extension is handled.
    """
    unseen=k-len(s);assert unseen>=1
    nxt=s[-1][0]+1
    slack=T[k]-S
    best=None
    def visit(rem,R,E,steps):
        nonlocal best
        if best is not None and best<=nxt:return
        if sufficient(rem,k):best=nxt;return
        n=len(rem)+unseen
        if n<k:
            q=T[n]-density(rem)
            if q<=0:best=nxt;return
            D=slack-q*R
            if D>0:
                c=ceil(q*E/D)
                if c<=nxt:best=nxt;return
                # The linear bound proves all p>=c. Scan backwards for the
                # last genuinely failing p. Skipping an expensive scan only
                # leaves a conservative (larger) cutoff, never loses a case.
                if c<=100000 and (best is None or c<=best+1000):
                    for p in range(c-1,nxt-1,-1):
                        if slack*p<q*compressed(p,steps):
                            c=p+1;break
                    else:c=nxt
                if best is None or c<best:best=c
                if best<=nxt:return
        for i in order(rem):
            a,x=rem[i]
            assert x<a
            u=Q(a-x,a);d=a//gcd(a,x)
            visit(fold(rem,i),R*u,E*u+Q(d-1,d),steps+((a,x),))
            if best is not None and best<=nxt:return
    visit(s,Q(1),Q(0),())
    return best


def valid_word(s,w):
    assert w and set(w)<=set('ABCDEFGHIJKLMNOPQRSTUVWXYZ'[:len(s)]+'R')
    for ch,(p,x) in zip('ABCDEFGHIJKLMNOPQRSTUVWXYZ',s):
        for start in range(len(w)):
            assert sum(w[(start+j)%len(w)]==ch for j in range(p))<=x, (s,w,ch,start)

# A prefix-only cyclic word, valid even when more teams are appended.
SIX_PREFIX=((3,1),(4,1),(5,2),(7,1),(14,1))
SIX_WORD='ACDABCACB'
# One-hole words, independently validated when needed.
KERNELS={
    ((2,1),(3,1)):'RABA',
    ((3,2),(4,1)):'RAABAA',
    ((3,1),(5,3)):'RBABBAB',
    ((4,1),(7,5)):'RBABBBABB',
    ((5,2),(7,4)):'RBABABBAB',
    ((2,1),(3,1),(5,1)):'RABACABA',
    ((3,1),(5,3),(7,1)):'RABBABCBABBAB',
    ((2,1),(3,1),(5,1),(9,1)):'RABACABADABACABA',
}


def exceptional(s,k):
    if s[:len(SIX_PREFIX)]==SIX_PREFIX:
        valid_word(SIX_PREFIX,SIX_WORD)
        assert 'R' not in SIX_WORD
        return True
    if s in KERNELS and len(s)==k-1:
        w=KERNELS[s]
        valid_word(s,w)
        assert w.count('R')==1
        assert density(s)+Q(1,len(w))<=T[k]
        return True
    return False


def verify(k,min_period):
    nodes=[0]*k;closed=[0]*k;maxcut=[0]*k;exceptions=[];finals=0
    # If b >= B, the first-team compression reaches T_{k-1}.
    B=ceil(1/(T[k]-T[k-1]))
    def rec(s,S):
        nonlocal finals
        l=len(s);nodes[l]+=1
        c=cutoff(s,k,S)
        if c is not None and c<=s[-1][0]+1:
            closed[l]+=1;return
        if c is None:
            assert exceptional(s,k), ('unresolved infinite prefix',k,s)
            exceptions.append(s);return
        maxcut[l]=max(maxcut[l],c)
        assert c<=100000, ('unmanageable finite cutoff',k,s,c)
        for p in range(s[-1][0]+1,c):
            if l==k-1:
                x=max(1,ceil((T[k]-S)*p))
                if x>=p:continue
                inst=s+((p,x),);finals+=1
                assert prove(inst,k), ('unresolved finite instance',k,inst)
            else:
                for x in range(1,p):
                    v=s+((p,x),)
                    if sufficient(v,k):break
                    rec(v,S+Q(x,p))
    for a in range(min_period,B):
        for x in range(1,a):
            rec(((a,x),),Q(x,a))
    print('k=',k,'min=',min_period,'T=',T[k],'B=',B, 'nodes=',nodes[1:],
          'closed=',closed[1:],'maxcut=',maxcut[1:],'finals=',finals,
          'exceptions=',exceptions,flush=True)

if __name__=='__main__':
    for k in range(3,8):
        verify(k,2 if k<=5 else 3)
    print('ALL FINITE DISTINCT-PERIOD BASE CHECKS PASS')
