#!/usr/bin/env python3
"""Exact formal-tag localization and exceptional-signature diagnostics.
Uses numpy; all arithmetic is exact modulo the indicated prime.
"""
import itertools as it
from collections import defaultdict, Counter
import numpy as np
from exterior_short_degree_agent17 import Span

class Model:
    def __init__(self,U,p,s):
        self.U=np.asarray(U,dtype=np.int64)%p; self.p=p; self.s=s
        self.n,self.m=self.U.shape; n,m=self.n,self.m; self.N=n*m
        self.C=np.zeros((n,m,m),dtype=np.int64)
        self.F=np.zeros((n,self.N,self.N),dtype=np.int64)
        for j in range(n):
            for S in range(m):
                sign=(-1)**((S&((1<<j)-1)).bit_count())
                if S>>j&1: self.C[j,S^(1<<j),S]=sign
                else:
                    for i in range(n): self.F[j,i*m+(S|(1<<j)),i*m+S]=sign
        self.E=np.zeros((m,self.N),dtype=np.int64)
        for i in range(n):
            self.E[:,i*m]=self.U[i]
            for S in range(1,m):
                j=(S&-S).bit_length()-1
                self.E[:,i*m+S]=self.C[j]@self.E[:,i*m+(S^(1<<j))]%p
        self.a=self.E[0]; self.eye=np.eye(self.N+n,dtype=np.int64)
        self.X=[self.eye[i*m]+self.eye[self.N+i] for i in range(n)]
        for j in range(n): assert np.array_equal(self.E@self.F[j]%p,self.C[j]@self.E%p)
        # Construct nullspace via pivot columns of the evaluation map.
        cols={}; self.tags=[]
        for k in range(self.N):
            a=self.E[:,k].copy(); b=self.eye[k,:self.N].copy()
            for j,(v,w) in sorted(cols.items()):
                c=a[j]; a=(a-c*v)%p; b=(b-c*w)%p
            nz=np.flatnonzero(a)
            if len(nz):
                j=int(nz[0]); c=pow(int(a[j]),-1,p); cols[j]=(a*c%p,b*c%p)
            else: self.tags.append(np.concatenate([b,np.zeros(n,dtype=np.int64)]))
        for t in self.tags: assert not np.any(self.actual(t))
    def e(self,x): return int(self.a@x[:self.N]%self.p)
    def actual(self,x): return np.concatenate([self.E@x[:self.N]%self.p,x[self.N:]%self.p])
    def mul(self,x,y):
        N=self.N; s=self.s; p=self.p; u,z=x[:N],x[N:]; w,t=y[:N],y[N:]
        a=(np.einsum('i,ijk,k->j',t,self.F,u)+s*np.einsum('i,ijk,k->j',z,self.F,w))%p
        b=(self.e(y)*z+s*self.e(x)*t)%p
        return np.concatenate([a,b])
    def noise(self,rng):
        if not self.tags: return np.zeros(self.N+self.n,dtype=np.int64)
        return rng.integers(0,self.p,size=len(self.tags))@np.array(self.tags)%self.p
    def K(self):
        U=self.U; p=self.p; s=self.s; C=self.C; n=self.n
        R=[(C[j]@U[i]+s*C[i]@U[j]-U[j,0]*U[i]-s*U[i,0]*U[j])%p for i in range(n) for j in range(n)]
        a=Span(p); work=[]
        def push(k):
            if a.add(k): work.append(k)
        for r in R: push(r)
        for k in work:
            for i in range(n): push((s*C[i]@k-U[i]*k[0])%p)
        return a.basis(),R
    def signature(self):
        K,R=self.K(); U=self.U; p=self.p; s=self.s
        a=tuple(int(x) for x in U[:,0])
        if not K: return ('graph',a)
        if len(K)!=1: return None
        h=K[0]*pow(int(K[0][0]),-1,p)%p
        lam=tuple(int((s*(self.C[i]@h)[0]-U[i,0])%p) for i in range(self.n))
        mu=tuple(int(r[0]) for r in R)
        return ('line',a,lam,mu)

def localize(M,f,p):
    s=M.s; h=M.mul(f,p); r=s*M.mul(h,p)%M.p; t=M.mul(f,r)
    l=s*M.mul(t,r)%M.p; k=M.mul(f,l)
    return h,r,t,l,k

def target(M,rng):
    n,m,N=M.n,M.m,M.N; p=M.p; s=M.s
    # Highest-degree actual input coefficient gives a scalar state and a
    # state with nonzero linear part. Remove the scalar to choose f.
    i,S=max(((i,S) for i in range(n) for S in range(1,m) if M.U[i,S]),key=lambda a:a[1].bit_count())
    j=(S&-S).bit_length()-1
    one=M.eye[i*m+S]*pow(int(M.a[i*m+S]),-1,p)%p
    f=M.eye[i*m+(S^(1<<j))].copy(); f=(f-M.e(f)*one)%p
    coef=int(M.actual(f)[1<<j]); assert coef
    f=f*pow(coef,-1,p)%p
    assert M.e(f)==0
    z=M.eye[N+j]; pp=(z+M.noise(rng))%p
    h,r,t,l,k=localize(M,f,pp)
    assert M.e(h)==M.e(t)==M.e(k)==1
    assert M.e(r)==M.e(l)==0
    # A scalar-one localized element (possibly with tag/dual noise)
    # gives a pure V_j by multiplying with a state annihilated by C_j.
    assert M.e(one)==1 and not np.any(M.F[j]@one[:N]%p)
    v=M.mul(s*M.mul(k,z)%p,one); assert np.array_equal(v,z)
    # Localized C_j U states obtained by subtracting scalar-dual terms.
    for a in range(N):
        u=M.eye[a]; got=(M.mul(u,v)-s*M.e(u)*v)%p
        want=np.concatenate([M.F[j]@u[:N]%p,np.zeros(n,dtype=np.int64)])
        assert np.array_equal(got,want)
    # one lies in C_j U; anticommutation makes all C_l one lie there too.
    for ell in range(n):
        zell=M.eye[N+ell]; c=np.concatenate([M.F[ell]@one[:N]%p,np.zeros(n,dtype=np.int64)])
        got=s*(M.mul(one,zell)-c)%p; assert np.array_equal(got,zell)
        for a in range(N):
            u=M.eye[a]; got=(M.mul(u,zell)-s*M.e(u)*zell)%p
            assert np.array_equal(got,np.concatenate([M.F[ell]@u[:N]%p,np.zeros(n,dtype=np.int64)]))
    return N*(n+1)+n

def words(rng,n,k=80):
    out=list(range(n))
    for _ in range(k): out.append((int(rng.integers(0,n+_)),int(rng.integers(0,n+_))))
    return out

def evaluate(M,ws):
    out=[]
    for w in ws: out.append(M.X[w] if isinstance(w,int) else M.mul(out[w[0]],out[w[1]]))
    return np.array(out)

def run():
    rng=np.random.default_rng(1704067); count=Counter(); checks=0
    for p in (2,3,5,7):
        for n in range(1,5):
            m=1<<n
            for s in (1,-1):
                for _ in range(12):
                    U=rng.integers(0,p,size=(n,m)); M=Model(U,p,s)
                    if len(M.K()[0])>=2: checks+=target(M,rng); count['split-target']+=1
                    # Off-target graph with zero product, including non-pure S.
                    U=np.zeros((n,m),dtype=np.int64)
                    if s==1 or p==2:
                        if n>=2:
                            U[0,2]=1; U[1,1]=-1
                    else:
                        for i in range(n): U[i,1<<i]=1
                    M=Model(U,p,s); assert not M.K()[0]
                    pp=(rng.integers(0,p,size=n)@np.array(M.X)+M.noise(rng))%p
                    f=(rng.integers(0,p,size=n)@np.array(M.X)+M.noise(rng))%p
                    h,r,t,l,k=localize(M,f,pp)
                    assert not np.any(M.actual(r)) and not np.any(M.actual(t))
                    assert not np.any(l) and not np.any(k); count['off-graph']+=1
                    # Off-target inactive dual plus tag noise, actual multiplier
                    # arbitrary in the ambient (hence sufficient for this case).
                    if n>=2:
                        U=rng.integers(0,p,size=(n,m)); U[:,m//2:]=0
                        M=Model(U,p,s); pp=(M.eye[M.N+n-1]+M.noise(rng))%p
                        f=rng.integers(0,p,size=M.N+n); h,r,t,l,k=localize(M,f,pp)
                        assert not np.any(M.actual(r)) and not np.any(M.actual(t))
                        assert not np.any(l) and not np.any(k); count['off-inactive']+=1
    # Exceptional signatures: exhaustive F2 rank-two tuples, sampled larger
    # primes and duplicate zero-product graph families with varied exterior data.
    for p in (2,3,5,7):
        n=2; m=4
        for s in (1,-1):
            ws=words(rng,n); groups={}
            samples=[np.array(a).reshape(n,m) for a in it.product(range(p),repeat=n*m)] if p==2 else [rng.integers(0,p,size=(n,m)) for _ in range(250)]
            for a in range(p):
                U=np.zeros((n,m),dtype=np.int64)
                if s==1 or p==2: U[0,2]=a; U[1,1]=-a
                else: U[0,1]=a; U[1,2]=a
                samples.append(U)
            for U in samples:
                M=Model(U,p,s); sig=M.signature()
                if sig is None: continue
                v=evaluate(M,ws); count['exceptional-signatures-tested']+=1
                if sig in groups:
                    assert np.array_equal(v,groups[sig]); count['same-signature-word-checks']+=len(ws)
                else: groups[sig]=v
    print('PASS',dict(count),checks,'exact formal-channel identities')

if __name__=='__main__': run()
