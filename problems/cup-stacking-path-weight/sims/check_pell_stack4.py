#!/usr/bin/env python3
"""Exact diagnostics for Pell staircase and interval recurrence (not the general proof)."""
from bisect import bisect_left
from collections import Counter
from math import comb
import sys

N = int(sys.argv[1]) if len(sys.argv)>1 else 3000
assert N>=20
c=[1,2]
S=[1,3]
T=[0,2]
while S[-1]<3*N+100:
    c.append(2*c[-1]+c[-2]); S.append(S[-1]+c[-1]); T.append(T[-1]+(len(c)-1)*c[-1])

def B2(m):
    if m==0:return 0
    h=bisect_left(S,m); prev=S[h-1] if h else 0
    return 2*m+(T[h-1] if h else 0)+h*(m-prev)

small=[0,1,3,4,6,9,11,12,14,17,19,22,24,27,31,32,34,37,39,42,44]

def exact_interval(m):
    if m<=20:return small[m]
    h=bisect_left(S,m);r=m-S[h-1]
    correction=(r%2) if h%2 else 2*(r%4 in (2,3))
    assert (B2(m)+correction)%2==0
    return (B2(m)+correction)//2

F=[0]
for m in range(1,N+1):
    F.append(min(m-j+F[m-2*j-1]+2*F[j] for j in range((m+1)//2)))
    assert F[m]==exact_interval(m),(m,F[m],exact_interval(m))
    assert 0<=2*F[m]-B2(m)<=(4 if m==14 else 2)
print(f'PASS interval recurrence/formula and scaled gap through m={N}')

# Compute multiplicity excess by sorting interval endpoint events.
for k in range(2,N+1):
    ev=Counter()
    for z in S:
        lo=max(k-z,z+1);hi=k+z
        ev[lo]+=1;ev[hi+1]-=1
        if z>2*k and c[bisect_left(S,z)]>k:break
    excess=0;curr=0;old=0
    for x,delta in sorted(ev.items()):
        excess+=(x-old)*max(0,curr-1);curr+=delta;old=x
    assert curr==0 and excess==k-2,(k,excess)
print(f'PASS overlap excess through k={N}')

# For selected levels independently compute orbit mass subset-sum support.
for h in range(4,min(15,len(c))):
    mask=1
    for a in range(h//2+1):
        b=h-2*a
        for _ in range(comb(a+b,a)):
            mask|=mask<<(1<<b)
    assert all(bool(mask>>r&1)==(r%2==0 if h%2 else r%4 in (0,1)) for r in range(c[h]+1)),h
print('PASS exact symmetry orbit masses on all selected levels')

# Literal noninterval tight pile. Use the same recursive interval optimizer
# but execute actual stack moves, checking distance and occupancy each time.
from functools import lru_cache
@lru_cache(None)
def interval_moves(left,right,root):
    if left==right:return ()
    ans=[]
    for side,m in ((-1,root-left),(1,right-root)):
        if m==0:continue
        j=min(range((m+1)//2),key=lambda j:m-j+F[m-2*j-1]+2*F[j])
        k=m-j
        l,h=sorted((root+side*(j+1),root+side*m))
        u=root+side*k
        ans.extend(interval_moves(l,h,u));ans.append((u,root))
        if j:
            l,h=sorted((root,root+side*j))
            ans.extend(interval_moves(l,h,root))
    return tuple(ans)
labels=set(range(10,17))|set(range(18,24))|{0}
stacks={x:{x} for x in labels}
weight=0
for lo,hi in [(10,11),(12,12),(14,14),(15,16),(18,23)]:
    k=hi-lo+1; u=13-k if hi<13 else 13+k
    for a,b in interval_moves(lo,hi,u)+((u,13),):
        assert a in stacks and b in stacks and abs(a-b)==len(stacks[a])
        weight+=len(stacks[a]);stacks[b]|=stacks.pop(a)
assert set(stacks)=={0,13} and len(stacks[13])==13
weight+=len(stacks[13]);stacks[0]|=stacks.pop(13)
W=lambda d:0 if d==0 else 2+bisect_left(S,d)
assert 2*weight==sum(W(x) for x in labels)==68
print('PASS explicit noninterval zero-defect group; weight',weight)
