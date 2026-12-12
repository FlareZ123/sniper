#!/usr/bin/env python3
"""Exact witness: 15 special directions in F_79^2, 3081 points."""
from collections import Counter
p,n,d=79,39,13
rows=[(1,10,39,52),(23,72,39,52),(55,76,39,52),
      (2,60,0,312),(46,37,0,312),(31,61,78,312),
      (4,72,39,52),(13,76,39,52),(62,10,39,52),
      (10,72,39,52),(72,76,39,52),(76,10,39,52),
      (22,72,39,52),(32,76,39,52),(25,10,39,52)]
k=len(rows)
assert k==15 and len({t for t,*_ in rows})==k
for t,a,c,v in rows:
    r=[(a*pow(x,d,p)+c)%p for x in range(p)]
    assert sum(r)==p*n and sum((z-n)**2 for z in r)==p*v and v>0
assert sum(v for t,a,c,v in rows)==n*(p-n)==1560
assert all(sum(a*pow(t,j,p) for t,a,c,v in rows)%p==0 for j in range(d+1))
assert sum(c for t,a,c,v in rows)==(k-1)*n==546
W={(x,y):sum((a*pow((x+t*y)%p,d,p)+c)%p for t,a,c,v in rows) for x in range(p) for y in range(p)}
assert Counter(W.values())=={546:3160,625:3081}
S=[z for z,w in W.items() if w==625]
assert len(S)==p*n
profile={t:[0]*p for t in range(p+1)}
for x,y in S:
    for t in range(p):profile[t][(x+t*y)%p]+=1
    profile[p][y]+=1
special={t for t,r in profile.items() if len(set(r))>1}
assert special=={t for t,*_ in rows}
for t,a,c,v in rows:assert profile[t]==[(a*pow(x,d,p)+c)%p for x in range(p)]
print('PASS',len(S),Counter(W.values()),'special',sorted(special))
