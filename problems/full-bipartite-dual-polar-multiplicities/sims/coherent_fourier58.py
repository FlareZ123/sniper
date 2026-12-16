#!/usr/bin/env python3
"""Exact small-field central-character sector checks for the two exceptional
classical dual-polar families. Uses integer/cyclotomic integer matrices;
no floating spectral computation. The uniform proof is analytic.
"""
from itertools import product
from fractions import Fraction
from math import isqrt
import numpy as np
from chart_restriction58 import Field, qint, gauss

class Local:
    def __init__(self,family,q):
        self.family=family;self.q=q;self.f=Field(q);self.wdim=2 if family=='Q' else 1
        self.a=self.f.add;self.m=self.f.mul;self.n=self.f.neg;self.sub=self.f.sub
        self.E=q*q if family=='Q' else q*isqrt(q)
        self.bar=(lambda a:self.m(a,a)) if family=='H' else (lambda a:a)
        self.zero=(0,)*self.wdim;self.ws=list(product(range(q),repeat=self.wdim))
        if family=='H':
            assert q==4
            self.t=next(v for v in range(q) if self.a(v,self.bar(v))==1)
    def plus(self,u,v):return tuple(self.a(x,y) for x,y in zip(u,v))
    def minus(self,u,v):return tuple(self.sub(x,y) for x,y in zip(u,v))
    def scale(self,v,t):return tuple(self.m(t,x) for x in v)
    def bil(self,u,v):
        if self.family=='H':return self.m(u[0],self.bar(v[0]))
        if self.q in (2,4):
            c=1 if self.q==2 else 2 # absolute trace 1, anisotropic x^2+xy+c*y^2
            ans=self.f.sum((self.m(u[0],v[0]),self.m(c,self.m(u[1],v[1])),self.m(u[0],v[1])))
        else:ans=self.f.sum(self.m(x,y) for x,y in zip(u,v))
        return ans
    def cross(self,u,v):
        if self.family=='H':return self.bil(u,v)
        return self.a(self.bil(u,v),self.bil(v,u))
    def m0(self,u,v):return self.m(self.t,self.bil(u,v)) if self.family=='H' else self.n(self.bil(u,v))
    def fieldchar(self,a):return self.a(a,self.m(a,a)) if self.q==4 else a
    def centralchar(self,H,u):
        if self.family=='Q':return self.fieldchar(self.f.sum(H[i][i+1] for i in range(0,u,2)))
        return self.f.sum(H[i][i] for i in range(u)) # skew scalars in F_2
    def moves(self,k,u,w,lam):
        p=next(i for i,x in enumerate(lam) if x);assert lam[p]==1
        W=w+(self.zero,)*(k-u)
        olddiag=self.m0(W[p],W[p])
        for a in self.ws:
            wp=self.plus(W[p],a)
            if self.family=='Q':dp=[self.sub(self.m0(wp,wp),olddiag)]
            else:dp=[self.sub(v,olddiag) for v in range(self.q) if self.a(v,self.bar(v))==self.n(self.bil(wp,wp))]
            for d0 in dp:
                if a==self.zero and d0==0:continue
                V=tuple(self.plus(W[i],self.scale(a,lam[i])) for i in range(k))
                d=[]
                for j in range(u):
                    y=self.minus(W[j],self.scale(W[p],lam[j]))
                    d.append(self.sub(self.m(self.bar(lam[j]),d0),self.cross(a,y)))
                H=tuple(tuple(self.sub(self.a(self.m0(W[i],W[j]),self.m(lam[i],d[j])),self.m0(V[i],V[j])) for j in range(u)) for i in range(u))
                # canonical nonzero full-rank complement w character of rank k-u
                # N: W -> K/U maps first k-u coordinate vectors to basis.
                x=self.f.sum(V[u+j][j] for j in range(k-u))
                phase=(self.centralchar(H,u)+self.fieldchar(x))%(2 if self.q==4 else self.q)
                yield V[:u],phase

class Cyclo:
    def __init__(self,p,n):self.p=p;self.n=n
    def zero(self):return (np.zeros((self.n,self.n),dtype=np.int64),np.zeros((self.n,self.n),dtype=np.int64))
    def eye(self):A,B=self.zero();np.fill_diagonal(A,1);return A,B
    def addphase(self,M,i,j,c):
        A,B=M
        if self.p==2:A[i,j]+=1 if c==0 else -1
        elif c==0:A[i,j]+=1
        elif c==1:B[i,j]+=1
        else:A[i,j]-=1;B[i,j]-=1
    def mul(self,X,Y):
        a,b=X;c,d=Y
        if self.p==2:return a@c,b
        bd=b@d;return a@c-bd,a@d+b@c-bd
    def shift(self,M,c):return M[0]+c*self.eye()[0],M[1]
    def scale(self,M,c):return M[0]*c,M[1]*c
    def trace(self,M):
        assert np.trace(M[1])==0
        return int(np.trace(M[0]))
    def iszero(self,M):return not np.any(M[0]) and not np.any(M[1])

def spec(family,q,k,u):
    """Returns integer scaled eigenvalues z*q^k, with exact proportions.
    We include only positive fractions. u is central character support rank.
    """
    c=k-u
    if family=='H':
        R=isqrt(q);e=(-1)**k;z1=e*(R**3-1)*R**k;z2=-e*R*(R-1)*R**k
        if c==1:return {z2:Fraction(1)}
        f=(1+e*Fraction(R)**(1-k))/(R+1)
        return {z:v for z,v in ((z1,f),(z2,1-f)) if v}
    if c==2:return {0:Fraction(1)}
    if c==1:
        a=(q-1)*q**((k+1)//2);t=Fraction(1,q**(u//2))
        return {z:v for z,v in ((a,(1+t)/2),(-a,(1-t)/2)) if v}
    a=(q*q-1)*q**(k//2);t=Fraction(1,q**(k//2));g=(1+Fraction(q)**(1-k))/(q+1)
    return {z:v for z,v in ((a,(g+t)/2),(-a,(g-t)/2),(0,1-g)) if v}

def check_sector(family,q,k,u):
    C=Local(family,q);vs=list(product(C.ws,repeat=u));idx={w:i for i,w in enumerate(vs)};n=len(vs);cy=Cyclo(3 if q==3 else 2,n);B=cy.zero()
    lambdas=[v[0] for v in C.f.spaces(k,[1])]
    for i,w in enumerate(vs):
        for lam in lambdas:
            for v,phase in C.moves(k,u,w,lam):cy.addphase(B,i,idx[v],phase)
    Z=cy.shift(cy.scale(B,q-1),C.E-1);ex=spec(family,q,k,u)
    poly=cy.eye()
    for z in ex:poly=cy.mul(poly,cy.shift(Z,-z))
    assert cy.iszero(poly),(family,q,k,u,ex,'annihilator')
    power=cy.eye()
    for t in range(1,len(ex)):
        power=cy.mul(power,Z)
        tr=cy.trace(power);want=n*sum(v*z**t for z,v in ex.items())
        assert tr==want,(family,q,k,u,t,tr,want)
    assert all((n*v).denominator==1 for v in ex.values())
    # normalized auxiliary central move eigenvalue, directly by char sums
    f=C.f;ev=0
    if family=='Q':
        for basis in f.spaces(k,[2]):
            a,b=basis
            x=f.sum(f.sub(f.mul(a[i],b[i+1]),f.mul(a[i+1],b[i])) for i in range(0,u,2))
            ev+=q-1 if x==0 else -1
        val=(q-1)*gauss(q,k,2)
        z0=1+Fraction(q*(q*q-1)*(ev-val),q**(2*k))
        assert z0==Fraction(1,q**u)
    else:
        R=isqrt(q)
        for (lam,) in f.spaces(k,[1]):
            x=f.sum(f.mul(lam[i],C.bar(lam[i])) for i in range(u))
            ev+=R-1 if x==0 else -1
        z0=Fraction((q-1)*ev+R-1,q**k)
        assert z0==(-1)**u*Fraction(R-1,R**u)
    print(family,q,'k',k,'u',u,'block',n,'scaled spectrum',{z:int(n*v) for z,v in ex.items()},'z0',z0,flush=True)
    return n,len(ex)

if __name__=='__main__':
    import sys
    cases=[]
    for family,q,lim in [('H',4,3),('Q',2,5),('Q',3,3),('Q',4,3)]:
        for k in range(lim+1):
            for u in range(max(0,k-(1 if family=='H' else 2)),k+1):
                if family=='Q' and u%2:continue
                cases.append((family,q,k,u))
    if len(sys.argv)>1:cases=[cases[int(sys.argv[1])]]
    n=t=0
    for case in cases:
        a,b=check_sector(*case);n+=a;t+=b
    print('PASS',len(cases),'sectors, total',n,'rows,',t,'joint points',flush=True)
