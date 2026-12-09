"""Exact cyclotomic replay for the primitive four-block census.
Usage: python3 four-block-exact-certificate-agent29.py weights200.txt
The C++ companion prints all vectors surviving necessary power-sum bounds.
"""
from collections import Counter
from functools import lru_cache
from math import gcd,isqrt
import sys

def div(p,f):
    p=list(p); d=len(p)-len(f)
    if d<0:return None
    q=[0]*(d+1)
    for i in range(d+1):
        c=p[i]
        if c:
            q[i]=c
            for j in range(len(f)):p[i+j]-=c*f[j]
    return tuple(q) if not any(p[d+1:]) else None

def divisors(k):
    a=[]
    for d in range(1,isqrt(k)+1):
        if k%d==0:
            a.append(d)
            if d*d!=k:a.append(k//d)
    return sorted(a)

@lru_cache(None)
def cyclo(k):
    p=(1,)+(0,)*(k-1)+(-1,)
    for d in divisors(k)[:-1]:
        p=div(p,cyclo(d)); assert p is not None
    return p

def poly(w):
    b,*p=w;m=sum(p);n=2*b+m
    a=[0]*(n+1);a[0]=a[n]=1
    for mask in range(1,15):a[b+sum(p[i] for i in range(4) if mask>>i&1)]+=(-1)**mask.bit_count()
    return tuple(a[::-1])

def family(w):
    b,*p=w
    u=b
    for v in set(p):
        if sorted([u,v,u+v,u+2*v])==p:return 1
    if b%2==0:
        v=b//2
        for u in set(p):
            if sorted([u,v,u+v,u+2*v])==p:return 2
    u=b
    for v in set(p):
        if sorted([2*u,v,u+v,2*u+v])==p:return 3
        if sorted([u,v,u+v,3*u+2*v])==p:return 4
    return 0

def mul(A,B):
    C=Counter()
    for (i,j),a in A.items():
        for (k,l),b in B.items():C[i+k,j+l]+=a*b
    return {e:c for e,c in C.items() if c}
def add(A,B):
    C=Counter(A);C.update(B)
    return {e:c for e,c in C.items() if c}
def mono(e):return {e:1}
def binom(e,sign):return {e:1,(0,0):sign}
def phi6(e):return {(2*e[0],2*e[1]):1,e:-1,(0,0):1}
def product_poly(*factors):
    C={(0,0):1}
    for A in factors:C=mul(C,A)
    return C

for b,p,fac in [
    ((1,0),[(1,0),(0,1),(1,1),(1,2)], [binom((2,0),-1),binom((1,1),-1),binom((2,3),1)]),
    ((0,2),[(1,0),(0,1),(1,1),(1,2)], [binom((0,3),-1),binom((1,2),-1),binom((2,3),1)]),
    ((1,0),[(2,0),(0,1),(1,1),(2,1)], [binom((3,0),-1),binom((2,1),-1),phi6((1,1))]),
    ((1,0),[(1,0),(0,1),(1,1),(3,2)], [binom((2,0),-1),binom((3,2),-1),phi6((1,1))]),
]:
    t=tuple(sum(e[i] for e in p)+b[i] for i in (0,1))
    assert add(mul(binom(b,-1),binom(t,-1)),product_poly(mono(b),*(binom(e,-1) for e in p)))==product_poly(*fac)
print('Four formal two-variable identities passed.')

W=[tuple(map(int,l.split())) for l in open(sys.argv[1])]
assert len(W)==len(set(W))
assert all(gcd(*w)==1 and list(w[1:])==sorted(w[1:]) and min(w)>0 for w in W)
N=max(2*w[0]+sum(w[1:]) for w in W); M=2*N*N
phis=list(range(M+1))
for j in range(2,M+1):
    if phis[j]==j:
        for k in range(j,M+1,j):phis[k]-=phis[k]//j
allowed=[i for i in range(1,M+1) if phis[i]<=N]
allowed.sort(key=lambda i:(phis[i],i))
print('Max degree',N,'candidate cyclotomic indices',len(allowed))

def factor_cyclo(a):
    f={}
    for i in allowed:
        if phis[i]>len(a)-1:break
        while (q:=div(a,cyclo(i))) is not None:
            f[i]=f.get(i,0)+1;a=q
    return f if a==(1,) else None

C=Counter(); residual=[]
for w in W:
    fac=factor_cyclo(poly(w))
    if fac is None:
        C['not cyclotomic']+=1; continue
    k=family(w); C[k]+=1
    if k==0:residual.append(w)
print('Counts (0=sporadic relative to four families):',sorted(C.items(),key=lambda z:str(z[0])))
print('Residual primitive rays:',*residual,sep='\n')
