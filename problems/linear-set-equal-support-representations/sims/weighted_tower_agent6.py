#!/usr/bin/env python3
"""Independent exact matrix diagnostic for weighted trace towers (not a proof premise)."""
from itertools import product, combinations
from math import gcd, prod
import random
import numpy as np
import sympy as sp

class Field:
    def __init__(self,p,n):
        self.p,self.n,self.Q=p,n,p**n
        x=sp.Symbol('x')
        rng=random.Random(741+p*101+n)
        while True:
            a=[rng.randrange(1,p)]+[rng.randrange(p) for _ in range(n-1)]
            if sp.Poly(x**n+sum(c*x**i for i,c in enumerate(a)),x,modulus=p).is_irreducible:break
        self.mod=np.array(a,dtype=np.int64)
        self.e=[p**i for i in range(n)]
        self.basis=np.eye(n,dtype=np.int64)
        self.X=np.zeros((n,n),dtype=np.int64)
        for i in range(n-1):self.X[i+1,i]=1
        self.X[:,-1]=(-self.mod)%p
        self.M=[self.basis]
        for i in range(1,n):self.M.append(self.X@self.M[-1]%p)
        self.F=np.column_stack([self.vec(self.pow(e,p)) for e in self.e])
    def vec(self,a):
        v=[]
        for _ in range(self.n):v.append(a%self.p);a//=self.p
        return np.array(v,dtype=np.int64)
    def elem(self,v):return sum(int(c)%self.p*e for c,e in zip(v,self.e))
    def add(self,a,b):return self.elem(self.vec(a)+self.vec(b))
    def neg(self,a):return self.elem(-self.vec(a))
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):return self.elem(self.mm(a)@self.vec(b))
    def mm(self,a):return sum((int(c)*M for c,M in zip(self.vec(a),self.M)),start=np.zeros((self.n,self.n),dtype=np.int64))%self.p
    def pow(self,a,e):
        r=1
        while e:
            if e&1:r=self.mul(r,a)
            a=self.mul(a,a);e//=2
        return r
    def div(self,a,b):
        assert b!=0
        return self.mul(a,self.pow(b,self.Q-2))
    def subfield(self,d,k):
        rng=random.Random(k)
        return self.pow(rng.randrange(1,self.Q),(self.Q-1)//(self.p**d-1))
    def norm1(self,a,d,f=1):return a!=0 and self.pow(a,(self.p**d-1)//(self.p**f-1))==1
    def infield(self,a,d):return self.pow(a,self.p**d)==a

def steps(b):return list(product([i for i in range(1,b[0]) if gcd(i,b[0])==1],*[(1,z-1) for z in b[1:]]))
def prefix(b):return [1]+[prod(b[:i]) for i in range(1,len(b)+1)]
def H(F,b,s,a):
    d=prefix(b);n=F.n;R=np.zeros((n,n),dtype=np.int64);P=F.basis.copy();coeff={}
    for i in range(len(b)):
        for j in range(s[i]*d[i],n,d[i+1]):coeff[j]=a[i]
    for j in range(n):
        if j in coeff:R=(R+F.mm(coeff[j])@P)%F.p
        P=F.F@P%F.p
    return R

def nullbasis(A,p):
    A=A.copy()%p;m,n=A.shape;k=0;piv=[]
    for j in range(n):
        nz=np.flatnonzero(A[k:,j])
        if not len(nz):continue
        r=k+int(nz[0]);A[[k,r]]=A[[r,k]];A[k]=A[k]*pow(int(A[k,j]),-1,p)%p
        co=A[:,j].copy();co[k]=0;A=(A-co[:,None]*A[k])%p
        piv.append(j);k+=1
        if k==m:break
    out=[]
    for j in sorted(set(range(n))-set(piv)):
        v=np.zeros(n,dtype=np.int64);v[j]=1;v[piv]=-A[:k,j]%p;out.append(v)
    return out

def direct(F,H,G):
    n=F.n;p=F.p
    C=np.column_stack([V.reshape(-1) for block in (lambda M:G@M,lambda M:G@M@H,lambda M:-M,lambda M:-M@H) for M in F.M for V in [block(M)%p]])
    basis=nullbasis(C,p)
    def det(v):
        a,b,c,d=[F.elem(v[i*n:(i+1)*n]) for i in range(4)]
        return F.sub(F.mul(a,d),F.mul(b,c))
    return any(det(v) for v in basis) or any(det((u+v)%p) for u,v in combinations(basis,2))

def recurrence(F,b,s,v,a,c):
    """Normalized exact trace-residue decision; f=1 in this diagnostic."""
    t=len(b);d=prefix(b);mul,div,add,sub,neg=F.mul,F.div,F.add,F.sub,F.neg
    j=next((i for i in range(t) if s[i]!=v[i]),t)
    if j==t:
        if t==1:return True
        R=div(c[1],a[1]);return all(div(c[i],a[i])==R for i in range(1,t)) and F.norm1(div(mul(R,a[0]),c[0]),d[1])
    if (s[j]+v[j])%b[j]:return False
    if j==0:
        if t==1:return True
        if b[1]!=3 or v[1]==s[1] or F.p==3:return False
        rho=div(mul(3%F.p,mul(a[0],c[0])),mul(a[1],c[1]))
        if not F.norm1(rho,d[1]):return False
        B=div(rho,a[0])
    else:
        if b[j]%F.p:return False
        R=neg(div(c[j],a[j]));rho=div(mul(R,a[0]),c[0])
        if not F.infield(rho,d[1]) or not F.norm1(rho,d[1]):return False
        if any(div(c[i],a[i])!=R for i in range(1,j)):return False
        B=div(1,a[j])
    A=D=0;k=c[j]
    for i in range(j+1,t):
        r=div(c[i],a[i]);ak=div(k,a[i]);ck=div(k,c[i]);same=s[i]==v[i]
        if k==0:
            if same:
                if D!=mul(r,A):return False
                Bnew=0;An,Dn,kn=A,D,0
            else:
                if D!=neg(mul(r,A)):return False
                Bnew=div(A,a[i]);An=Dn=0;kn=mul(c[i],A)
        else:
            if b[i]!=3:return False
            if same:
                if D!=add(mul(r,A),mul(3%F.p,ak)):return False
                Bnew=neg(div(ak,c[i]));An=add(A,ck);Dn=sub(D,ak);kn=k
            else:
                if D!=neg(mul(r,A)):return False
                Bnew=div(add(A,ck),a[i]);An=neg(ck);Dn=ak;kn=add(mul(c[i],A),mul(2%F.p,k))
        if B!=mul(b[i]%F.p,Bnew):return False
        A,D,k,B=An,Dn,kn,Bnew
    return F.sub(mul(A,D),mul(B,k))!=0

def main():
    rng=random.Random(62831);total=positive=0
    for p,b in [(2,(3,3)),(3,(3,3)),(5,(3,3)),(3,(3,4)),(5,(3,4)),(2,(3,4)),(2,(3,3,3)),(3,(3,3,3))]:
        d=prefix(b);F=Field(p,d[-1]);S=steps(b);T=len(b)
        amps=[(1,)*T]+[tuple(F.subfield(d[i],rng.randrange(2**30)) for i in range(T)) for _ in range(6)]
        Hs={(s,a):H(F,b,s,a) for s in S for a in amps}
        cases=[(s,v,amps[0],amps[0]) for s,v in product(S,repeat=2)]
        cases += [(s,v,amps[1],amps[2]) for s,v in product(S,repeat=2)]
        cases += [(rng.choice(S),rng.choice(S),rng.choice(amps),rng.choice(amps)) for _ in range(48)]
        npos=0
        for s,v,a,c in cases:
            actual=bool(direct(F,Hs[s,a],Hs[v,c]));pred=recurrence(F,b,s,v,a,c)
            assert actual==pred,(p,b,s,v,a,c,actual,pred)
            npos+=actual
        total+=len(cases);positive+=npos
        print(p,b,'pairs',len(cases),'equivalent',npos,flush=True)
    print('PASS',total,'pairs;',positive,'equivalent')
if __name__=='__main__':main()
