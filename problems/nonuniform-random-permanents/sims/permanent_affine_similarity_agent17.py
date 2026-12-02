#!/usr/bin/env python3
"""Exact local diagnostics for affine-coset similarity mixing (not proof premises)."""
from itertools import product
from random import Random
from fractions import Fraction

class Ring:
    def __init__(self,p,dual=False):self.p=p;self.dual=dual
    def add(self,x,y):
        p=self.p
        return (x+y)%p+p*((x//p+y//p)%p) if self.dual else (x+y)%p
    def neg(self,x):
        p=self.p
        return (-(x%p))%p+p*((-(x//p))%p) if self.dual else (-x)%p
    def sub(self,x,y):return self.add(x,self.neg(y))
    def mul(self,x,y):
        p=self.p
        return x*y%p+p*((x%p*(y//p)+y%p*(x//p))%p) if self.dual else x*y%p
    def summ(self,xs):
        z=0
        for x in xs:z=self.add(z,x)
        return z
    def prod(self,xs):
        z=1
        for x in xs:z=self.mul(z,x)
        return z

def per(A,R):
    n=len(A);d={0:1}
    for row in A:
        dd={}
        for mask,c in d.items():
            for j,x in enumerate(row):
                if mask>>j&1==0:
                    m=mask|1<<j;dd[m]=R.add(dd.get(m,0),R.mul(c,x))
        d=dd
    return d[(1<<n)-1]

def cof(B,j,R):return per([row[:j]+row[j+1:] for row in B],R)
def right(A,v,R):
    return [[row[0],row[1]]+[R.sub(row[j],R.mul(v[j],R.sub(row[0],row[1]))) for j in range(2,len(row))] for row in A]
def shear(A,v,R):
    n=len(A);B=[r[:] for r in A];D=[R.summ(R.mul(v[i],A[i][j]) for i in range(2,n)) for j in range(n)]
    B[0]=[R.add(x,y) for x,y in zip(A[0],D)];B[1]=[R.sub(x,y) for x,y in zip(A[1],D)]
    return right(B,v,R)

def poly(forms,R,r):
    d={0:1}
    for X in forms:
        dd={}
        for mask,c in d.items():
            for j,x in enumerate(X):
                if mask>>j&1==0:
                    m=mask|1<<j;dd[m]=R.add(dd.get(m,0),R.mul(c,x))
        d=dd
    return d

def cofactor_projection(B,v,R):
    r=len(B);n=r+1;S=[j for j in range(2,n) if v[j]]
    cols=[tuple(row[j] for row in B) for j in range(n)];U=[R.sub(a,b) for a,b in zip(cols[0],cols[1])]
    H1=poly([cols[0],cols[1]]+[tuple(R.sub(x,R.mul(v[j],u)) for x,u in zip(cols[j],U)) for j in S],R,r)
    H0=poly([cols[0],cols[1]]+[cols[j] for j in S],R,r);H={m:R.sub(H1[m],H0[m]) for m in H1}
    checks=0
    for j in range(2,n):
        if j in S:continue
        T=poly([cols[i] for i in range(2,n) if i not in S and i!=j],R,r)
        d=R.summ(R.mul(c,T.get(((1<<r)-1)^m,0)) for m,c in H.items())
        assert d==R.sub(cof(right(B,v,R),j,R),cof(B,j,R));checks+=1
    return checks

def diagnostics():
    rng=Random(170618);ident=proj=protected=0
    for p,dual in [(3,False),(5,False),(7,False),(3,True),(5,True)]:
        R=Ring(p,dual);a=p if dual else 1
        for n in range(5,9):
            for _ in range(18):
                A=[[R.add(a,rng.randrange(p)) for j in range(n)] for i in range(n)]
                S=rng.sample(range(2,n),2);v=[0]*n;v[S[0]]=rng.randrange(1,p);v[S[1]]=p-v[S[0]]
                A2=shear(A,v,R)
                if dual:assert all(x//p==1 for row in A2 for x in row)
                for j in range(2,n):
                    if j in S:continue
                    A3=[r[:] for r in A];A3[0][j]=R.add(A3[0][j],1)
                    d=R.sub(cof(A2[1:],j,R),cof(A[1:],j,R))
                    assert R.sub(R.sub(per(shear(A3,v,R),R),per(A3,R)),R.sub(per(A2,R),per(A,R)))==d;ident+=1
                B=[[rng.randrange(p) for j in range(n)] for i in range(n-1)];proj+=cofactor_projection(B,v,R)
                if dual and n>=6:
                    J=next(j for j in range(2,n) if j not in S);I=1
                    B[I]=A[I+1][:];h=B[I][J]
                    for i in range(n-1):
                        if i!=I:B[i][J]=0
                    B0=[row[:J]+row[J+1:] for i,row in enumerate(B) if i!=I];vv=v[:J]+v[J+1:]
                    for j in range(2,n):
                        if j in S or j==J:continue
                        jj=j-(j>J)
                        d=R.sub(cof(right(B,v,R),j,R),cof(B,j,R));d0=R.sub(cof(right(B0,vv,R),jj,R),cof(B0,jj,R))
                        assert d==R.mul(h,d0)
                        # Character extracting epsilon component: protected shift survives; centered term killed.
                        assert d//p==d0%p;protected+=1
    return ident,proj,protected

def cubic():
    out=[]
    for p in (3,5,7):
        R=Ring(p);n=0
        for x in product(range(p),repeat=6):
            U=x[:3];V=x[3:];D=tuple(R.sub(a,b) for a,b in zip(U,V));n+=poly([U,V,D],R,3)[7]!=0
        assert Fraction(n,p**6)>=Fraction(p-1,p)**3
        out.append((p,n,p**6))
    return out

if __name__=='__main__':
    print('PASS affine invariance, cofactor identities, protected factorizations',diagnostics())
    print('PASS exact cubic visibility',cubic())
