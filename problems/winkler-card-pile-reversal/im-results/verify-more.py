#!/usr/bin/env python3
from pathlib import Path
from collections import Counter

def replay(n):
    p=list(map(int,Path(__file__).with_name(f"n{n}.moves").read_text().split()))
    s=[[n-i,n-i] for i in range(n)]
    o,c=Counter(),Counter()
    for t,i in enumerate(p,1):
        assert 1<=i<n
        j=i-1
        l,h=s[j]; m,k=s[j+1]
        assert l>=m and h>=k and h>m,(n,t,i,s[j:j+2])
        for b in (j,j+1): o[b]+=int(s[b][0]==s[b][1])
        s[j][1],s[j+1][0]=s[j+1][0],s[j][1]
        for b in (j,j+1):
            s[b].sort()
            c[b]+=int(s[b][0]==s[b][1])
    bound=(n*(2*n-1)+2)//3
    assert len(p)==bound and s==[[i,i] for i in range(1,n+1)]
    assert sum(o.values())==sum(c.values())==3*bound-2*n*(n-1)
    if n%3!=1: assert all(o[i]==c[i]==1 for i in range(n))
    print(f"PASS: a({n})={bound}, opens={sum(o.values())}, closes={sum(c.values())}")

if __name__=="__main__":
    for n in (24,26,28,30): replay(n)
