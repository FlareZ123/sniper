#!/usr/bin/env python3
"""Exact filtered monomial span of all at-most-two-dimensional F2 algebras."""
from itertools import product
import sys
n=int(sys.argv[1]) if len(sys.argv)>1 else 1
assert n>=1
T=2**n-1
S=171*T*(T-1)//6+49*T
D=n+T+2*S+T*(6*2**n-5)+n*6*T+n*(n+1)//2
law=[]; pattern=[]
for pat in product(range(4),repeat=n):
    nz=[z for z in pat if z]
    if not nz or nz[0]!=1:continue
    independent=next((z for z in nz if z!=1),0)
    if independent==0:
        for p in product(range(2),repeat=6):
            law.append((0,1)+p);pattern.append(pat)
    elif independent==2:
        for p in product(range(2),repeat=8):
            law.append(p);pattern.append(pat)
N=len(law);mask=(1<<N)-1
P=[sum(v[j]<<i for i,v in enumerate(law)) for j in range(8)]
a,b,c,d,e,f,g,h=P
M=(1<<T)-1
def mul(x,y):
    xe,xf=x&mask,(x>>N)&mask
    ye,yf=y&mask,(y>>N)&mask
    es,ys=x>>(2*N),y>>(2*N)
    ee,ef,fe,ff=xe&ye,xe&yf,xf&ye,xf&yf
    E=(a&ee)^(c&ef)^(e&fe)^(g&ff)
    F=(b&ee)^(d&ef)^(f&fe)^(h&ff)
    return E|(F<<N)|((es&ys&M)<<(2*N))
piv={}; buckets=[[],[]]
def insert(v,k):
    while v:
        i=v.bit_length()-1
        if i not in piv:
            piv[i]=v
            buckets[k].append(v)
            return True
        v^=piv[i]
    return False
for j in range(n):
    v=sum((p[j]&1)<<i for i,p in enumerate(pattern))
    w=sum(((p[j]>>1)&1)<<i for i,p in enumerate(pattern))
    s=sum(((p>>j)&1)<<(p-1) for p in range(1,T+1))
    insert(v|(w<<N)|((s|(1<<(T+j)))<<(2*N)),1)
print('n',n,'pointed 2D reps',N,'predicted dimension',D,'degree1',len(piv),flush=True)
ranks=[len(piv)]
for k in range(2,200):
    buckets.append([]);tested=0
    for i in range(1,(k+1)//2+1):
        j=k-i
        if j<i:continue
        for x in buckets[i]:
            for y in buckets[j]:
                insert(mul(x,y),k);tested+=1
                if i!=j:insert(mul(y,x),k);tested+=1
    ranks.append(len(piv))
    print(k,len(buckets[k]),len(piv),tested,flush=True)
    if len(piv)>=D or (not buckets[k] and all(not b for b in buckets[(k+1)//2:k+1])):break
assert len(piv)==D,(len(piv),D)
if n<=2:
    B=list(piv.values());checks=0
    for x in B:
        for y in B:
            v=mul(x,y)
            while v:
                i=v.bit_length()-1
                assert i in piv
                v^=piv[i]
            checks+=1
    print('closure',checks,flush=True)
expected={1:[1,2,4,9,19,35,55,76,93,104,110,113,114],
          2:[2,6,22,80,224,414,542,621,674,707,725,734,737]}
if n in expected:assert ranks==expected[n],ranks
print('final',len(piv),'last_degree',max(i for i,b in enumerate(buckets) if b),flush=True)
