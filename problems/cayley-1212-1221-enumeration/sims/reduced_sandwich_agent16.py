#!/usr/bin/env python3
"""Exact reduced-word Newton polynomial for all fixed-alphabet sandwich avoiders."""
from collections import Counter
from itertools import product
from math import comb
from sandwich_pole_witness_agent16 import pole

def reduced(k,q):
    pairs=tuple((a,b) for a in range(k) for b in range(a+1,k))
    start=(0,)*(k-1)
    D=Counter({(start,(0,)*len(pairs)):1});out=[]
    for h in range(pole(k,q+1)+1):
        out.append(sum(v for (s,c),v in D.items() if 1 not in s))
        E=Counter()
        for (s,c),v in D.items():
            A={a for a in range(k-1) if s[a]==1}
            distinguished=min(A) if A else k-1
            for b in range(k):
                cc=tuple(x+int(j==b and i in A) for (i,j),x in zip(pairs,c))
                if max(cc,default=0)>q:continue
                if b==k-1:
                    if b!=distinguished:E[s,cc]+=v
                    continue
                if s[b]==2:continue
                for status in (1,2):
                    if s[b]==1 and status==1 and b==distinguished:continue
                    ss=s[:b]+(status,)+s[b+1:]
                    E[ss,cc]+=v
        D=E
    assert out[-1]==0,(k,q,out)
    assert out[-2]>0,(k,q,out)
    return out[:-1]

def value(B,n):return sum(c*comb(n,i) for i,c in enumerate(B) if i<=n)

def literal(k,n,q):
    total=0
    for w in product(range(k),repeat=n):
        f={a:w.index(a) for a in set(w)};l={a:n-1-w[::-1].index(a) for a in f}
        if all(sum(w[i]==b for i in range(f[a]+1,l[a]))<=q for a in f for b in f if a<b):total+=1
    return total

if __name__=='__main__':
 tests=0;words=0
 for k in range(1,5):
  for q in range(1,4):
   B=reduced(k,q)
   for n in range(9 if k<4 else 8):
    v=literal(k,n,q);assert value(B,n)==v,(k,q,n,B,v)
    tests+=1;words+=k**n
   print(k,q,len(B)-1,B[-1],sum(B),flush=True)
 print('PASS',tests,'length/threshold totals; literal words scanned',words)
