#!/usr/bin/env python3
"""Balanced binary contractions and common-word threshold certificates.
No external dependencies. The lower-order factorial bound is an explicit
premise of certificate(), not an assertion about unresolved sizes.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from math import factorial
from random import Random
from timing_classes115 import carries, moves, large_layouts, count


def profiles(c,w):
    v=tuple(d for d in w if d>=2);H=large_layouts(c,v)
    if not H:return {},v
    G=[j for j in range(len(c)-1) if c[j:j+2]==(2,0) and all(j not in h for h in H)]
    return {j:tuple(tuple(int(a<j and j+1<a+d) for a,d in zip(h,v)) for h in H) for j in G},v


def batch_profile(prof,S):
    if not S:return None
    if len(set(S))!=len(S) or any(j not in prof for j in S):return None
    n=len(prof[S[0]]);L=len(prof[S[0]][0]);q=[]
    for i in range(n):q.append(tuple(sum(prof[j][i][k] for j in S) for k in range(L)))
    return q[0] if all(a==q[0] for a in q) else None


def greedy_batches(prof):
    """Disjoint balanced batches of size one or two. Larger batches allowed."""
    waiting=defaultdict(list);out=[]
    for j,M in prof.items():
        key=tuple(a-b for row in M[1:] for a,b in zip(row,M[0]))
        if not any(key):out.append((j,));continue
        neg=tuple(-a for a in key)
        if waiting[neg]:out.append((waiting[neg].pop(),j))
        else:waiting[key].append(j)
    return out


def tokens(w):return [i for i in range(len(w)-1) if w[i:i+2]==(1,0)]


def contraction_word(w,pv,positions):
    drop={i for j in positions for i in (j,j+1)};it=iter(pv)
    out=[]
    for i,d in enumerate(w):
        if i not in drop:out.append(d-2*next(it) if d>=2 else d)
    assert all(d>=0 for d in out)
    return tuple(out)


def contract_state(c,S):
    drop={i for j in S for i in (j,j+1)}
    return tuple(a for j,a in enumerate(c) if j not in drop)


def falling(n,k):return factorial(n)//factorial(n-k) if k<=n else 0


def certificate(c,w,batches=None):
    """Return exact rational averaged cap using smaller-occupancy conjecture.

    If the returned cap <=1, the given fiber is <=ceil(p/2)! provided all
    smaller occupancies invoked by the selected disjoint batches are known.
    None means this averaging argument is inconclusive, not a counterexample.
    """
    w=tuple(w);c=tuple(c);prof,v=profiles(c,w);P=len(tokens(w));u=w.count(1)-P
    h=(sum(c)-carries(c)[len(c)-1]+1)//2
    if P>h:return None
    if batches is None:batches=greedy_batches(prof)
    S=[j for batch in batches for j in batch]
    assert len(S)==len(set(S))
    if len(batches)<=u:return None
    large=[i for i,d in enumerate(w) if d>=2];ratios=[]
    for batch in batches:
        q=batch_profile(prof,batch);assert q is not None
        k=len(batch);assert 1<=k<=h
        allowed=P
        if k==1:
            last=max((i for i,b in zip(large,q) if b),default=-1)
            allowed=sum(i>last for i in tokens(w))
        ratios.append(Fraction(falling(allowed,k),falling(h,k)))
    return sum(ratios,Fraction(0))/(len(batches)-u)


def replay(c,labels):
    w=[]
    for j in labels:
        opts={k:(d,v) for d,k,v in moves(c)}
        assert j in opts,(c,j,labels)
        d,c=opts[j];w.append(d)
    assert not any(c)
    return tuple(w)


def random_history(c,rng):
    w=[];labels=[]
    while any(c):
        d,j,c=rng.choice(moves(c));w.append(d);labels.append(j)
    return tuple(w),tuple(labels)


def check_contraction(c,w,labels,prof,S):
    q=batch_profile(prof,S);assert q is not None
    drop={i for j in S for i in (j,j+1)}
    T=contract_state(c,S);positions=tuple(labels.index(j) for j in S)
    assert all(w[i]==1 and labels.count(j)==2 for j,i in zip(S,positions))
    remove={i for i,j in enumerate(labels) if j in S}
    low=lambda j:j-sum(k<j for k in drop)
    short_labels=tuple(low(j) for j in labels if j not in S)
    short_word=replay(T,short_labels)
    it=iter(q)
    assert short_word==tuple(d-2*next(it) if d>=2 else d for i,d in enumerate(w) if i not in remove)
    assert sum(d>=2 and d%2==0 for d in short_word)==sum(d>=2 and d%2==0 for d in w)
    assert carries(T)[len(T)-1]==carries(c)[len(c)-1]
    if all(labels[i:i+2]==(j,j) for j,i in zip(S,positions)):
        assert short_word==contraction_word(w,q,positions)
        # Inverse for fixed token positions: restore original labels and insert
        # the known selected labels at their two original chronological slots.
        retained=[j for j in range(len(c)) if j not in drop];it=iter(short_labels)
        reverse={i:j for j,pos in zip(S,positions) for i in (pos,pos+1)}
        assert tuple(reverse[i] if i in reverse else retained[next(it)] for i in range(len(w)))==labels
        return True
    return False


def check():
    rng=Random(1154173);histories=checked=adjacent=pairs=0
    for _ in range(5000):
        n=rng.randrange(1,17);c=tuple(rng.choices((0,1,2),weights=(4,1,5),k=n))
        w,labels=random_history(c,rng);v=tuple(d for d in w if d>=2)
        if len(v)>8:continue
        prof,_=profiles(c,w);histories+=1
        B=greedy_batches(prof)
        for S in B:
            checked+=1;pairs+=len(S)==2
            adjacent+=check_contraction(c,w,labels,prof,S)
        # Disjoint union of balanced batches is again balanced; check a
        # simultaneous contraction of all such batches too.
        if len(B)>=2:
            S=tuple(j for A in B for j in A);checked+=1
            adjacent+=check_contraction(c,w,labels,prof,S)
    for g in range(4,21):
        c0=(2,2)+(2,0)*g+(0,0);c=c0+c0+(2,)*4
        w0=(2*g+2,2*g+1)+(1,0)*(g+1)
        w=w0+w0+(5,4,5,0,1,0,1,0)
        v=tuple(d for d in w if d>=2);prof,_=profiles(c,w)
        assert len(prof)==2*g and len(large_layouts(c,v))==2
        assert all(batch_profile(prof,(j,)) is None for j in prof)
        B=greedy_batches(prof);assert len(B)==g and all(len(S)==2 for S in B)
        S=tuple(j for A in B[:-1] for j in A);q=batch_profile(prof,S)
        assert q==(g-1,)*4+(0,0,0)
        T=contract_state(c,S);assert T==(2,2,2,0,0,0)*2+(2,)*4
        assert certificate(c,w,[S])<=1
    print('histories',histories,'batch contractions',checked,'adjacent inverse checks',adjacent,'two-pair batches',pairs)
    print('symmetric heterogeneous family g=4..20: no singleton contraction; balanced multi-pair certificate PASS')
    print('PASS')


if __name__=='__main__':check()
