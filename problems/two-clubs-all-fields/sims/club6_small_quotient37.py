#!/usr/bin/env python3
"""Independent direct rank-two quotient cover for q=2,3.
No reduction to exceptional projectivities; enumerate all rank<=2 matrices
as C R for each 2-space R in reduced row echelon form. Work over prime fields.
"""
from itertools import product, combinations
import numpy as np
import sys


def digits(a, q, n):
    return [(a//q**i)%q for i in range(n)]


def rref(m,q):
    m=np.array(m,dtype=np.int64).copy()%q
    piv=[]; k=0
    for j in range(m.shape[1]):
        if k==len(m): break
        nz=np.flatnonzero(m[k:,j])
        if not len(nz): continue
        i=k+int(nz[0]); m[[k,i]]=m[[i,k]]
        m[k]=m[k]*pow(int(m[k,j]),-1,q)%q
        for i in range(len(m)):
            if i!=k: m[i]=(m[i]-m[i,j]*m[k])%q
        piv.append(j); k+=1
    return m,piv


def nullspace(m,q):
    rr,piv=rref(m,q); n=rr.shape[1]
    non=[j for j in range(n) if j not in piv]
    a=np.zeros((len(non),n),dtype=np.int64)
    for i,j in enumerate(non):
        a[i,j]=1
        for k,t in enumerate(piv): a[i,t]=-rr[k,j]%q
    assert np.all(np.asarray(m)@a.T%q==0)
    return a


def irreducible(q):
    # A reducible sextic has a monic nonconstant divisor of degree <=3.
    polys=[list(c)+[1] for d in (1,2,3) for c in product(range(q),repeat=d)]
    for c in product(range(q),repeat=6):
        if c[0]==0: continue
        f=list(c)+[1]
        for g in polys:
            a=f[:]; d=len(g)-1
            for i in range(6,d-1,-1):
                b=a[i]
                for j in range(d+1): a[i-d+j]=(a[i-d+j]-b*g[j])%q
            if not any(a[:d]): break
        else: return f
    raise AssertionError('no irreducible sextic')


class Field:
    def __init__(self,q):
        self.q=q; self.Q=q**6; self.f=irreducible(q)
        self.dig=np.array([digits(a,q,6) for a in range(self.Q)],dtype=np.int64)
        self.powq=q**np.arange(6,dtype=np.int64)
        self.add=((self.dig[:,None,:]+self.dig[None,:,:])%q)@self.powq
        a=self.dig[:,None,:]; b=self.dig[None,:,:]
        c=np.zeros((self.Q,self.Q,11),dtype=np.int64)
        for i in range(6):
            for j in range(6): c[:,:,i+j]+=a[:,:,i]*b[:,:,j]
        for i in range(10,5,-1):
            for j in range(6): c[:,:,i-6+j]-=c[:,:,i]*self.f[j]
        self.mul=(c[:,:,:6]%q)@self.powq
        self.inv=np.array([0]+[int(np.flatnonzero(self.mul[a]==1)[0]) for a in range(1,self.Q)])
        tr=np.arange(self.Q); x=tr.copy()
        for j in range(5):
            z=x.copy()
            for _ in range(q-1): z=self.mul[z,x]
            x=z; tr=self.add[tr,x]
        assert np.all(tr<q)
        self.tr=tr


def two_spaces(q):
    for p0,p1 in combinations(range(4),2):
        positions=[(i,j) for i,p in enumerate((p0,p1)) for j in range(p+1,4) if j not in (p0,p1)]
        for ds in product(range(q),repeat=len(positions)):
            R=np.zeros((2,4),dtype=np.int64);R[0,p0]=R[1,p1]=1
            for (i,j),v in zip(positions,ds): R[i,j]=v
            yield R


def run(q):
    F=Field(q); seen=set(range(q)); heads=[]
    gl=[(a,b,c,d) for a,b,c,d in product(range(q),repeat=4) if (a*d-b*c)%q]
    for x in range(q,F.Q):
        if x in seen: continue
        heads.append(x)
        for a,b,c,d in gl:
            num=F.add[a,F.mul[b,x]];den=F.add[c,F.mul[d,x]]
            assert den
            seen.add(int(F.mul[num,F.inv[den]]))
    assert len(seen)==F.Q
    Rs=list(two_spaces(q)); assert len(Rs)==(q*q+1)*(q*q+q+1)
    C=np.array(list(product(range(q),repeat=8)),dtype=np.int64)
    powers=q**np.arange(10,dtype=np.int64)
    counts=[]
    for x in heads:
        V=nullspace(np.stack([F.tr[F.powq],F.tr[F.mul[x,F.powq]]]),q)
        assert V.shape==(4,6)
        vals=V@F.powq
        vs=F.mul[vals[:,None],vals[None,:]].ravel()
        B=F.tr[F.mul[F.powq[:,None],vs[None,:]]]
        N=nullspace(B,q); assert N.shape==(10,16)
        cov=np.zeros(q**10,dtype=np.bool_)
        for j,R in enumerate(Rs):
            # Eight generators for all matrices with row space inside R.
            basis=np.zeros((8,4,4),dtype=np.int64)
            for i in range(4): basis[2*i:2*i+2,i,:]=R
            proj=basis.reshape(8,16)@N.T%q
            v=((C@proj)%q)@powers
            cov[v]=True
            if cov.all(): break
        assert cov.all(), (q,x,int(cov.sum()))
        counts.append(j+1)
    print(f'q={q}, modulus={F.f}, heads={len(heads)}, rowspaces={len(Rs)}, visited={sum(counts)}, quotient_size={q**10}, uncovered=0',flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:] or (2,3)): run(q)
