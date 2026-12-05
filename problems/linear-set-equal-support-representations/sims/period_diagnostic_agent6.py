#!/usr/bin/env python3
"""Literal finite-field period tests for Agent 6's determinant theorem.
Uses no Dickson matrices or determinant identity. Standard library only.
"""
from random import Random
from itertools import product

class Field:
    def __init__(self,p,e,n):
        self.p=p;self.e=e;self.n=n;self.q=p**e;self.N=e*n;self.size=p**self.N
        self.digits=[tuple((x//p**i)%p for i in range(self.N)) for x in range(self.size)]
        self.add_table=[[sum((a+b)%p*p**i for i,(a,b) in enumerate(zip(x,y))) for y in self.digits] for x in self.digits]
        # Deterministically find monic irreducible polynomial by checking
        # all monic trial factors through degree floor(N/2).
        def divisible(f,g):
            v=f[:];d=len(g)-1
            for i in range(len(f)-1,d-1,-1):
                c=v[i]%p
                if c:
                    for j in range(d+1):v[i-d+j]=(v[i-d+j]-c*g[j])%p
            return not any(v[:d])
        if self.N==1: self.mod=[0,1]
        else:
            ds=[list(c)+[1] for d in range(1,self.N//2+1) for c in product(range(p),repeat=d)]
            self.mod=next(list(c)+[1] for c in product(range(p),repeat=self.N) if c[0] and not any(divisible(list(c)+[1],g) for g in ds))
        def mul(x,y):
            a=[0]*(2*self.N-1)
            for i,u in enumerate(x):
                if u:
                    for j,v in enumerate(y):a[i+j]=(a[i+j]+u*v)%p
            for i in range(len(a)-1,self.N-1,-1):
                c=a[i]
                if c:
                    for j in range(self.N):a[i-self.N+j]=(a[i-self.N+j]-c*self.mod[j])%p
            return sum(a[i]*p**i for i in range(self.N))
        self.mul_table=[[mul(x,y) for y in self.digits] for x in self.digits]
        self.neg=[next(y for y in range(self.size) if self.add(x,y)==0) for x in range(self.size)]
        self.inv=[0]+[next(y for y in range(1,self.size) if self.mul(x,y)==1) for x in range(1,self.size)]
        self.base=[x for x in range(self.size) if self.power(x,self.q)==x]
        assert len(self.base)==self.q
        self.tr=[]
        for x in range(self.size):
            a=0;y=x
            for _ in range(n):a=self.add(a,y);y=self.power(y,self.q)
            assert a in self.base
            self.tr.append(a)
    def add(self,x,y):return self.add_table[x][y]
    def mul(self,x,y):return self.mul_table[x][y]
    def power(self,x,k):
        y=1
        while k:
            if k&1:y=self.mul(y,x)
            x=self.mul(x,x);k//=2
        return y
    def span(self,vs):
        a={0}
        for v in vs:a={self.add(x,self.mul(c,v)) for x in a for c in self.base}
        return a
    def basis(self,r,rng):
        vs=[];s={0}
        for _ in range(r):
            v=rng.choice([x for x in range(self.size) if x not in s]);vs.append(v);s=self.span(vs)
        return vs
    def rank(self,vs):
        k=len(self.span(vs));r=0
        while k>1: assert k%self.q==0;k//=self.q;r+=1
        return r
    def periods(self,S):
        if not S:return set(range(self.size))
        x=next(iter(S));cand=[self.add(y,self.neg[x]) for y in S]
        return {b for b in cand if all(self.add(z,b) in S for z in S)}

def check(p,e,n,rs,count,rng):
    F=Field(p,e,n);cases=extras=extra_elems=0;minrank=None
    for r in rs:
        for _ in range(count):
            Y=F.basis(r,rng);B=F.basis(r,rng)
            vals=[]
            for x in range(F.size):
                v=0
                for y,z in zip(Y,B):v=F.add(v,F.mul(y,F.tr[F.mul(z,x)]))
                vals.append(v)
            assert len(set(vals))==F.q**r
            S={F.mul(x,F.inv[vals[x]]) for x in range(1,F.size) if vals[x]}
            H=F.periods(S);G={b for b in range(F.size) if all(vals[F.mul(b,y)]==0 for y in Y)}
            assert G<=H
            assert F.q**(n-r)%len(H)==0
            # The quotient H/G meets a nonzero F_q-line in at most r
            # points. If r<q, no nonzero F_q-line is contained in H/G.
            for b in H-G:
                s=sum(F.mul(c,b) in H for c in F.base)
                rank=F.rank([vals[F.mul(b,y)] for y in Y])
                assert s<=rank and s>=p, (p,e,n,r,s,rank)
                if r>=3: assert s<r,(p,e,n,r,s,rank)
                minrank=rank if minrank is None else min(minrank,rank)
            if r==1 or p%2:assert H==G,(p,e,n,r,H,G)
            cases+=1;extras+=H!=G;extra_elems+=len(H-G)
    print(f'p={p} e={e} n={n} ranks={rs} mod={F.mod} maps={cases} extra_maps={extras} extra_elements={extra_elems} min_extra_restriction_rank={minrank}',flush=True)
    return cases,extras

if __name__=='__main__':
    rng=Random(601205)
    total=extra=0
    for p,e,n,rs,k in [(2,1,3,[1,2,3],400),(2,1,5,[1,2,3,4],300),(2,2,3,[1,2,3],500),(2,3,2,[1,2],300),(3,1,4,[1,2,3,4],1200),(3,1,5,[2,3,4,5],250),(3,2,2,[1,2],400),(5,1,3,[1,2,3],300),(5,1,4,[4],150)]:
        a,b=check(p,e,n,rs,k,rng);total+=a;extra+=b
    print('PASS',total,'maps;',extra,'with exceptional periods')
