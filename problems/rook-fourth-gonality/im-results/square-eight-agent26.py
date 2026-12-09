#!/usr/bin/env python3
"""Exact finite certificate for the entire 8 x 8 rook rank-degree function.
Run with Python 3 (standard library only). No divisor-class census.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, permutations

N = 8
D_MAX = N*N*(N-2)

def valid(a, b):
    return all(2*N*sum(a[-s:]) <= 2*s*b+(2*N-1)*s*(N-s)
               for s in range(1,N))

def cost(a, T):
    return sum(max(0,x-i+T) for i,x in enumerate(a))

def baseline(b,T):
    return cost([int(i>=N-b) for i in range(N)],T)

def upper(w):
    T,b=divmod(w,N)
    return baseline(b,T+1)+int(w==20)

def C(g):
    a,b=divmod(g,N)
    t=[max(0,a+int(i>=N-b)+1-i) for i in range(N)]
    return sum(x*(x+1)//2 for x in t)

def prediction(d):
    g=(d+N-1)//N
    return max(C(g-1),C(g)-(N*g-d))


# 1. Complete signed-row census in the bounded normalized interval.
# The singleton/complement inequalities imply -8 <= a_i <= 8.
rows=defaultdict(list)
bad_count=0
for a in combinations_with_replacement(range(-N,N+1),N):
    b=sum(a)
    if not 0<=b<N or not valid(a,b):
        continue
    rows[b].append(a)
    assert cost(a,0)==0
    for T in range(1,N):
        f=cost(a,T)
        assert f<=baseline(b,T)+int((b,T)==(4,3))
        if f>baseline(b,T):
            assert (b,T,f)==(4,3,7)
            assert all(a[i]-i+T>0 for i in range(4,8))
            assert all(a[i]-i+T<=0 for i in range(4))
            assert sum(a[4:])==17 # zero slack for s=4
            bad_count+=1
assert sum(map(len,rows.values()))==21761
assert bad_count==100

# 2. Enumerate exactly the excessive row-degree residual multisets.
# z_i=w_i^*+N*i: 0<=z_{i+1}-z_i<=N, sum z_i=d.
NEG=-10**6
@lru_cache(None)
def suffix(i,z,d):
    if i==N:
        return 0 if d==0 else NEG
    r=N-i
    if d<r*z or d>r*z+N*r*(r+1)//2:
        return NEG
    return max(upper(zz-N*i)+suffix(i+1,zz,d-zz)
               for zz in range(z,z+N+1))


def enumerate_excess(i,z,d,bound,p):
    if i==N:
        if d==0 and bound<0:
            yield tuple(p),-bound
        return
    for zz in range(z,z+N+1):
        f=upper(zz-N*i)
        if f+suffix(i+1,zz,d-zz)>bound:
            yield from enumerate_excess(i+1,zz,d-zz,bound-f,p+[zz])


excessive=[]
for d in range(D_MAX+1):
    B=prediction(d)
    for z in range(-N*(N-1)//2,d//N+1):
        f=upper(z)
        if f+suffix(1,z,d-z)>B:
            for p,e in enumerate_excess(1,z,d-z,B-f,[z]):
                w=tuple(x-N*i for i,x in enumerate(p))
                assert e==1 and w.count(20)==1
                active=tuple(x for x in w if x>=0)
                assert sum(x<N for x in active)==1
                excessive.append((d,w,active))
assert len(excessive)==143
assert len({d for d,w,a in excessive})==43
active_types={a for d,w,a in excessive}
assert len(active_types)==34

# 3. Every nonnegative run ends in the single residual below N.
# Enumerate all possible actual orders of that run (overapproximation).
possible_successors=set()
for active in active_types:
    seen=False
    for p in set(permutations(active)):
        if p[-1]>=N or any(y<x-N for x,y in zip(p,p[1:])):
            continue
        seen=True
        j=p.index(20)
        assert j<len(p)-1
        possible_successors.add(p[j+1])
    assert seen
assert possible_successors=={12,13,14,15,16,24,32,40}

# 4. A saturated bad row A can be fired at zero centered energy cost.
# Thus its next row H, after adding 1 to exactly the four matching
# columns X, must still satisfy the tail inequality. H must have its
# maximal allowed obstruction cost (otherwise the excess already dies).
# Tied cells can be reordered within their equal-entry group.
checks=0
for w in sorted(possible_successors):
    T,b=divmod(w,N); T+=1
    for a in rows[b]:
        if cost(a,T)!=upper(w):
            continue
        last=[max(j for j in range(N) if a[j]==x) for x in a]
        for X in combinations(range(N),4):
            checks+=1
            # A matching cell can be made strictly slack.
            if any(a[j]-last[j]+T<0 for j in X):
                continue
            # Otherwise saturation and electrical minimality prohibit X.
            aa=sorted(x+int(j in X) for j,x in enumerate(a))
            assert not valid(aa,b+4), (w,a,X)
print(f'PASS: {sum(map(len,rows.values()))} normalized rows, {bad_count} anomalous profiles; '
      f'{len(excessive)} excessive residual multisets at 43 degrees, '
      f'{len(active_types)} active patterns, {checks} matching-column checks.')
