#!/usr/bin/env python3
"""Exact witness: 11 special directions in F_43^2, 903 points."""
from collections import Counter
p,n,d=43,21,7
rows=[(0, 27, 0, 70), (1, 1, 21, 28), (2, 35, 21, 84), (28, 36, 21, 28), (18, 37, 21, 28), (41, 36, 21, 28), (11, 5, 21, 84), (21, 36, 21, 28), (9, 1, 21, 28), (7, 7, 21, 28), (8, 37, 21, 28)]
k=len(rows)
assert k==11 and len({t for t,*_ in rows})==k
for t,a,c,v in rows:
    r=[(a*pow(x,d,p)+c)%p for x in range(p)]
    assert sum(r)==p*n and sum((z-n)**2 for z in r)==p*v and v>0
assert sum(v for t,a,c,v in rows)==n*(p-n)==462
assert all(sum(a*pow(t,j,p) for t,a,c,v in rows)%p==0 for j in range(d+1))
assert sum(c for t,a,c,v in rows)==(k-1)*n==210
W={(x,y):sum((a*pow((x+t*y)%p,d,p)+c)%p for t,a,c,v in rows) for x in range(p) for y in range(p)}
assert Counter(W.values())=={210:946,253:903}
S=[z for z,w in W.items() if w==253]
assert len(S)==p*n
profile={t:[0]*p for t in range(p+1)}
for x,y in S:
    for t in range(p):profile[t][(x+t*y)%p]+=1
    profile[p][y]+=1
special={t for t,r in profile.items() if len(set(r))>1}
assert special=={t for t,*_ in rows}
for t,a,c,v in rows:assert profile[t]==[(a*pow(x,d,p)+c)%p for x in range(p)]
print('PASS',len(S),Counter(W.values()),'special',sorted(special))
