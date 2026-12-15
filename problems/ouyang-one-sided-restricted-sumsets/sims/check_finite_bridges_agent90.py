#!/usr/bin/env python3
"""Small exact independent bridges for the n=16 finite-prime audit."""
from math import comb

def M(s,k):
    q,r=divmod(s,k)
    return (k-r)*comb(q,2)+r*comb(q+1,2)

def gap(B,g):
    return sum((b+u in B) or (b+u-g-1 in B) for b in B for u in range(1,g+1))

def maxgap(f,m=24,budget=448):
    # At most m nonzero gaps, with a cost budget (not exact cost).
    dp=[0]*(budget+1)
    for _ in range(m):
        nxt=dp[:]
        for g,c in enumerate(f[1:],1):
            for v in range(c,budget+1):
                nxt[v]=max(nxt[v],g+dp[v-c])
        dp=nxt
    return dp[-1]

f=[0]
for g in range(1,28):
    a=2*M(16,(29+g)//(g+1))
    if 2*g+1>=28:
        s=min(16,2*(28-g))
        a=max(a,240-(16+s%2)*(s//2))
    f.append(a)
f[1]=max(f[1],4)
assert maxgap(f)==87
special=[]
for j in range(14):
    B=set()
    pos=0
    for i in range(14):
        l=3 if i==j else 1
        B.update(range(pos,pos+l))
        pos+=l+1
    assert len(B)==16 and min(B)==0 and max(B)==28 and gap(B,1)==3
    special.append(B)
assert len({frozenset(B) for B in special})==14
f3=[0]+[min(gap(B,g) for B in special) for g in range(1,28)]
assert maxgap(f3)==68
print("SPAN28 PASS general p<=111, triple-run p<=92, 14 explicit shapes")

B=set(range(8))|set(range(10,18))
g=[gap(B,i) for i in range(1,17)]
assert g==[16,32,48,64,80,96,112,112,112,128,144,160,176,192,208,224]
assert all(9*c>=112*i for i,c in enumerate(g,1))
assert [i for i,c in enumerate(g,1) if 9*c==112*i]==[9]
assert 112*(59-23)==9*448
assert 9 not in B and (-1)%59 not in B and 10 in B and -1+10==9
print("DENSE EXCEPTION PASS p=59,m=23 four 9-gaps forced; additional incidence")
