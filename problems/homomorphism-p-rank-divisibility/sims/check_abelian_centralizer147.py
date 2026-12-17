#!/usr/bin/env python3
"""Exact finite regression checks of the mixed-height ideal/cocycle formula.
The universal bounds are analytic in the accompanying manuscript.
"""
from itertools import product
from math import comb
from random import Random


def vp(a,h):
    if not a:
        return h
    k=0
    while a%3==0:
        a//=3
        k+=1
    return min(k,h)


def module_len(rows,n,h):
    """Log_3 cardinality of span of rows over Z/(3**h), exact DVR elimination."""
    N=3**h
    a=[[x%N for x in row] for row in rows if any(x%N for x in row)]
    assert all(len(row)==n for row in a)
    ans=0
    while a and n:
        hit=None
        v=h
        for i,row in enumerate(a):
            for j,x in enumerate(row):
                k=vp(x,h)
                if k<v:
                    v=k;hit=(i,j)
                    if v==0:break
            if v==0:break
        if hit is None:break
        i,j=hit
        a[0],a[i]=a[i],a[0]
        if j:
            for row in a:row[0],row[j]=row[j],row[0]
        p=3**v
        unit=a[0][0]//p
        inv=pow(unit,-1,N)
        a[0]=[x*inv%N for x in a[0]]
        assert a[0][0]==p and all(row[0]%p==0 for row in a)
        # Row-eliminate; then an invertible column elimination isolates
        # the pivot cyclic factor since its entire row is p-divisible.
        aa=[]
        for row in a[1:]:
            q=row[0]//p
            z=[(x-q*y)%N for x,y in zip(row[1:],a[0][1:])]
            if any(z):aa.append(z)
        ans+=h-v
        a=aa;n-=1
    return ans


def macaulay(b,d):
    val=0
    for j in range(d,0,-1):
        if not b:break
        k=j
        while comb(k+1,j)<=b:k+=1
        b-=comb(k,j);val+=comb(k+1,j+1)
    assert b==0
    return val


class Ring:
    def __init__(self,e,h):
        self.e=e;self.h=h;self.N=3**h
        self.basis=list(product(range(3),repeat=e));self.pos={a:i for i,a in enumerate(self.basis)}
        self.m=len(self.basis)
        self.one=[1]+[0]*(self.m-1)
        self.xmat=[]
        for i in range(e):
            cols=[]
            for a in self.basis:
                c=[0]*self.m
                z=list(a)
                if a[i]<2:
                    z[i]+=1;c[self.pos[tuple(z)]]=1
                else:
                    # x_i^3=-3 x_i-3 x_i^2
                    z[i]=1;c[self.pos[tuple(z)]]=-3
                    z[i]=2;c[self.pos[tuple(z)]]=-3
                cols.append(c)
            self.xmat.append(cols)
    def mulx(self,v,i):
        return [sum(c[j]*x for c,x in zip(self.xmat[i],v))%self.N for j in range(self.m)]
    def mulmon(self,v,a):
        for i,t in enumerate(a):
            for _ in range(t):v=self.mulx(v,i)
        return v
    def ideal(self,gens):
        return [self.mulmon(g,a) for g in gens for a in self.basis]
    def powerx(self,i,n):
        v=self.one
        for _ in range(n):v=self.mulx(v,i)
        return v
    def check(self,gens):
        J=self.ideal(gens)
        assert all(g[0]%3==0 and all(g[j]%3==0 for j,a in enumerate(self.basis) if sum(a)==1) for g in J)
        C_len=self.h*self.m-module_len(J,self.m,self.h)
        r=C_len-self.e-1
        IJ=[self.mulx(g,i)[1:] for i in range(self.e) for g in J]
        shadow=(self.m-1)*self.h-module_len(IJ,self.m-1,self.h)-self.e*(self.e+3)//2
        # Independent cocycle linear constraints on the dual M^vee.
        # Unknown blocks f_i of dimension m; each annihilates J.
        rows=[];n=self.e*self.m
        for i in range(self.e):
            for g in J:
                row=[0]*n;row[i*self.m:(i+1)*self.m]=g;rows.append(row)
        # D_i^T f_j - D_j^T f_i=0; use columns of D as equations.
        for i in range(self.e):
            for j in range(i+1,self.e):
                for ci,cj in zip(self.xmat[i],self.xmat[j]):
                    row=[0]*n
                    row[j*self.m:(j+1)*self.m]=ci
                    row[i*self.m:(i+1)*self.m]=[-x for x in cj]
                    rows.append(row)
        # Norm (1+g_i+g_i^2)=3+3D_i+D_i^2.
        for i in range(self.e):
            for j,col in enumerate(self.xmat[i]):
                twice=self.mulx(col,i)
                norm=[3*(k==j)+3*x+y for k,(x,y) in enumerate(zip(col,twice))]
                row=[0]*n;row[i*self.m:(i+1)*self.m]=norm;rows.append(row)
        cocycle=n*self.h-module_len(rows,n,self.h)
        assert cocycle-self.e*(self.e+3)//2 == shadow, (self.e,self.h,r,shadow,cocycle)
        f=[0,1,2,3,4,6,8,10,12,15,17]
        assert 0<=shadow<=macaulay(r,2), (self.e,self.h,r,shadow)
        if r<=10:assert shadow<=f[r], (self.e,self.h,r,shadow)
        return r,shadow,C_len


def main():
    rng=Random(147)
    count=0
    for e,h,ntry in [(1,1,15),(1,2,25),(1,3,25),(2,1,20),(2,2,20),(2,3,10),(3,1,10)]:
        R=Ring(e,h)
        for _ in range(ntry):
            gens=[]
            for __ in range(rng.randrange(0,5)):
                gens.append([rng.randrange(R.N//3)*3 if sum(a)<2 else rng.randrange(R.N) for a in R.basis])
            R.check(gens);count+=1
    # Mixed-height, class-four example: R/(9,x^4); x^3 survives.
    R=Ring(1,2)
    g=R.powerx(0,4)
    J=R.ideal([g]);before=module_len(J,R.m,R.h)
    assert module_len(J+[R.powerx(0,3)],R.m,R.h)>before
    assert module_len(J+[R.powerx(0,4)],R.m,R.h)==before
    print('mixed-height class-four example r,delta,log|C|:',R.check([g]))
    f=[0,1,2,3,4,6,8,10,12,15,17]
    for r in range(1,11):
        assert max(f[b]+macaulay(r-b,3) for b in range(1,r+1))==f[r]
    for d in range(3,10):
        for b in range(201):assert macaulay(b,d)<=macaulay(b,d-1)
    for e in [1,2]:
        for a,m,k0 in [(9,7,5),(11,8,6),(13,9,7),(16,10,8),(18,11,9)]:
            for q in range(k0-e,1000):
                assert macaulay(2*q+m-1,2)<q*q+2*e*q+a
    print('PASS:',count,'mixed-characteristic ideal/cocycle comparisons; all small shadow budgets; 1407 monotonicity checks; small-marked-rank exclusions')


if __name__=='__main__':main()
