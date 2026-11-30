#!/usr/bin/env python3
"""Exact certificate: a 12-point complement-free (6,5)-cover containing
an S(4,5,11) point sublink has at least 148 blocks. Standard library only.
"""
from itertools import combinations
from collections import Counter

S=set([61,94,107,167,186,205,211,244,271,307,341,358,376,406,409,428,458,481,535,558,601,613,626,651,668,689,710,744,794,809,820,835,844,901,930,976,1051,1078,1095,1132,1137,1166,1173,1193,1240,1250,1308,1317,1322,1353,1362,1411,1456,1476,1549,1571,1592,1610,1620,1682,1700,1729,1798,1809,1888,1928])
def masks(k):
    return [sum(1<<j for j in c) for c in combinations(range(11),k)]
assert len(S)==66 and all(s.bit_count()==5 for s in S)
assert all(sum(s&t==t for s in S)==1 for t in masks(4))
V=[b for b in masks(5) if b not in S];N=len(V)
assert N==396
adj=[[j for j,b in enumerate(V) if not a&b] for a in V]
assert all(len(a)==5 for a in adj)
# P = 816 I + 79 A - 1307 A^2 - 43 A^3 + 399 A^4
#     + 17 A^5 - 37 A^6 - A^7 + A^8.
# Directly check AP=180I and entry histogram, not a floating spectrum.
def leftA(P):
    return [[sum(P[j][c] for j in adj[i]) for c in range(N)] for i in range(N)]
P=[[0]*N for _ in range(N)]
for a in [1,-1,-37,17,399,-43,-1307,79,816]:
    P=leftA(P)
    for i in range(N):P[i][i]+=a
assert all(v==(180 if i==j else 0) for i,row in enumerate(leftA(P)) for j,v in enumerate(row))
hist=Counter({-14:20,-4:270,6:40,16:61,36:5})
assert all(Counter(row)==hist for row in P)
assert all(P[i][j]==P[j][i] for i in range(N) for j in range(N))
assert all(sum(row)==36 for row in P)
row=sorted(P[0]);
for K in range(66,148):
    for h in range(K-66+1):
        m=K-66-h;E=5*m+h-N
        if E<0:continue
        assert 0<m<=N
        U=sum(row[-m:]);Vminus=-sum(row[:m]);rhs=E*U+h*Vminus
        assert rhs<144*m, (K,h,m,E,rhs)
        print(f'K={K} h={h} m={m}: upper {rhs} < required {144*m}')
print('PASS: no cover with <=147 blocks containing a Witt point sublink')
