#!/usr/bin/env python3
"""Exact finite certificates for H*: ternary weighted entropy and nine covers.
No external dependencies. Every test uses only integers / bitsets.
"""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from functools import reduce
from operator import or_

A = 7
H = sorted([e for e in range(1,256) if e.bit_count()==3 and (e&A).bit_count()<=1]
           + [A|(1<<i) for i in range(3,8)])
W = [4 if not (e&A) else 3 for e in H]
assert len(H)==45 and sum(W)==145
E = [tuple(i for i in range(8) if e>>i&1) for e in H]
CUTS = [c for c in range(1,255) if c&1]
COV = [sum(1<<j for j,c in enumerate(CUTS) if e&c in (0,e)) for e in H]
TARGET = (1<<len(CUTS))-1

def ternary():
    pairs=list(combinations(range(3),2))
    signs=[]
    for p in permutations(range(3)):
        rank={v:i for i,v in enumerate(p)}
        signs.append(sum(1<<j for j,(u,v) in enumerate(pairs) if rank[u]<rank[v]))
    # q(m) = 0 for no comparable pair, 1 for 1 or 2 pairs, 2 for 3.
    # Precompute q for multisets of order types; repeated types are allowed.
    q={}
    for k in (3,4):
        for t in combinations_with_replacement(range(6),k):
            same=7
            for u in t[1:]:same &= 7^(signs[t[0]]^signs[u])
            m=same.bit_count()
            q[t]=(m>0)+(m==3)
    count=0;best=10**9;hist=Counter()
    for a in combinations_with_replacement(range(6),3):
        for b in combinations_with_replacement(range(6),5):
            t=a+b
            v=sum(w*q[tuple(sorted(t[i] for i in e))] for e,w in zip(E,W))
            assert v>=38, (a,b,v)
            count+=1;hist[v]+=1;best=min(best,v)
    assert count==56*252==14112 and best==38
    print('ternary: multisets',count,'minimum midpoint numerator',best,
          'equality cases',hist[38])
    assert min(sum(w for w,e in zip(W,H) if e&c in (0,e)) for c in CUTS)==19
    # Three signed orbit profiles (per-edge entries scaled by 30).
    prof=((3,3,12),(12,0,6),(3,5,0))
    agg=(40,90,15)
    for v in prof:assert sum(x*y for x,y in zip(v,agg))==570
    assert all(40*prof[0][j]+15*prof[1][j]+90*prof[2][j]==570 for j in range(3))
    # Two differences are not collinear (first two coordinates suffice).
    assert (prof[1][0]-prof[0][0])*(prof[2][1]-prof[0][1]) != (prof[1][1]-prof[0][1])*(prof[2][0]-prof[0][0])

def nine():
    # Enumerate all minimum 9-edge covers. At a node, choose an uncovered cut
    # with fewest available edges. Branch on its first chosen edge, excluding
    # previous choices, so each subset appears exactly once. Prune only when
    # no k remaining edges can cover all remaining cuts by cardinality.
    bycut=[[i for i in range(len(H)) if COV[i]>>j&1] for j in range(len(CUTS))]
    sol=set();calls=0
    def rec(t,k,avail,sel):
        nonlocal calls
        calls+=1
        if not t:
            assert k==0, ('cover below 9',sel)
            s=tuple(sorted(sel));assert s not in sol
            sol.add(s);return
        if k==0:return
        idx=[i for i in range(len(H)) if avail>>i&1]
        if max(((COV[i]&t).bit_count() for i in idx),default=0)*k<t.bit_count():return
        b=min((j for j in range(len(CUTS)) if t>>j&1),key=lambda j:sum(avail>>i&1 for i in bycut[j]))
        for i in bycut[b]:
            if avail>>i&1:
                avail^=1<<i
                rec(t&~COV[i],k-1,avail,sel+[i])
    rec(TARGET,9,(1<<len(H))-1,[])
    assert len(sol)==180 and all(reduce(or_,(COV[i] for i in s),0)==TARGET for s in sol)
    assert all(tuple(sum((H[i]&A).bit_count()==k for i in s) for k in (0,1,3))==(2,6,1) for s in sol)
    # Orbit representatives, explicit in the paper. All maps preserve A and B.
    reps=((28,39,73,74,112,145,146,168,196),(23,41,74,88,100,140,162,176,193))
    idx={e:i for i,e in enumerate(H)}
    perms=[p+q for p in permutations(range(3)) for q in permutations(range(3,8))]
    union=set()
    for rep in reps:
        orbit={tuple(sorted(idx[sum(1<<p[j] for j in range(8) if e>>j&1)] for e in rep)) for p in perms}
        assert len(orbit)==90 and not (union&orbit)
        union |= orbit
    assert union==sol
    print('nine covers: calls',calls,'solutions',len(sol),'two orbits of size 90')

if __name__=='__main__':
    ternary();nine();print('PASS: all exact integer checks')
