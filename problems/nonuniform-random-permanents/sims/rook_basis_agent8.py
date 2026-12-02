#!/usr/bin/env python3
"""Exact replay of compact reverse rook realization. Python 3, no dependencies."""
from itertools import product
from random import Random

class Field:
    def __init__(self,p,mod):
        self.p=p; self.mod=tuple(mod); self.f=len(mod); self.q=p**self.f
        self.digits=[tuple((a//p**i)%p for i in range(self.f)) for a in range(self.q)]
        self.add_table=[[self.encode((x+y)%p for x,y in zip(self.digits[a],self.digits[b])) for b in range(self.q)] for a in range(self.q)]
        self.mul_table=[[self.rawmul(a,b) for b in range(self.q)] for a in range(self.q)]
        assert all(any(self.mul_table[a][b]==1 for b in range(1,self.q)) for a in range(1,self.q))
    def encode(self,v): return sum(x*self.p**i for i,x in enumerate(v))
    def add(self,a,b): return self.add_table[a][b]
    def neg(self,a): return self.encode((-x)%self.p for x in self.digits[a])
    def mul(self,a,b): return self.mul_table[a][b]
    def rawmul(self,a,b):
        p,f=self.p,self.f; c=[0]*(2*f-1)
        for i,x in enumerate(self.digits[a]):
            for j,y in enumerate(self.digits[b]): c[i+j]=(c[i+j]+x*y)%p
        for i in range(2*f-2,f-1,-1):
            for j,x in enumerate(self.mod): c[i-f+j]=(c[i-f+j]-c[i]*x)%p
        return self.encode(c[:f])
    def inv(self,a): return self.mul_table[a].index(1)
    def pmul(self,A,B):
        C=[0]*self.p
        for i,a in enumerate(A):
            for j,b in enumerate(B[:self.p-i]): C[i+j]=self.add(C[i+j],self.mul(a,b))
        return tuple(C)
    def one(self): return (1,)+(0,)*(self.p-1)
    def ppow(self,A,e):
        B=self.one()
        for _ in range(e): B=self.pmul(B,A)
        return B
    def plog(self,A):
        assert A[0]==1
        X=(0,)+tuple(A[1:]); P=self.one(); L=[0]*self.p
        for h in range(1,self.p):
            P=self.pmul(P,X); c=pow(h,-1,self.p)
            if h%2==0: c=(-c)%self.p
            L=[self.add(a,self.mul(c,b)) for a,b in zip(L,P)]
        return tuple(L)

def rook(F,B):
    n=len(B); dp={0:1}
    for row in B:
        nxt=dict(dp)
        for mask,a in dp.items():
            for j,b in enumerate(row):
                if b and not mask>>j&1:
                    m=mask|1<<j; nxt[m]=F.add(nxt.get(m,0),F.mul(a,b))
        dp=nxt
    R=[0]*F.p
    for mask,a in dp.items():
        j=n-mask.bit_count()
        if j<F.p: R[j]=F.add(R[j],a)
    return tuple(R)

def star(path,j,mask,s):
    l=len(path); n=l+j; B=[[int(a==b) for b in range(n)] for a in range(n)]
    marks=sorted(set([0,l-1])); idx={a:i for i,a in enumerate(marks)}
    for i,w in enumerate(path):
        if i not in idx or mask>>idx[i]&1: B[i][i+1]=w
    for i in range(s): B[0][l+1+i]=1
    return B

def constant(F,c):
    # Basis 1,alpha,... represented by a directed path in this test alphabet.
    f,p=F.f,F.p; h=(p-1).bit_length(); n=f+h+1; t=n-1
    B=[[int(i==j and i!=0) for j in range(n)] for i in range(n)]
    for i in range(f-1): B[i][i+1]=p
    for j in range(h):
        B[f+j][t]=1
        for k in range(j): B[f+j][f+k]=1
    for i,a in enumerate(F.digits[c]):
        for j in range(h):
            if a>>j&1: B[i][f+j]=1
    B[t][0]=1
    return B

def vec(F,R,n): return tuple(x for a in F.plog(R)[1:] for x in F.digits[a])+(n%F.p,)

class Basis:
    def __init__(self,p,d): self.p=p; self.d=d; self.rows={}; self.items=[]
    def add(self,v,item):
        p=self.p; u=list(v); coeff=[0]*self.d; coeff[len(self.items)]=1
        for i,(r,c) in sorted(self.rows.items()):
            a=u[i]
            if a: u=[(x-a*y)%p for x,y in zip(u,r)]; coeff=[(x-a*y)%p for x,y in zip(coeff,c)]
        if not any(u): return
        k=next(i for i,x in enumerate(u) if x); a=pow(u[k],-1,p)
        self.rows[k]=([a*x%p for x in u],[a*x%p for x in coeff]); self.items.append(item)
    def solve(self,v):
        p=self.p; u=list(v); coeff=[0]*self.d
        for i,(r,c) in sorted(self.rows.items()):
            a=u[i]
            if a: u=[(x-a*y)%p for x,y in zip(u,r)]; coeff=[(x+a*y)%p for x,y in zip(coeff,c)]
        assert not any(u)
        return coeff

def check(p,mod):
    F=Field(p,mod); f=F.f; rng=Random(20261202)
    A=[(1,rook(F,[[1]]))]; stars=0
    for i in range(f):
        path=[p]*i if i else [1]
        for j in range(1,p):
            for mask in range(1<<min(2,len(path))):
                for s in range(j):
                    B=star(path,j,mask,s); R=rook(F,B); assert R[0]==1
                    A.append((len(B),R)); stars+=1
    D=f*(p-1)+1; basis=Basis(p,D)
    for n,R in sorted(A):
        if len(basis.items)==D: break
        basis.add(vec(F,R,n),(n,R))
    assert len(basis.items)==D
    weight_bound=1+(p-1)*(1+f*(f-1)//2)+f*p*(p-1)//2
    assert sum(n for n,R in basis.items)<=weight_bound
    constants=[rook(F,constant(F,c)) for c in range(F.q)]
    assert all(R[0]==c for c,R in enumerate(constants))
    N=f+(p-1).bit_length()+1+(p-1)*(1+weight_bound)
    targets=list(product(range(F.q),repeat=p)) if F.q**p<=1000 else [tuple(rng.randrange(F.q) for _ in range(p)) for _ in range(1000)]
    count=0; max_size=0
    for P in targets:
        if not any(P): continue  # p zero blocks handle zero
        j=next(i for i,a in enumerate(P) if a); c=P[j]; Q=tuple(P[j:])+(0,)*j
        C=constants[c]; C1=tuple(F.mul(F.inv(c),a) for a in C); U=tuple(F.mul(F.inv(c),a) for a in Q)
        correction=F.pmul(U,F.ppow(C1,p-1)); z=(0,1)+(0,)*(p-2)
        for r in range(p):
            base=f+(p-1).bit_length()+1+j
            exponents=basis.solve(vec(F,correction,r-base))
            R=F.pmul(C,F.ppow(z,j)); n=base
            for e,(m,T) in zip(exponents,basis.items):
                R=F.pmul(R,F.ppow(T,e)); n+=e*m
            assert R==P and n%p==r and n<=N
            count+=1; max_size=max(max_size,n)
    print(f'p={p}, f={f}, stars={stars}, basis={D}, basis_weight={sum(n for n,R in basis.items)}, constant_checks={F.q}, target_residues={count}, max_size={max_size}, bound={N} PASS')

if __name__=='__main__':
    for p,mod in [(2,[0]),(2,[1,1]),(2,[1,1,0]),(3,[0]),(3,[1,0]),(3,[1,2,0]),(5,[0]),(5,[2,0]),(7,[0]),(7,[1,0])]: check(p,mod)
