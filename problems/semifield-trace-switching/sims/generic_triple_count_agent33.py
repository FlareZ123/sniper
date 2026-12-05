#!/usr/bin/env python3
"""Exact base-field count for generic triple tangencies; no third-party deps."""
from itertools import product
import argparse
from math import isqrt

class Field:
    def __init__(self,q):
        p=next((d for d in range(2,isqrt(q)+1) if q%d==0),q)
        n=0;k=q
        while k%p==0:k//=p;n+=1
        assert k==1
        self.q,self.p,self.n=q,p,n
        def dig(x,n):
            v=[]
            for i in range(n):v.append(x%p);x//=p
            return v
        def enc(v):return sum(x*p**i for i,x in enumerate(v))
        def rem(f,g):
            f=f[:]
            for i in range(len(f)-len(g),-1,-1):
                k=f[i+len(g)-1]
                for j,a in enumerate(g): f[i+j]=(f[i+j]-k*a)%p
            return f[:len(g)-1]
        if n>1:
            for k in range(1,q):
                f=dig(k,n)+[1]
                if f[0] and not any(not any(rem(f,dig(j,r)+[1])) for r in range(1,n//2+1) for j in range(p**r)):
                    self.mod=f;break
            else:raise ValueError(q)
        else:self.mod=[0,1]
        ds=[dig(i,n) for i in range(q)]
        self.add=[[enc([(x+y)%p for x,y in zip(a,b)]) for b in ds] for a in ds]
        self.neg=[enc([(-x)%p for x in a]) for a in ds]
        self.mul=[]
        for a in ds:
            row=[]
            for b in ds:
                c=[0]*(2*n-1)
                for i,x in enumerate(a):
                    for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%p
                row.append(enc(rem(c,self.mod)))
            self.mul.append(row)
        self.inv=[0]+[self.mul[x].index(1) for x in range(1,q)]
    def polyadd(self,a,b):
        add=self.add;return self.trim([add[a[i] if i<len(a) else 0][b[i] if i<len(b) else 0] for i in range(max(len(a),len(b)))])
    def sub(self,a,b):return self.polyadd(a,[self.neg[x] for x in b])
    def scale(self,a,k):return self.trim([self.mul[k][x] for x in a])
    def polymul(self,a,b):
        if not a or not b:return []
        c=[0]*(len(a)+len(b)-1);add,mul=self.add,self.mul
        for i,x in enumerate(a):
            for j,y in enumerate(b):c[i+j]=add[c[i+j]][mul[x][y]]
        return self.trim(c)
    @staticmethod
    def trim(f):
        while f and f[-1]==0:f.pop()
        return f
    def eval(self,a,x):
        r=0;add,mul=self.add,self.mul
        for v in reversed(a):r=add[mul[r][x]][v]
        return r
    def rem(self,f,g):
        f=f[:];mul,add,neg=self.mul,self.add,self.neg;inv=self.inv[g[-1]]
        for i in range(len(f)-len(g),-1,-1):
            c=neg[mul[f[i+len(g)-1]][inv]]
            for j,v in enumerate(g):f[i+j]=add[f[i+j]][mul[c][v]]
        return self.trim(f[:len(g)-1])
    def powmod(self,f,e,g):
        a=[1]
        while e:
            if e&1:a=self.rem(self.polymul(a,f),g)
            e//=2
            if e:f=self.rem(self.polymul(f,f),g)
        return a
    def gcd(self,a,b):
        while b:a,b=b,self.rem(a,b)
        return a
    def degree5_factor(self,f):
        assert len(f)==7
        root=None
        for x in range(self.q):
            if self.eval(f,x)==0:
                if root is not None:return False
                root=x
        if root is None:return False
        # Synthetic division, descending. gcd with X^(q^2)-X detects every degree 1 or 2 factor.
        g=[0]*6;g[5]=f[6]
        for i in range(5,0,-1):g[i-1]=self.add[f[i]][self.mul[root][g[i]]]
        assert self.add[f[0]][self.mul[root][g[0]]]==0
        return len(self.gcd(g,self.sub(self.powmod([0,1],self.q*self.q,g),[0,1])))==1

def polynomial(F,a,b,g,c,d):
    # r1=z,r2=z-c,r3=z-d; d1=a*g,d2=b,d3=g,P=d1.
    add,mul,neg=F.add,F.mul,F.neg
    pm,pa,ps,sc=F.polymul,F.polyadd,F.sub,F.scale
    r1=[0,1];r2=[neg[c],1];r3=[neg[d],1]
    ab=mul[a][b];ag=mul[a][g];diff=add[a][neg[b]];sumab=add[a][b]
    M=ps(pa(sc(pm(r1,r1),b),sc(pm(r2,r2),ag)),[mul[4%F.p][mul[ab][g]]])
    L=pa(sc(pm(r3,r3),ab),[mul[mul[diff][diff]][g]])
    D=ps(pm(r1,r2),sc(r3,sumab));E=ps(M,L)
    return pa(ps(pm(E,E),sc(pm(pm(r3,E),D),sumab)),pm(L,pm(D,D)))

def count(q):
    F=Field(q);n=0;total=0;by_ab={}
    for a,b,g,c,d in product(range(1,q),range(1,q),range(1,q),range(q),range(q)):
        if a==b:continue
        total+=1
        f=polynomial(F,a,b,g,c,d)
        if F.degree5_factor(f):n+=1;by_ab[a,b]=by_ab.get((a,b),0)+1
    assert total==q*q*(q-1)**2*(q-2)
    T=5*n
    assert T%6==0,(q,n)
    print(f'q={q} parameter_cases={total} degree5_factors={n} ordered_triples={T} global_pairs_over_N={T//6}',flush=True)
    return n

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('q',type=int,nargs='+');args=p.parse_args()
    known={2:0,3:0,4:36,5:180}
    for q in args.q:
        n=count(q)
        if q in known:assert n==known[q],(q,n,known[q])
