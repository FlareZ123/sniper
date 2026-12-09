#!/usr/bin/env python3
"""Exact diagnostics for bounded-good-bridge window-band theorem.
No external libraries. The analytic proof establishes universal validity.
"""
from itertools import product
import random


def check_graph(q, B, D, width=1, word_length=None):
    n = len(q)
    L = (B+2)*D
    R = (B+2)*L
    deg = [0]*n
    band = 0
    for i in range(n):
        for j in range(i+1, min(n,i+R+1)):
            if q[i][j]:
                deg[i] += 1
                deg[j] += 1
                band += q[i][j]
    high = {i for i in range(n) if deg[i] >= D}
    # Delete the LETTER at each high window start, not its whole window.
    m = n+width-1 if word_length is None else word_length
    cuts = [-1]+sorted(high)+[m]
    inner = 0
    for a,b in zip(cuts,cuts[1:]):
        starts = range(a+1, min(n,b-width+1))
        for i in starts:
            assert i not in high
            for j in range(i+1, min(n,b-width+1)):
                if q[i][j]:
                    assert j-i < L, (i,j,L,B,D)
                inner += q[i][j]
    incident = sum(q[i][j] for i in range(n) for j in range(i+1,min(n,i+R+1))
                   if i in high or j in high)
    assert 2*incident >= D*len(high)
    assert band >= inner+incident
    if not high:
        assert band == sum(map(sum,q))
    return len(high), band < sum(map(sum,q))


def bridge_bound(q):
    """Exhaustive exact B for a SMALL arbitrary ordered graph."""
    n=len(q); B=0
    for i in range(n):
        for j in range(i+1,n):
            if not q[i][j]: continue
            mid=[a for a in range(i+1,j) if not q[i][a] and not q[a][j]]
            for mask in range(1<<len(mid)):
                if mask.bit_count() <= B: continue
                s=[a for t,a in enumerate(mid) if mask>>t&1]
                if all(not q[a][b] for t,a in enumerate(s) for b in s[t+1:]):
                    B=len(s)
    return B


def exhaustive():
    checks=0
    for n in range(1,7):
        pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
        for mask in range(1<<len(pairs)):
            q=[[0]*n for _ in range(n)]
            for k,(i,j) in enumerate(pairs):
                q[i][j]=(mask>>k)&1
            B=bridge_bound(q)
            for D in (1,2,3):
                check_graph(q,B,D)
                checks+=1
    return checks


# Nontransitive zero support, with long zero runs allowed. The only possible
# nonempty good bridge across a bad edge has types 0 -> 1 -> 2; 1 -> 1 is bad.
GOOD={(0,0),(0,1),(1,2),(2,2)}

def weighted(types, keys):
    return [[0 if j<=i or (a,b) in GOOD else 1+(keys[i]>keys[j])
             for j,b in enumerate(types)] for i,a in enumerate(types)]


def category_tests():
    assert (0,1) in GOOD and (1,2) in GOOD and (0,2) not in GOOD
    for a,b,c,d in product(range(3),repeat=4):
        if (a,d) not in GOOD:
            assert not all(e in GOOD for e in ((a,b),(a,c),(b,c),(b,d),(c,d)))
    rng=random.Random(20261206)
    checks=charged=long=0
    for rep in range(100):
        n=rng.randrange(30,170); width=rng.randrange(1,5)
        # Actual distinct-letter windows, with rank-dependent weight on bad pairs.
        word=list(range(n+width-1)); rng.shuffle(word)
        if rep%3==0:
            # Deliberately long neutral stretches and a nontransitive transition.
            types=[0]*(n//3)+[1]+[2]*(n-n//3-1)
        else:
            types=[0 if word[i]<n//3 else 2 if word[i]>2*n//3 else 1 for i in range(n)]
            if width>1:
                types=[t if word[i]<word[i+1] else (2-t) for i,t in enumerate(types)]
        q=weighted(types,word)
        for D in (1,2,4,8):
            h,d=check_graph(q,1,D,width)
            checks+=1; charged+=bool(h); long+=d
    return checks,charged,long


def split_cost_tests():
    # H includes a fixed-context linear local sum and a boundary term. The
    # latter may use the first/last three middle positions but has bounded cost.
    rng=random.Random(55); checks=0
    for _ in range(1000):
        m=rng.randrange(1,100); k=rng.randrange(1,5)
        w=list(range(m+2)); rng.shuffle(w); U,V=w[:1],w[-1:]; M=w[1:-1]
        def H(M):
            # fixed anchor values, local charge in [-3,3]
            local=sum((sum(x<U[0] for x in M[i:i+k])+sum(x>V[0] for x in M[i:i+k]))%7-3
                      for i in range(max(0,len(M)-k+1)))
            boundary=sum(x<U[0] for x in M[:3])-sum(x>V[0] for x in M[-3:])+1
            return local+boundary
        q=rng.randrange(1,m+1); cuts=[-1]+sorted(rng.sample(range(m),q))+[m]
        runs=[M[a+1:b] for a,b in zip(cuts,cuts[1:])]
        # <= k lost starts per removed letter; boundary |H_boundary|<=4.
        C=3*k+12
        assert H(M)>=sum(map(H,runs))-C*q
        checks+=1
    return checks

if __name__=='__main__':
    print('arbitrary ordered-graph exact cases:',exhaustive())
    print('rank-dependent nontransitive window cases (all, high, discarded long):',category_tests())
    print('fixed-context splitting tests:',split_cost_tests())
    print('PASS')
