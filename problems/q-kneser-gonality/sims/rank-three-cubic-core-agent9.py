#!/usr/bin/env python3
"""Exact replay of the rank-three cubic low-star construction, prime q=2 mod 3.
Checks all labelled ordered pairs for small q, reproducible subset otherwise.
No external dependencies. Arithmetic is in F_q[T]/(T^3+c2*T^2+c1*T+c0).
"""
import argparse
import random
from itertools import product

class Field:
    def __init__(self,q):
        self.q=q; self.n=q**3
        self.coords=[(x%q,(x//q)%q,x//(q*q)) for x in range(self.n)]
        self.mod=next((c0,c1,c2) for c0,c1,c2 in product(range(1,q),range(q),range(q)) if all((t**3+c2*t*t+c1*t+c0)%q for t in range(q)))
        self._powq=[self.pow(a,q) for a in range(self.n)]
        self._powq2=[self._powq[self._powq[a]] for a in range(self.n)]
        self.invtab=[0]+[self.pow(a,self.n-2) for a in range(1,self.n)]
    def enc(self,x):
        q=self.q; return x[0]%q+q*(x[1]%q)+q*q*(x[2]%q)
    def add(self,a,b):return self.enc(tuple(x+y for x,y in zip(self.coords[a],self.coords[b])))
    def neg(self,a):return self.enc(tuple(-x for x in self.coords[a]))
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):
        q=self.q; c0,c1,c2=self.mod; x,y,z=self.coords[a]; u,v,w=self.coords[b]
        d0=x*u; d1=x*v+y*u; d2=x*w+y*v+z*u; d3=y*w+z*v; d4=z*w
        # Degree-4 term contributes -c0*d4*T-c1*d4*T^2-c2*d4*T^3.
        d3-=d4*c2; d2-=d4*c1; d1-=d4*c0
        d0-=d3*c0; d1-=d3*c1; d2-=d3*c2
        return self.enc((d0,d1,d2))
    def pow(self,a,n):
        out=1
        while n:
            if n&1:out=self.mul(out,a)
            a=self.mul(a,a);n//=2
        return out
    def inv(self,a):assert a;return self.invtab[a]
    def sum(self,xs):
        out=0
        for x in xs:out=self.add(out,x)
        return out
    def prod(self,*xs):
        out=1
        for x in xs:out=self.mul(out,x)
        return out
    def tr(self,a):
        out=self.sum((a,self._powq[a],self._powq2[a]));assert out<self.q;return out
    def norm(self,a):
        out=self.prod(a,self._powq[a],self._powq2[a]);assert out<self.q;return out
    def split(self,a):return [a,self._powq[a],self._powq2[a]]
    def matmul(self,A,B):return [[self.sum(self.mul(x,y) for x,y in zip(row,col)) for col in zip(*B)] for row in A]
    def matinv(self,A):
        n=len(A);B=[list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(A)]
        for k in range(n):
            i=next(i for i in range(k,n) if B[i][k]);B[i],B[k]=B[k],B[i]
            z=self.inv(B[k][k]);B[k]=[self.mul(z,x) for x in B[k]]
            for i in range(n):
                if i!=k:
                    z=B[i][k];B[i]=[self.sub(x,self.mul(z,y)) for x,y in zip(B[i],B[k])]
        return [r[n:] for r in B]

def construct(q):
    f=Field(q); add,sub,mul,prod,S=f.add,f.sub,f.mul,f.prod,f.sum
    inv2,inv3=f.inv(2),f.inv(3)
    # Coordinates on the original F_q-space K use basis 1,T,T^2.
    # Radical is F_q*1. Symmetric quotient diag(1,3), skew part 1.
    M0=[[0,0,0],[0,1,1],[0,q-1,3%q]]; u00=[[1],[0],[0]]
    P=list(map(list,zip(*(f.split(b) for b in (1,q,q*q)))))
    Q=f.matinv(P);Qt=list(map(list,zip(*Q)))
    M=f.matmul(f.matmul(Qt,M0),Q); u0=[r[0] for r in f.matmul(Qt,u00)]
    for i in range(3):
        for j in range(i):
            assert mul(M[i][i],M[j][j])==S((mul(M[i][j],M[i][j]),f.neg(mul(M[i][j],M[j][i])),mul(M[j][i],M[j][i])))
    R=[]
    for i in range(3):
        j,k=[j for j in range(3) if j!=i]
        R.append(prod(3,S((prod(2,M[i][j],M[i][k]),prod(2,M[j][i],M[k][i]),f.neg(prod(M[i][i],add(M[k][j],M[j][k]))),f.neg(prod(M[i][j],M[k][i])),f.neg(prod(M[i][k],M[j][i]))))))
    def Fmatrix(a):
        A=f.split(a); v=[S(mul(M[i][j],A[j]) for j in range(3)) for i in range(3)]
        d=[prod(inv3,R[i],A[i],A[i],A[i]) for i in range(3)]
        def Sm(m,i,j):
            if m==0:return prod(3,u0[i],u0[j])
            if m==1:return prod(3,add(mul(u0[i],v[j]),mul(v[i],u0[j])))
            b=prod(3,v[i],v[j])
            if i!=j:
                k=3-i-j;b=sub(b,prod(inv2,R[k],A[k],A[k]))
            return b
        def dSm(m,i,j,l):
            if m==1:return prod(3,add(mul(u0[i],M[j][l]),mul(M[i][l],u0[j])))
            if m==2:
                b=prod(3,add(mul(M[i][l],v[j]),mul(v[i],M[j][l])))
                if i!=j and l==3-i-j:b=sub(b,mul(R[l],A[l]))
                return b
            return 0
        g=[]
        for i in range(3):
            value=0
            for m in range(3):
                def K(i,j):
                    if m==0:return 0
                    return mul(f.inv(m),S(mul(A[k],sub(dSm(m,i,k,j),dSm(m,j,k,i))) for k in range(3)))
                value=add(value,mul(f.inv(m+1),S(mul(A[j],add(Sm(m,i,j),K(i,j))) for j in range(3))))
            g.append(value)
        B=[[d[i] if i==j else mul(inv2,g[3-i-j]) for j in range(3)] for i in range(3)]
        for i in range(3):
            for j in range(3):assert f._powq[B[i][j]]==B[(i+1)%3][(j+1)%3]
        return B[0]
    matrices=[Fmatrix(a) for a in range(f.n)]
    def evaluate(a,w):return S(mul(x,y) for x,y in zip(matrices[a],f.split(w)))
    def UV(a,t):
        a0,a1,a2=f.coords[a];t0,t1,t2=f.coords[t]
        return ((t0+t1*(a1+a2)+t2*(-a1+3*a2))%q,(t1*t1+3*t2*t2)%q)
    return f,matrices,evaluate,UV

def main():
    p=argparse.ArgumentParser();p.add_argument('--q',type=int,default=5);p.add_argument('--samples',type=int,default=0);p.add_argument('--seed',type=int,default=153);args=p.parse_args();q=args.q
    assert q>3 and q%3==2 and all(q%d for d in range(2,int(q**0.5)+1))
    f,mats,evaluate,UV=construct(q)
    for a in range(1,f.n):assert f.mul(a,f.inv(a))==1
    rng=random.Random(args.seed)
    pairs=((a,t) for a in range(f.n) for t in range(1,f.n)) if not args.samples else ((rng.randrange(f.n),rng.randrange(1,f.n)) for _ in range(args.samples))
    ct=0
    for a,t in pairs:
        b=f.add(a,t);w=f.inv(t);got=f.tr(f.mul(w,f.sub(evaluate(b,w),evaluate(a,w))))
        u,v=UV(a,t);num=(3*u*u+3*u*v+v*v)%q;want=num*pow(f.norm(t),-1,q)%q
        assert got==want!=0,(a,t,got,want,u,v)
        ct+=1
    # Verify a representative collection of whole permutation lines as well.
    for _ in range(min(1000,f.n)):
        a,t=rng.randrange(f.n),rng.randrange(1,f.n);w=f.inv(t)
        vals=[f.tr(f.mul(w,evaluate(f.add(a,f.mul(c,t)),w))) for c in range(q)]
        assert len(set(vals))==q
    print('PASS q=',q,'irreducible cubic coefficients=',f.mod,'labels=',f.n,'ordered-pair checks=',ct)

if __name__=='__main__':main()
