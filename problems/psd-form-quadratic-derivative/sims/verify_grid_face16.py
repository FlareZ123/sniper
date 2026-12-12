#!/usr/bin/env python3
"""Exact rank certificates for the saturated 4x4 grid normal-space theorem."""
from itertools import combinations
from collections import defaultdict
from math import prod

P=1009

def comps(n,d):
    if d==1:
        yield (n,); return
    for a in range(n+1):
        for b in comps(n-a,d-1): yield (a,*b)

def char(e):
    return ((e[1]+e[3])%2,(e[2]+e[3])%2,(e[4]+e[6])%2,(e[5]+e[6])%2)

def fall(a,b):
    return prod(range(a-b+1,a+1)) if a>=b else 0

def rank(rows):
    a=[[x%P for x in r] for r in rows]
    h=0
    for j in range(len(a[0])):
        k=next((k for k in range(h,len(a)) if a[k][j]),None)
        if k is None: continue
        a[h],a[k]=a[k],a[h]
        v=pow(a[h][j],-1,P)
        a[h]=[(x*v)%P for x in a[h]]
        for k in range(h+1,len(a)):
            if a[k][j]:
                v=a[k][j]
                a[k]=[(x-v*y)%P for x,y in zip(a[k],a[h])]
        h+=1
        if h==len(a): break
    return h

groups=defaultdict(list)
for e in comps(6,7):groups[char(e)].append(e)
rows=list(comps(3,7)); total=0
for c,es in sorted(groups.items()):
    k=rank([[prod(fall(a,b) for a,b in zip(e,r)) for e in es] for r in rows])
    expect=84 if not any(c) else 60 if (not any(c[:2]) or not any(c[2:])) else 48
    assert k==expect,(c,k,expect)
    total+=k
assert total==876 and sum(map(len,groups.values()))==924
print('PASS Walsh third-jet rank >=876; nullity <=48')

# 48 literal monomials in eight variables, restricted by y4=sum(x)-y1-y2-y3.
E=[]
for e in comps(6,8):
    if max(e[:4])+max(e[4:])<=2:E.append(e)
assert len(E)==48
cols=[]
for e in E:
    poly={e[:7]:1}
    for _ in range(e[7]):
        nex=defaultdict(int)
        for m,v in poly.items():
            for i in range(7):
                a=list(m);a[i]+=1
                nex[tuple(a)]+=v*(1 if i<4 else -1)
        poly=nex
    cols.append(poly)
assert rank([[c.get(e,0) for c in cols] for e in comps(6,7)])==48
print('PASS all 48 literal restrictions independent; exact real jet nullity 48')

# Also check the eight cubic triple products are independent on W.
cols=[]
for offset in (0,4):
    for I in combinations(range(offset,offset+4),3):
        e=tuple(int(i in I) for i in range(8))
        poly={e[:7]:1}
        if e[7]:
            poly={tuple(x+int(i==j) for j,x in enumerate(e[:7])): (1 if i<4 else -1) for i in range(7)}
        cols.append(poly)
assert rank([[c.get(e,0) for c in cols] for e in comps(3,7)])==8
print('PASS eight double-point cubic generators independent')
