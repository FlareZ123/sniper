#!/usr/bin/env python3
# Binary support orbit census. Mask bits index nonzero vectors 1..15.
from collections import Counter, deque
from itertools import product
R=[sum(((a&v).bit_count()%2)<<(v-1) for v in range(1,16)) for a in range(16)]
# Elementary row additions generate GL(4,2) (swaps are triple additions).
G=[[v ^ (((v>>j)&1)<<i) for v in range(1,16)] for i in range(4) for j in range(4) if i!=j]
# precompute permutations of support masks; use recurrence
P=[]
for g in G:
    p=[0]*32768
    for s in range(1,32768):
        bit=s&-s; p[s]=p[s^bit]|(1<<(g[bit.bit_length()-1]-1))
    P.append(p)
remaining=set(range(32768)); rec=[]
while remaining:
    r=min(remaining); orbit={r}; Q=deque([r])
    while Q:
        s=Q.popleft()
        for p in P:
            t=p[s]
            if t not in orbit: orbit.add(t); Q.append(t)
    remaining-=orbit
    size=r.bit_count(); delta=size; witness=0; x=r
    while True:
        d=size-2*min(((x^a)&r).bit_count() for a in R)
        if d<delta:delta=d;witness=x
        if x==0:break
        x=(x-1)&r
    rec.append((r,size,len(orbit),delta,witness))
print('orbits',len(rec),'total',sum(t[2] for t in rec))
print('rep size orbit delta witness')
for t in rec:print(*t)
print('exceptional',[(r,k,c,d,w) for r,k,c,d,w in rec if d>3 and k%2])
# Test even multiplicity forbidden type removal. Explicit signs and +/-2 certificate.
for r, types in [(sum(1<<(v-1) for v in range(9,16)),range(1,8)),(sum(1<<(v-1) for v in range(5,16)),range(1,4))]:
    for v in types:
        x=r; k=r.bit_count(); sols=[]
        while True:
            for b in [-2,2]:
                d=max(k-2*((x^R[a])&r).bit_count()+b*(1-2*((a&v).bit_count()%2)) for a in range(16))
                if d<=3:sols.append((x,b,d));break
            if sols:break
            if x==0:break
            x=(x-1)&r
        assert sols
        print('forbidden witness',r,v,*sols[0])
