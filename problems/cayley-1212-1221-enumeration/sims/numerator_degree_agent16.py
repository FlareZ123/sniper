#!/usr/bin/env python3
from itertools import product
from math import comb,factorial
from collections import Counter
from sandwich_pole_witness_agent16 import endpoints,pole

def event_hist(k,m):
    hist=Counter()
    for w in endpoints(k):
        n=len(w);f=[w.index(b) for b in range(k)];l=[n-1-w[::-1].index(b) for b in range(k)]
        g0=sum(any(f[b]<=i<l[b] for b in range(k)) for i in range(n-1));A=[]
        for b in range(k):
            cap=tuple(m-1-int(f[a]<f[b]<l[a])-int(f[b]!=l[b] and f[a]<l[b]<l[a]) for a in range(b))
            if min(cap,default=0)<0:break
            active=[(i,tuple(a for a in range(b) if f[a]<=i<l[a])) for i in range(f[b],l[b])]
            active=[(i,a) for i,a in active if a]
            def alloc(j,c,z):
                if j==len(active):yield tuple(z);return
                i,H=active[j]
                for t in range(min(c[a] for a in H)+1):
                    cc=tuple(x-t if a in H else x for a,x in enumerate(c));z[i]=t
                    yield from alloc(j+1,cc,z);z[i]=0
            A.append(tuple(alloc(0,cap,[0]*(n-1))))
        else:
            for X in product(*A):
                M=sum(map(sum,X));ways=1
                for i in range(n-1):
                    counts=[x[i] for x in X];v=factorial(sum(counts))
                    for c in counts:v//=factorial(c)
                    ways*=v
                hist[n+M,g0+M]+=ways
    return hist

def num(k,m,H):
    p=pole(k,m);P=Counter()
    for (n,g),a in H.items():
        for i in range(p-g+1):P[n+i]+=a*(-1)**i*comb(p-g,i)
    return {i:v for i,v in P.items() if v}

if __name__=='__main__':
 for k in range(1,5):
  for m in range(2,5):
   H=event_hist(k,m);P=num(k,m,H);p=pole(k,m)
   assert max(P)==p and P[p]==(-1)**(p+k)
   print(k,m,'degree',max(P),'pole',p,'infty',P.get(p,0)*(-1)**p,flush=True)
