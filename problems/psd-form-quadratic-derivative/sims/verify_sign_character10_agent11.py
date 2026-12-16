#!/usr/bin/env python3
"""Exact enumeration and mask-identity verification for the A11 theorem."""
from itertools import combinations
from fractions import Fraction as F
from functools import reduce
from operator import xor

B = (0,1,2,4,8,16)
R = tuple(x for x in range(32) if x not in B)
def diff_count(S):
    return len({a^b for a,b in combinations(S,2)})
def split_type(S):
    for t in range(32):
        if t in S: continue
        T = frozenset(a^t for a in S)
        for A in combinations(sorted(T),3):
            if reduce(xor,A): continue
            U = T.difference(A) | {0}
            if all(a^b in U for a in U for b in U):
                assert len(U)==8 and len(set(A)|{0})==4
                assert U.intersection(A)==set()
                return True
    return False

for n,expected,expected_max in [(9,0,28),(10,80,31)]:
    full=0; count=0; max_d=0
    for X in combinations(R,n-6):
        count+=1
        S=B+X; d=diff_count(S); max_d=max(max_d,d)
        if d==31:
            full+=1
            assert n==10 and split_type(S), S
    assert full==expected and max_d==expected_max
    print('normalized sets',n,count,'full',full,'max differences',max_d)

labels=tuple(range(1,8))+(8,16,24)
lines=[frozenset(c) for c in combinations(range(7),3)
       if reduce(xor,(labels[i] for i in c))==0]
planes=[frozenset(range(7))-L for L in lines]
assert len(lines)==len(planes)==7
weights={}
def add(T,w):
    T=frozenset(T); weights[T]=weights.get(T,F(0))+w
add(range(7),F(2)); add(range(7,10),F(2))
for groups,coeff in [(lines,(4,2,6,0)),(planes,(0,6,2,4))]:
    for J in groups:
        for k,w in enumerate(coeff):
            for K in combinations(range(7,10),k):
                if w:add(J|frozenset(K),F(w,7))

def check(support, target):
    assert sum(w for T,w in weights.items() if support<=T)==target, (support,target)

checks=0
for k,v in [(1,30),(2,14),(3,6)]:
    for c in combinations(range(10),k):check(frozenset(c),v);checks+=1
for c in combinations(range(10),4):
    if reduce(xor,(labels[i] for i in c))!=0:continue
    J=frozenset(c);check(J,6);checks+=1
    for j in range(10):
        if j not in J:check(J|{j},2);checks+=1
for c in combinations(range(10),6):
    if reduce(xor,(labels[i] for i in c))==0:check(frozenset(c),0);checks+=1
assert checks==231 and all(w>0 for w in weights.values())
print('positive mask table',len(weights),'masks',checks,'exact identities PASS')
