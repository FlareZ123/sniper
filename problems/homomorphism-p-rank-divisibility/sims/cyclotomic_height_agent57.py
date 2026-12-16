"""Finite diagnostics for the cyclotomic height filters. Requires SymPy."""
from itertools import product
from math import comb
from random import Random
from sympy import Matrix
from sympy.matrices.normalforms import hermite_normal_form

class Ring:
    def __init__(self,p,L):
        self.p,self.L,self.d=p,L,p-1
        d=self.d
        T=Matrix.zeros(d)
        for i in range(d-1): T[i+1,i]=1
        for i in range(d): T[i,d-1]=-comb(p,i+1)
        self.T=T
        self.H=hermite_normal_form(T**L)
        self.diag=tuple(int(self.H[i,i]) for i in range(d))
        assert self.H.det()==p**L
        self.zero=(0,)*d
        self.S=Matrix.eye(d)+T
        assert self.S**p==Matrix.eye(d)
        assert sum((self.S**a for a in range(p)), Matrix.zeros(d))==Matrix.zeros(d)
        self.Sp=[tuple(tuple(map(int,row)) for row in (self.S**a).tolist()) for a in range(p)]
        self.Tp=[tuple(tuple(map(int,row)) for row in (self.T**a).tolist()) for a in range(L+1)]
        self.N=tuple(tuple(sum(A[i][j] for A in self.Sp) for j in range(d)) for i in range(d))
        self.Ha=tuple(tuple(map(int,row)) for row in self.H.tolist())
        self.one=self.reduce((1,)+(0,)*(d-1))
    def reduce(self,v):
        w=list(map(int,v))
        for i in range(self.d-1,-1,-1):
            c=w[i]//self.diag[i]
            for k in range(i+1): w[k]-=c*self.Ha[k][i]
        assert all(0<=a<b for a,b in zip(w,self.diag))
        return tuple(w)
    def add(self,v,w): return self.reduce([a+b for a,b in zip(v,w)])
    def scale(self,v,n):return self.reduce([n*a for a in v])
    def apply(self,A,v):return self.reduce([sum(a*b for a,b in zip(row,v)) for row in A])
    def tmul(self,v,n=1):return self.apply(self.Tp[n],v)
    def act(self,a,v):return self.apply(self.Sp[a%self.p],v)
    def norm(self,v):return self.apply(self.N,v)
    def primitive(self,v):return v[0]%self.p!=0
    def vectors(self,n=4000):
        if self.p**self.L<=10000:return product(*(range(d) for d in self.diag))
        rng=Random(self.p*1000+self.L)
        return (tuple(rng.randrange(d) for d in self.diag) for _ in range(n))
    def check(self):
        p,L,d=self.p,self.L,self.d
        e=(L+d-1)//d
        assert self.scale(self.one,p**e)==self.zero
        assert self.scale(self.one,p**(e-1))!=self.zero
        assert self.tmul(self.one,L)==self.zero
        assert self.tmul(self.one,L-1)!=self.zero
        for k in range(L+1):assert hermite_normal_form(self.T**k).det()==p**k
        count=0
        for v in self.vectors():
            assert self.act(p,v)==v
            assert self.norm(v)==self.zero
            assert self.scale(v,p**e)==self.zero
            if self.primitive(v):assert self.scale(v,p**(e-1))!=self.zero
            for a in range(1,p):
                w=self.zero
                for b in range(p):w=self.add(w,self.act(a*b,v))
                assert w==self.zero
            count+=1
        print('p,L,e=',p,L,e,'vectors',count,'PASS')
        return count
def check_embeddings(p,s):
    R=Ring(p,s*(p-1)+1)
    for j in range(1,s+1):
        A=Ring(p,j*(p-1)+1);k=R.L-A.L
        seen=set();count=0
        for v in A.vectors(n=500):
            w=R.tmul(v,k)
            if p**A.L<=10000:
                assert w not in seen;seen.add(w)
            assert R.act(1,w)==R.tmul(A.act(1,v),k)
            assert R.scale(w,p**(j+1))==R.zero
            if A.primitive(v): assert R.scale(w,p**j)!=R.zero
            count+=1
        print('embedding',p,j,'->',s,'vectors',count,'PASS')
if __name__=='__main__':
    total=0
    for p,s in [(2,1),(2,2),(2,5),(3,1),(3,2),(3,3),(5,1),(5,2),(7,1),(7,2)]:
        L=s*(p-1)+1;total+=Ring(p,L).check();total+=Ring(p,L-1).check()
    for p,s in [(2,5),(3,3),(5,2),(7,2)]:check_embeddings(p,s)
    print('total ring vectors',total)
