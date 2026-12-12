#!/usr/bin/env python3
"""Independent exact slope-profile census, support and inverse layers."""
from functools import lru_cache
from math import factorial
from collections import defaultdict
S={39*i+40*j+47*k for i in range(12) for j in range(12) for k in range(10)}
F=389
for n in range(390):assert (n in S)==(n>=40*(n%39%8)+47*(n%39//8))
for i in range(5):
    supp=[j for j in range(39) if F-39*i-j not in S]
    assert supp==[j for j in range(39) if any(j==a+7*b for a in range(i+1) for b in range(a+2))]
assert all(n in S for n in range(351,382))
# Explicit precompute of all progression endpoints, then the greedy table.
P={}
for k in range(1,37):
    for b in range(1,k+1):
        if k%b:continue
        P[k,b]=[[n+(k//b-1)*b for n in range(39,F-(k//b-1)*b) if n%b==r and all(n+i*b in S for i in range(k//b))] for r in range(b)]
@lru_cache(None)
def place(a,k,b):
    return max(min((e for e in row if e-(k//b-1)*b>a),default=F) for row in P[k,b])
D=[0]
for n in range(1,37):D.append(max(place(D[n-k],k,b) for k in range(1,min(23,n)+1) for b in range(1,k+1) if k%b==0))
assert D==[0,39,40,80,120,160,200,240,280,281,282,283,284,285,286,287,327,328,329,330,331,332,333,334,358,359,360,361,362,363,364,365,366,367,368,369,370]
@lru_cache(None)
def tail(a,n):
    if not n:return a
    return max(tail(place(a,k,b),n-k) for k in range(1,n+1) for b in range(1,k+1) if k%b==0)
expected={(24,1):8,(24,3):8,(24,2):9,(25,1):7,(25,5):7,(26,1):7,(26,2):7,(27,1):7,(27,3):7,(28,1):7,(28,2):7,(29,1):7,(32,1):0,(32,2):0,(32,4):0,(32,8):0,(33,1):0,(33,3):0,(34,1):0,(34,2):0,(35,1):0,(36,1):0,(36,2):0,(36,3):0,(36,4):0}
count=0
for k in range(24,37):
 for b in range(1,k+1):
  if k%b:continue
  for L in range(37-k):
   for R in range(37-k-L):
    assert (tail(place(D[L],k,b),R)==F)==(R>=expected.get((k,b),F))
    count+=1
print('packing: all',count,'large-block cases; exact D vector and failure thresholds PASS')
# Independent direct recurrence in Z[u,v,w][[X]], not multinomial enumeration.
c=[{(0,0,0):1}]
for j in range(1,39):
    z=defaultdict(int)
    for h,sg,idx in [(1,-1,0),(7,-1,1),(15,-1,2),(8,1,None)]:
        if h>j:continue
        for m,a in c[j-h].items():
            v=list(m)
            if idx is not None:v[idx]+=1
            z[tuple(v)]+=sg*a
    c.append({m:a for m,a in z.items() if a})
# Compare every term with the closed multinomial formula; then classify
# positive and negative charge and powers of invariant ideal J.
for j in range(39):
    exact={}
    for a in range(j+1):
     for b in range(j//7+1):
      for w in range(j//15+1):
       h=j-a-7*b-15*w
       if h<0 or h%8:continue
       e=h//8;exact[a,b,w]=(-1)**(a+b+w)*factorial(a+b+w+e)//(factorial(a)*factorial(b)*factorial(w)*factorial(e))
    assert c[j]==exact
for j in range(25,39):
    inv=defaultdict(list)
    for (a,b,w),v in c[j].items():
        charge=a-b-w;r=j%8
        assert charge%8==r and charge>=r-8
        z=min(a,b+w)+(max(0,charge-r)//8)
        inv[z].append(((a,b,w),v))
    print(j,'principal',sorted(inv[0]),'single invariant',sorted(inv[1]))
# Exceptional layers: substitute valuations measured in powers of u or v.
# Reduction mod p after extracting the exact uniformizer power.
def layer(j,p,weights,eweight,limit):
    z=defaultdict(int)
    for (a,b,w),v in c[j].items():
        t=0
        while v%p==0:v//=p;t+=1
        h=a*weights[0]+b*weights[1]+w*weights[2]+t*eweight
        if h<=limit:z[h,a,b,w,t]=(z[h,a,b,w,t]+v)%p
    return dict(z)
print('p5 layers')
for j in range(25,39):print(j,layer(j,5,(1,3,3),4,6))
print('p2 layers')
for j in range(25,39):print(j,layer(j,2,(7,1,5),4,5))
print('ALL PASS')
