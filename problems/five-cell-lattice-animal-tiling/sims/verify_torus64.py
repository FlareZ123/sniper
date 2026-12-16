#!/usr/bin/env python3
"""Independent exact coverage/orbit verifier for torus64.cpp output."""
from collections import Counter
from math import comb, gcd
from pathlib import Path
import sys
M=10;Q=M*M
def shape(raw):
    p=tuple(tuple(map(int,x.split(','))) for x in raw)
    assert len(p)==5 and p[0]==(0,0) and len(set(p))==5
    assert all(0<=x<M and 0<=y<M for x,y in p)
    assert tuple(sorted(p,key=lambda q:q[0]+M*q[1]))==p
    return p
def rotate(p,j):
    x,y=p
    return ((x,y),(-y,x),(-x,-y),(y,-x))[j]
def check(A,rest):
    a,b,c=map(int,rest[:3]);assert a>0 and c>0 and 0<=b<a and M%a==M%c==0 and (M//c*b)%a==0
    assert a*c%5==0 and a*c<=100
    covered=[]
    for tok in rest[3:]:
        j,x,y=map(int,tok.split(','));assert 0<=j<4 and 0<=x<a and 0<=y<c
        for pt in A:
            u,v=rotate(pt,j);u+=x;v+=y
            q,r=divmod(v,c);covered.append((u-q*b)%a+a*r)
    assert sorted(covered)==list(range(a*c))
    return a*c
units=[(x,y,s) for x in range(M) for y in range(M) if gcd(x*x+y*y,M)==1 for s in (-1,1)]
assert len(units)==64
perms=[tuple((a*x-b*s*y)%M+M*((b*x+a*s*y)%M) for y in range(M) for x in range(M)) for a,b,s in units]
assert len(set(perms))==64 and all(len(set(p))==Q for p in perms)
def orbit(A):
    O=set()
    for x,y in A:
        diffs=[(u-x)%M+M*((v-y)%M) for u,v in A if (u,v)!=(x,y)]
        for p in perms:
            vals=sorted(p[i] for i in diffs);assert vals[0]>0
            k=0
            for v in vals:k=k*Q+v
            O.add(k)
    return O
seen=bytearray((Q**4+7)//8)
classes=Counter();hist=Counter();weighted=Counter();weighted_hist=Counter();cap=Counter();nr=0
for good,path in [(True,sys.argv[1]),(False,sys.argv[2])]:
    for line in Path(path).read_text().splitlines():
        raw=line.split();A=shape(raw[:5]);rest=raw[5:]
        if good: idx=check(A,rest)
        else: assert len(rest)==1 and rest[0] in ('0','1');cap[rest[0]]+=1
        O=orbit(A)
        for k in O:
            q,r=divmod(k,8);assert not seen[q]>>r&1;seen[q]|=1<<r
        nr+=len(O)
        profile=tuple(sorted(Counter((x%5,y%5) for x,y in A).values(),reverse=True))
        classes[good,profile]+=1;weighted[good,profile]+=20*len(O)
        if good:hist[idx]+=1;weighted_hist[idx]+=20*len(O)
assert nr==comb(99,4)
assert sum(weighted.values())==comb(100,5)
print('anchored',nr,'literal',sum(weighted.values()),'orbits',sum(classes.values()))
print('classes',sorted(classes.items()))
print('literal counts',sorted(weighted.items()))
print('positive index histogram',sorted(hist.items()))
print('positive literal histogram',sorted(weighted_hist.items()))
print('positive total',sum(v for (g,p),v in weighted.items() if g),'remainder',sum(v for (g,p),v in weighted.items() if not g),'cap counts',dict(cap))
