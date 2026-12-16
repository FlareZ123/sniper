#!/usr/bin/env python3
"""Direct exact certificate for additional monomial special-direction witnesses."""
from collections import Counter
cases=[
(43,21,7,[(0,1,21,28),(1,36,21,28),(16,10,0,70),(41,6,21,28),(2,31,21,112),(14,36,21,28),(12,7,21,28),(8,7,21,28),(34,1,21,28),(6,36,21,28),(38,37,21,28),(11,7,21,28)]),
]
cases.append((43, 15, 14, [(43, 3, 1, 70), (0, 32, 29, 42), (1, 33, 29, 14), (42, 33, 29, 14), (2, 27, 29, 14), (41, 27, 29, 14), (3, 11, 1, 42), (40, 11, 1, 42), (4, 27, 29, 14), (39, 27, 29, 14), (12, 16, 1, 14), (31, 16, 1, 14), (13, 32, 29, 42), (30, 32, 29, 42), (20, 10, 1, 14), (23, 10, 1, 14)]))
cases.append((61, 30, 15, [(61, 1, 30, 60), (0, 1, 30, 60), (1, 30, 60, 30), (47, 30, 0, 30), (13, 30, 0, 30), (3, 11, 30, 60), (19, 11, 30, 60), (39, 11, 30, 60), (7, 50, 30, 60), (24, 50, 30, 60), (30, 50, 30, 60), (28, 1, 30, 60), (35, 1, 30, 60), (59, 1, 30, 60), (36, 50, 30, 60), (45, 50, 30, 60), (41, 50, 30, 60)]))
for p,n,d,rows in cases:
    k=len(rows); assert len({t for t,*_ in rows})==k
    for t,a,c,v in rows:
        r=[(a*pow(x,d,p)+c)%p for x in range(p)]
        assert sum(r)==p*n and sum((z-n)**2 for z in r)==p*v and v>0
    assert sum(v for t,a,c,v in rows)==n*(p-n)
    for j in range(d+1):
        assert sum(a*(int(j==d) if t==p else pow(t,j,p)) for t,a,c,v in rows)%p==0
    assert sum(c for t,a,c,v in rows)%p==(k-1)*n%p
    ell=lambda t,x,y: y if t==p else (x+t*y)%p
    base=(k-1)*n
    W={(x,y):sum((a*pow(ell(t,x,y),d,p)+c)%p for t,a,c,v in rows) for x in range(p) for y in range(p)}
    assert Counter(W.values())=={base:p*(p-n),base+p:p*n}
    S=[z for z,w in W.items() if w==base+p]
    profile={t:[0]*p for t in range(p+1)}
    for x,y in S:
        for t in range(p+1):profile[t][ell(t,x,y)]+=1
    assert {t for t,r in profile.items() if len(set(r))>1}=={t for t,*_ in rows}
    for t,a,c,v in rows:assert profile[t]==[(a*pow(x,d,p)+c)%p for x in range(p)]
    print('PASS p,k,d,n,|S|=',p,k,d,n,len(S),'hist=',Counter(W.values()),'special=',sorted(t for t,*_ in rows))
