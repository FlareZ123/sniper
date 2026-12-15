#!/usr/bin/env python3
"""Independent finite local check of the analytic honeycomb lemma.
Enumerate every translation class of connected left sets through size 7."""
from collections import Counter
T=((0,0),(1,0),(0,1))
D={ (a-c,b-d) for a,b in T for c,d in T }-{(0,0)}
def norm(U):
    a,b=min(U)
    return tuple(sorted((x-a,y-b) for x,y in U))
def profile(U):
    C=Counter((x-a,y-b) for x,y in U for a,b in T)
    p=sum(any(C[x-a,y-b]==1 for a,b in T) for x,y in U)
    return len(U)+p-len(C),p,Counter(C.values())
hexagon=norm({(0,0)}|D)
A={((0,0),)}
for n in range(1,8):
    positive=[]
    for U in A:
        s,p,e=profile(U)
        if s>0:
            positive.append((U,s,p,e))
            assert n==7 and U==hexagon and s==1 and p==6
            assert e[1]==6 and e[2]==3 and e[3]==3
    print("connected translation classes",n,len(A),"positive",len(positive),flush=True)
    if n==7:
        assert len(positive)==1
        break
    B=set()
    for U in A:
        V=set(U)
        for x,y in U:
            for a,b in D:
                q=(x+a,y+b)
                if q not in V: B.add(norm(V|{q}))
    A=B
print("PASS: minimum 7 and unique translated seven-point hexagon")
