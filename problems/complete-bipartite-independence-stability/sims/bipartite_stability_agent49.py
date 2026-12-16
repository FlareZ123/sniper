#!/usr/bin/env python3
from math import comb,gcd

def count(m,n):
    a=[comb(n,k)+(comb(m,k) if k<=m else 0)-(k==0) for k in range(n,-1,-1)]
    # Positive scaling of rows only. Routh recurrence, exact integer coefficients.
    w=(n+2)//2
    a0=a[0::2]+[0]*w; a1=a[1::2]+[0]*w
    prev=a0[:w];cur=a1[:w]
    signs=[prev[0]>0,cur[0]>0]
    assert prev[0] and cur[0], (m,n,0)
    for i in range(2,n+1):
        # new first entry (cur[0]*prev[1]-prev[0]*cur[1])/cur[0]
        # multiply by abs(cur[0]) so preserve row sign.
        t=1 if cur[0]>0 else -1
        nxt=[t*(cur[0]*prev[j+1]-prev[0]*cur[j+1]) for j in range(w-1)]+[0]
        d=0
        for x in nxt: d=gcd(d,abs(x))
        assert d and nxt[0], (m,n,i)
        nxt=[x//d for x in nxt]
        signs.append(nxt[0]>0)
        prev,cur=cur,nxt
    return sum(a!=b for a,b in zip(signs,signs[1:]))

for m in range(1,10):
    bad=[]
    for n in range(m,m+m*m):
        c=count(m,n)
        if c:bad.append((n,c))
    assert bad == ([(n,2) for n in range(22,27)] if m==9 else []), (m,bad)
    print(m,bad)
