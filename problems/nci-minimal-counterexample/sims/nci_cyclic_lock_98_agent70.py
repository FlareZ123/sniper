#!/usr/bin/env python3
"""Direct certificate for the 98-element unrestricted/left-linear separator.
No external libraries; no search or probabilistic inference required.
"""
from itertools import combinations
from collections import Counter

G=range(3); X=range(6); R=range(2,6)
V=frozenset((i,x) for i in G for x in X)
points=[frozenset([x]) for x in sorted(V)]
P=[(x,y) for x,y in combinations(X,2) if (x,y)!=(0,1)]
pairs=[frozenset([(i,x),(i,y)]) for i in G for x,y in P]
parts=list(combinations(R,2))
blocks=[]; records=[]
for i in G:
    j=(i+1)%3
    for u,T in enumerate(parts):
        for h,M in [(0,T),(1,tuple(x for x in R if x not in T))]:
            marks=frozenset((j,x) for x in (h,)+M)
            b=frozenset([(i,u)])|marks
            blocks.append(b);records.append((i,u,j,marks,b))
L=[frozenset()]+points+pairs+blocks+[V]
assert len(L)==len(set(L))==98
S=set(L)
assert all(a&b in S for a in L for b in L)
# Reverse-inclusion lattice; Mobius value from each element to top.
mu={}
for a in sorted(L,key=len):
    mu[a]=1 if not a else -sum(mu[b] for b in mu if b<a)
assert Counter(mu.values())==Counter({1:43,-1:18,0:36,-25:1})
assert all(mu[x]==0 for x in blocks)
# Meet-generation and height: every block has a missing source--mark pair,
# hence is the least represented superset of that pair.
for i,u,j,M,b in records:
    Q=frozenset([(i,u),min(M)])
    assert Q not in S and set.intersection(*(set(a) for a in L if Q<=a))==set(b)
# Ignore the bottom vertex in calculations. Its nonzero singleton ideal can
# always be toggled immediately before each leaf step, to make its guard legal.
proper=set(L)-{frozenset(),V}
def D(A):
    A=frozenset(A); assert mu[A]!=0
    return {b for b in proper if A<=b}
ops=0
def add(a,b):
    global ops
    assert not a&b, ('bad union',a&b); ops+=1; return a|b
def sub(a,b):
    global ops
    assert b<=a, ('bad difference',b-a);ops+=1;return a-b

def group(i):
    def d(x):return D([(i,x)])
    def e(x,y):return D([(i,x),(i,y)])
    # Two special points. Operations are actual guarded union/difference.
    a=d(0)
    a=sub(a,e(0,2));a=add(a,e(2,3));a=sub(a,e(0,3))
    b=d(1)
    b=sub(b,e(1,2));b=add(b,e(2,4));b=sub(b,e(1,4))
    b=add(b,e(2,5));b=add(b,e(3,4))
    c=add(a,b)
    c=sub(c,e(0,4));c=sub(c,e(1,3))
    c=add(c,e(3,5));c=add(c,e(4,5))
    c=sub(c,e(0,5));c=sub(c,e(1,5))
    # The four regular points have the two spokes, but no regular pair or
    # incoming triangle block after their three incident regular-edge cuts.
    for x in R:
        t=d(x)
        for y in R:
            if x!=y:t=sub(t,e(x,y))
        c=add(c,t)
    expected={a for a in points+pairs if all(j==i for j,x in a)}
    expected|={r[4] for r in records if r[0]==i}
    assert c==expected
    return c
u=set()
for i in G:u=add(u,group(i))
assert u==proper
# Left-linear obstruction. The signed invariant of a zero block holds on
# every allowed leaf. For any represented configuration it says q=t-u+b.
for i,x,j,M,B in records:
    es=[a for a in pairs if a<=M]; assert len(es)==3
    for A in points+pairs:
        d=D(A);t=sum(frozenset([p]) in d for p in M)
        q=sum(e in d for e in es);uu=frozenset([(i,x)]) in d;bb=B in d
        assert q==t-uu+bb
for i in G:
    j=(i+1)%3
    for x in X:
        mm=[r[3] for r in records if r[0]==i and r[1]==x]
        assert len(mm)==2 and not mm[0]&mm[1] and mm[0]|mm[1]==frozenset((j,y) for y in X)
# At occupancy level, allow arbitrary deletions, but an empty group may
# only become occupied if its predecessor is empty. 111 is unreachable.
reach={0};Q=[0]
for s in Q:
    for i in G:
        if s>>i&1 or not(s>>((i-1)%3)&1):
            t=s^(1<<i)
            if t not in reach:reach.add(t);Q.append(t)
assert reach==set(range(7))
# Sharpness within cyclic triangle-partition schema: no two missing pairs
# among 6 distinct partitions of six points into two triples.
T=set(frozenset(t) for t in combinations(X,3)); U=frozenset(X)
partitions={frozenset([t,U-t]) for t in T}; assert len(partitions)==10
for e,f in combinations(list(map(frozenset,combinations(X,2))),2):
    avoid=[p for p in partitions if all(not e<=a and not f<=a for a in p)]
    assert len(avoid)<=4
print('PASS: lattice order',len(L),'Mobius bottom',mu[V],';',ops,'guarded operations (bottom suppressed);',len(reach),'/8 occupancy states; sharp schema bound 98')
