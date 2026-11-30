#!/usr/bin/env python3
"""Exact finite arithmetic checks; Harper and classified-code completeness are cited inputs."""
from itertools import combinations
from collections import Counter
CODES=[
[0,7,25,42,63,85,90,99,109,112,142,147,161,182,184,194,201,220,228,251],
[0,7,25,42,63,85,90,99,109,112,139,146,156,164,177,193,206,232,246,251],
[0,7,25,43,62,84,90,98,109,113,141,146,166,168,181,193,206,215,251,252],
[0,7,25,42,63,75,76,86,101,115,120,142,147,148,169,193,218,221,226,239],
[0,7,25,42,63,75,76,86,101,115,120,142,147,169,180,193,218,221,226,239]]
def hood(x,n): return {x^(1<<j) for j in range(n)}
def closed(S,n): return set(S)|set().union(*(hood(x,n) for x in S))
def char(x,a): return 1-2*((x&a).bit_count()%2)
order=sorted(range(256),key=lambda x:(x.bit_count(),tuple(j for j in range(8) if x>>j&1)))
w=[len(closed(order[:a],8)) for a in range(1,129)]
assert w[:9]==[9,16,22,27,31,34,36,37,37]
assert min(w[a-1]-a for a in range(10,129))==33
assert all(512+9*w[a-1]-13*a>620 for a in range(2,10))
print("Harper:",w[:9],"minimum boundary 10..128 =",min(w[a-1]-a for a in range(10,129)))
print("mixed parity lower bounds:",[(512+9*w[a-1]-13*a+19)//20 for a in range(2,10)])
for i,C in enumerate(CODES,1):
    assert len(set(C))==20 and all(0<=c<256 for c in C)
    assert all((u^v).bit_count()>=3 for u,v in combinations(C,2))
    hits={x:[c for c in C if (x^c).bit_count()<=2] for x in range(256) if x not in C}
    single=[q[0] for q in hits.values() if len(q)==1]
    assert len(set(single))<=1
    print("code",i,sorted(Counter(map(len,hits.values())).items()),"unique targets",len(set(single)))
def syndrome(v):
    s=0
    for j in range(7):
        if v>>j&1: s^=j+1
    return s
S={x for x in range(256) if syndrome(x)==0}
k=[len(S&({y}|hood(y,8))) for y in range(256)]
assert len(S)==32 and Counter(k)=={1:224,2:32}
print("syndrome:",len(S),dict(Counter(k)))
freq=[a for a in range(512) if a.bit_count()==5]
for r in (0,2,4):
    C=set(range(1<<r)); D=closed(C,9)
    for a in freq:
        assert sum(char(x,a) for x in D)==(-r*(1<<r) if not a&((1<<r)-1) else 0)
C=set(range(8))-{0,7}; D=closed(C,9)
assert len(D)==44
for a in freq:
    assert sum(char(x,a) for x in D)==(-16 if not a&7 else 0)
print("tile Fourier checks passed")
edges=list(combinations(range(9),2)); rows=[]
for R in combinations(range(9),4):
    R=set(R)
    rows.append(sum(1<<i for i,(u,v) in enumerate(edges) if u in R and v in R))
basis={}
for row in rows:
    while row:
        j=row.bit_length()-1
        if j in basis: row^=basis[j]
        else: basis[j]=row; break
assert len(basis)==35
print("direction parity rank",len(basis))
