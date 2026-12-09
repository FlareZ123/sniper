#!/usr/bin/env python3
"""Independent endpoint/marker-allocation census for sandwich extremes."""
from itertools import product
from functools import lru_cache
from math import factorial,comb
from sandwich_pole_witness_agent16 import endpoints,pole

def expected(k,m):
    if k==1 or k==2:return 1
    if k==3:return 2
    if k==4:return 6+4*comb(2*m-1,m-1)
    return 6*factorial((k-3)*(m-1))//factorial(m-1)**(k-3)

def target_length(k,m):
    q={1:0,2:1,3:3}.get(k,3*k-7)
    return 3*k-2+(2*m-3)*q

def evaluate(w,m):
    k=max(w)+1;n=len(w)
    f=[w.index(b) for b in range(k)];l=[n-1-w[::-1].index(b) for b in range(k)]
    g0=sum(any(f[b]<=i<l[b] for b in range(k)) for i in range(n-1))
    A=[];M=0
    for b in range(k):
        cap=tuple(m-1-int(f[a]<f[b]<l[a])-int(f[b]!=l[b] and f[a]<l[b]<l[a]) for a in range(b))
        if min(cap,default=0)<0:return None
        active=[(i,tuple(a for a in range(b) if f[a]<=i<l[a])) for i in range(f[b],l[b])]
        active=[(i,a) for i,a in active if a]
        @lru_cache(None)
        def dp(j,c):
            if j==len(active):return 0
            _,H=active[j]
            return max(t+dp(j+1,tuple(x-t if a in H else x for a,x in enumerate(c))) for t in range(min(c[a] for a in H)+1))
        M+=dp(0,cap)
        def allocations(j,c,z):
            if j==len(active):yield tuple(z);return
            i,H=active[j]
            for t in range(min(c[a] for a in H)+1):
                cc=tuple(x-t if a in H else x for a,x in enumerate(c))
                if t+dp(j+1,cc)==dp(j,c):
                    z[i]=t;yield from allocations(j+1,cc,z);z[i]=0
        A.append(tuple(allocations(0,cap,[0]*(n-1))))
    e=sum(sum(any(f[a]<x<l[a] for a in range(b)) for x in (f[b],l[b])) for b in range(k) if f[b]<l[b])
    s=sum(a==b for a,b in zip(f,l))
    upper=s+g0+2*M+e
    pp=g0+M
    if pp!=pole(k,m) and upper!=target_length(k,m):return None
    count=0; prim=0
    for X in product(*A):
        ways=1;valid=True
        for i in range(n-1):
            counts=[x[i] for x in X]; total=sum(counts)
            ways*=factorial(total)
            for c in counts:ways//=factorial(c)
            if w[i]==w[i+1] and not total:valid=False
        count+=ways
        if valid:prim+=ways
    return pp,upper,count,prim

if __name__=='__main__':
 for k in range(1,5):
  for m in range(2,7):
   p=0;L=0;ep=0;el=0
   for w in endpoints(k):
    x=evaluate(w,m)
    if x is None:continue
    pp,upper,count,prim=x
    if pp==pole(k,m):p+=count;ep+=1
    if upper==target_length(k,m):L+=prim;el+=bool(prim)
   assert L==expected(k,m),(k,m,L,expected(k,m))
   if m>2:assert p==expected(k,m),(k,m,p,expected(k,m))
   print(k,m,p,L,ep,el,flush=True)
