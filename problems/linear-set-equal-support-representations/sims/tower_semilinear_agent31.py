#!/usr/bin/env python3
"""Exact independent GammaL check; requires numpy and sympy. All arithmetic mod p."""
from itertools import combinations, product
from math import gcd, prod
from random import Random
import numpy as np
from sympy.polys.galoistools import gf_irreducible_p
from sympy.polys.domains import ZZ

def mpow(a, e, p):
    r = np.eye(len(a), dtype=np.int64)
    while e:
        if e & 1:
            r = (r @ a) % p
        e >>= 1
        if e:
            a = (a @ a) % p
    return r

class Field:
    def __init__(self, p, f, n):
        self.p, self.n, self.N = p, n, f*n
        N = self.N
        rng = Random(20261205+100*p+N)
        while True:
            poly = [rng.randrange(1,p)]+[rng.randrange(p) for _ in range(N-1)]+[1]
            if gf_irreducible_p(poly[::-1],p,ZZ):
                break
        self.poly = poly
        X = np.zeros((N,N),dtype=np.int64)
        for k in range(N-1): X[k+1,k]=1
        X[:,-1]=(-np.array(poly[:-1],dtype=np.int64))%p
        self.M=[np.eye(N,dtype=np.int64)]
        for _ in range(1,N): self.M.append((self.M[-1]@X)%p)
        Xq=mpow(X,p**f,p)
        vec=np.zeros(N,dtype=np.int64); vec[0]=1
        F=[]
        for _ in range(N): F.append(vec); vec=(Xq@vec)%p
        F=np.column_stack(F)
        self.F=[np.eye(N,dtype=np.int64)]
        for _ in range(n): self.F.append((self.F[-1]@F)%p)
        assert np.array_equal(self.F[-1],self.F[0])

    def tower(self,ratios,steps):
        h=np.zeros((self.N,self.N),dtype=np.int64); d=1
        for b,s in zip(ratios,steps):
            for j in range(s*d,self.n,b*d): h+=self.F[j]
            d*=b
        return h%self.p

    def det_nonzero(self,v):
        a,b,c,d=v.reshape(4,self.N)
        z=np.zeros(self.N,dtype=np.int64)
        for k,M in enumerate(self.M):
            if a[k]: z+=int(a[k])*(M@d)
            if b[k]: z-=int(b[k])*(M@c)
        return bool(np.any(z%self.p))

    def equivalent(self,h,g):
        p=self.p
        gm=[(g@M)%p for M in self.M]
        mh=[(M@h)%p for M in self.M]
        A=np.column_stack([M.reshape(-1) for M in gm]+[((M@h)%p).reshape(-1) for M in gm]+[(-M%p).reshape(-1) for M in self.M]+[(-M%p).reshape(-1) for M in mh])
        ns=nullspace(A,p)
        assert all(not np.any((A@v)%p) for v in ns)
        if any(self.det_nonzero(v) for v in ns): return True
        return any(self.det_nonzero((v+w)%p) for v,w in combinations(ns,2))

def nullspace(A,p):
    nr,nc=A.shape
    if p==2:
        pivots={}; ans=[]
        for j in range(nc):
            v=int.from_bytes(np.packbits(A[:,j].astype(np.uint8),bitorder='little').tobytes(),'little'); w=1<<j
            while v:
                i=v.bit_length()-1
                if i not in pivots: pivots[i]=(v,w); break
                a,b=pivots[i]; v^=a; w^=b
            if not v: ans.append(np.array([(w>>k)&1 for k in range(nc)],dtype=np.int64))
        assert len(pivots)+len(ans)==nc
        return ans
    A=A.copy()%p; piv=[]; r=0
    for j in range(nc):
        nz=np.flatnonzero(A[r:,j])
        if not len(nz): continue
        i=r+int(nz[0])
        if i!=r: A[[r,i]]=A[[i,r]]
        A[r]=A[r]*pow(int(A[r,j]),-1,p)%p
        fac=A[:,j].copy(); fac[r]=0
        A=(A-fac[:,None]*A[r,None,:])%p
        piv.append(j); r+=1
        if r==nr: break
    ans=[]
    for j in sorted(set(range(nc))-set(piv)):
        v=np.zeros(nc,dtype=np.int64); v[j]=1
        for r,i in enumerate(piv): v[i]=-A[r,j]%p
        ans.append(v)
    return ans

def allowable_suffix(p,ratios):
    t=len(ratios)
    if t==1: return 0
    if p!=2:
        if t!=2: return None
        a,b=ratios
        if b%p==0 and a%2==0: return 1
        if b==3 and p!=3 and pow(3,a,p)==1: return 0
        return None
    es=[i for i in range(1,t) if ratios[i]%2==0]
    j=es[-1] if es else 0
    if all(ratios[i]==3 if (i-j)%2 else ratios[i]%2==1 for i in range(j+1,t)): return j
    return None

def check(p,f,ratios):
    F=Field(p,f,prod(ratios))
    steps=list(product([s for s in range(1,ratios[0]) if gcd(s,ratios[0])==1],*[[1,b-1] for b in ratios[1:]]))
    hs={s:F.tower(ratios,s) for s in steps}
    j=allowable_suffix(p,ratios); matched=0
    for s,v in combinations(steps,2):
        expected=j is not None and all(v[i]==(s[i] if i<j else (-s[i])%b) for i,b in enumerate(ratios))
        got=F.equivalent(hs[s],hs[v])
        assert got==expected,(p,f,ratios,s,v,got,expected,F.poly)
        matched+=int(got)
    pairs=len(steps)*(len(steps)-1)//2
    print(f'q={p**f} ratios={ratios}: {len(steps)} scalar classes, {pairs} pairs, {matched} equivalent, {len(steps)-matched} semilinear classes, PASS',flush=True)
    return pairs

if __name__=='__main__':
    cases=[(2,1,(5,)),(3,1,(8,)),(2,2,(5,)),(2,1,(3,3)),(2,1,(5,3)),(2,1,(5,4)),(2,1,(5,5)),(2,1,(5,6)),(3,1,(3,3)),(3,1,(4,3)),(3,1,(5,3)),(3,1,(4,4)),(5,1,(4,3)),(5,1,(3,3)),(5,1,(4,5)),(7,1,(6,3)),(2,2,(3,3)),(3,2,(4,3)),(2,1,(3,3,3)),(2,1,(3,3,4)),(2,1,(3,4,3)),(2,1,(3,4,5)),(2,1,(3,3,5)),(2,1,(3,5,3)),(2,1,(5,3,3)),(3,1,(3,3,3)),(5,1,(3,3,3))]
    total=sum(check(*case) for case in cases)
    print(f'TOTAL: {len(cases)} configurations, {total} unordered pairs, PASS')
