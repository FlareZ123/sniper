#!/usr/bin/env python3
"""Independent literal checks for A63 virtual pre-seeding and fixed-pivot lower bound.
Analytic asymptotic proof is in extremal-fixed-seeds-agent63.md; finite tests
are supporting diagnostics, not substitutes for the proof.
"""
from itertools import product
from math import comb, isqrt, ceil, sqrt, log
from random import Random


def choices(h, p):
    if p in h:
        return (p,)
    left = [x for x in h if x < p]
    right = [x for x in h if x > p]
    return tuple(([max(left)] if left else []) + ([min(right)] if right else []))


def traces(word, h, out=()):
    if not word:
        yield out
        return
    p = word[0]
    for q in choices(h, p):
        yield from traces(word[1:], h-{q}, out+(q,))


def literal(word, budgets, n):
    h = set(range(1,n+1))
    for p,r in zip(word,budgets):
        q = next((x for x in range(p,max(0,p-r-1),-1) if x in h), None)
        if q is None:
            q = next((x for x in range(p+1,n+1) if x in h), None)
        if q is None:
            return False
        h.remove(q)
    return True


def check_trace(word, dest):
    n = len(word)
    seed = {p for p,q in zip(word,dest) if p == q}
    assert seed and len(seed) == sum(p == q for p,q in zip(word,dest))
    h = set(range(1,n+1)) - seed
    sig = []
    for p,q in zip(word,dest):
        if p == q:
            assert p in seed and p not in h
            continue
        assert p not in h and q not in seed
        assert q in choices(h,p)
        h.remove(q)
        sig.append(int(q > p))
    assert not h
    r = tuple(max(0,p-q) for p,q in zip(word,dest))
    assert all(x <= i for i,x in enumerate(r))
    # Any canonical vector whose positive-budget preferences are suffix
    # minima is minimal, not just globally monotone preference words.
    sufficient = all(not v or p <= min(word[i:]) for i,(p,v) in enumerate(zip(word,r)))
    if sufficient:
        assert literal(word,r,n)
        for i,v in enumerate(r):
            if v:
                assert not literal(word,r[:i]+(v-1,)+r[i+1:],n)
    return (tuple(sorted(seed)),tuple(sig)), sufficient


def check_word(word):
    seen=set(); suff=0
    for dest in traces(word,set(range(1,len(word)+1))):
        sig,s=check_trace(word,dest)
        assert sig not in seen
        seen.add(sig); suff += s
    return len(seen),suff


def phase_count(gaps, times):
    # d seeded pivots, d+1 nonnegative gap capacities, d blocks.
    d=len(times); m=sum(gaps); assert len(gaps)==d+1 and sum(times)==m
    seeds=[]; pos=gaps[0]+1
    for j in range(d):
        seeds.append(pos)
        pos += gaps[j+1]+1
    h=set(range(1,m+d+1))-set(seeds)
    right=[sum(gaps[j+1:]) for j in range(d)]
    count=1; remain=m
    for j,t in enumerate(times):
        l=remain-right[j]; g=gaps[j+1]
        if l<0: return 0
        count *= sum(comb(t,x) for x in range(max(0,t-l),min(t,g)+1))
        remain-=t
    # independently enumerate actual destinations, enforcing no right
    # move across the next pivot until its own phase starts.
    word=tuple(p for p,t in zip(seeds,times) for _ in range(t))
    phase=tuple(j for j,t in enumerate(times) for _ in range(t))
    observed=0
    for dest in traces(word,h):
        if all(j==d-1 or q<seeds[j+1] for j,q in zip(phase,dest)):
            observed+=1
    assert count==observed,(gaps,times,count,observed)
    return observed


def ceil_sqrt(x):
    a=isqrt(x)
    return a+(a*a<x)


def construct(m,d,K=16):
    sizes=[m]
    for _ in range(d-1):
        sizes.append(K*ceil_sqrt(sizes[-1]))
    assert all(a>b for a,b in zip(sizes,sizes[1:]))
    R=[0]*d
    R[-1]=sizes[-1]//2
    for j in range(d-2,-1,-1):
        R[j]=(sizes[j]+R[j+1])//2
    gaps=[m-R[0]]+[R[j]-R[j+1] for j in range(d-1)]+[R[-1]]
    assert sum(gaps)==m and min(gaps)>0
    for j in range(d-1):
        t=sizes[j]-sizes[j+1]
        l=sizes[j]-R[j]
        g=gaps[j+1]
        # two capacities differ by at most one; their sum exceeds t
        # by the untouched-left reserve at the next pivot.
        assert abs(l-g)<=1
        assert l+g-t==sizes[j+1]-R[j+1]
        assert R[j+1]<=3*sizes[j+1]//4
        # Chebyshev acceptance >= 3/4: distance from mean >= sqrt(t).
        assert 2*min(l,g)>=t+2*ceil_sqrt(t)
    return gaps,sizes


def balance(l,r,t):
    a,b=l,r
    for _ in range(t):
        if a>=b:a-=1
        else:b-=1
    assert a>=0 and b>=0 and a+b==l+r-t
    if a+b<=2*min(l,r)+1: assert abs(a-b)<=1
    return a,b


def main():
    rng=Random(6320261207)
    words=canon=sufficient=0
    for n in range(1,7):
        for a in product(range(1,n+1),repeat=n):
            c,s=check_word(a);words+=1;canon+=c;sufficient+=s
    for _ in range(1000):
        n=rng.randrange(7,13);d=rng.randrange(1,min(5,n)+1)
        ps=sorted(rng.sample(range(1,n+1),d))
        # All preferences pre-seeded, nondecreasing tail, all traces minimal.
        a=tuple(ps)+tuple(sorted(rng.choices(ps,k=n-d)))
        c,s=check_word(a);assert c==s
        words+=1;canon+=c;sufficient+=s
    blocks=restricted=0
    for _ in range(3000):
        d=rng.randrange(1,5);m=rng.randrange(0,10)
        gaps=[0]*(d+1);times=[0]*d
        for _ in range(m):gaps[rng.randrange(d+1)]+=1;times[rng.randrange(d)]+=1
        restricted+=phase_count(gaps,times);blocks+=1
    structures=0
    for d in range(1,8):
        for j in range(20):
            m=(10**5+j*7+1)**(2**(d-1))
            construct(m,d);structures+=1
    balances=0
    for l in range(31):
        for r in range(31):
            for t in range(l+r+1):
                balance(l,r,t);balances+=1
    # Adaptive split and good-merger margins, sampled large stage sizes.
    margins=0
    for _ in range(10000):
        m=rng.randrange(10**7,10**11)
        A=ceil(sqrt(m*log(m)))
        R=rng.randrange((m+1)//2+A,3*m//4+1); L=m-R
        G=m//2-A; S=R-G-1
        J=G+rng.randrange(-A//2,A//2+1)
        m1=m-1-G-J
        assert A<=m1<=3*A and m1<=2*min(L,S)+1
        m2=8*ceil(sqrt(m1*log(m1)))
        if m2<m1:
            assert m2>=8*sqrt(m1) and m2>=sqrt(sqrt(m))*8
        margins+=1
    print('PASS',words,'literal words;',canon,'canonical traces/injective virtual signatures;',sufficient,'minimality-sufficient traces;',blocks,'phase blocks;',restricted,'restricted outcomes;',structures,'large exact constructions;',balances,'greedy balance states;',margins,'adaptive integer margins')

if __name__=='__main__':main()
