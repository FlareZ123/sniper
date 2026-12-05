#!/usr/bin/env python3
"""Exact radix-five Fourier diagnostic for nonsquare quinary three-trace theorem.
Requires numpy; all character arithmetic uses integer cyclotomic coefficients.
"""
import numpy as np
from collections import Counter

class Field:
    def __init__(self,r,poly):
        self.r=r;self.q=5**r;self.poly=np.array(poly,dtype=np.int64)
        self.powers=5**np.arange(r,dtype=np.int64)
        self.D=(np.arange(self.q,dtype=np.int64)[:,None]//self.powers)%5
        # All scalar products by a field basis vector, via shifts and reduction.
        self.shifts=[self.D.copy()]
        for k in range(1,r):
            X=self.shifts[-1];Y=np.zeros_like(X);Y[:,1:]=X[:,:-1]
            self.shifts.append((Y-X[:,-1,None]*self.poly)%5)
        self.tracebasis=[]
        for j in range(r):
            a=int(self.powers[j]);t=0;y=a
            for _ in range(r):t=self.add(t,y);y=self.pow(y,5)
            assert 0<=t<5;self.tracebasis.append(t)
        self.tr=(self.D@self.tracebasis)%5
        self.trace_matrix=np.array([[self.tr[self.mul(int(a),int(b))] for b in self.powers]for a in self.powers],dtype=np.int64)
        self.mask=((self.D@self.trace_matrix)%5)@self.powers
        assert np.unique(self.mask).size==self.q
        sq=self.mulvec(self.D,self.D);cu=self.mulvec(sq,self.D)
        self.square=sq@self.powers;self.cube=cu@self.powers
        self.eta=np.full(self.q,-1,dtype=np.int64);self.eta[0]=0;self.eta[self.square[1:]]=1
        assert np.unique(self.square[1:]).size==(self.q-1)//2
        assert np.unique(self.cube).size==self.q
        # Rabin irreducibility test: x^(5^r)=x mod P and gcd for prime divisors.
        # r=1,3,5,7 are prime (or 1); x^5-x has exactly the five F5 roots.
        if r>1:
            x=5
            assert self.pow(x,self.q)==x
            assert all((sum(int(c)*pow(a,j,5) for j,c in enumerate(poly))+pow(a,r,5))%5!=0 for a in range(5))
    def add(self,a,b):return int(((self.D[a]+self.D[b])%5)@self.powers)
    def mul(self,a,b):return int(self.mulvec(self.D[a:a+1],self.D[b:b+1])[0]@self.powers)
    def mulvec(self,A,B):
        # broadcast vectorized multiplication, identical reduction as scalar
        Z=np.zeros_like(A)
        X=A.copy()
        for j in range(self.r):
            Z=(Z+X*B[:,j,None])%5
            if j+1<self.r:
                Y=np.zeros_like(X);Y[:,1:]=X[:,:-1]
                X=(Y-X[:,-1,None]*self.poly)%5
        return Z
    def pow(self,a,n):
        b=1
        while n:
            if n&1:b=self.mul(a,b)
            n//=2
            if n:a=self.mul(a,a)
        return b
    def neg(self,a):return ((-self.D[a])%5)@self.powers
    def addvec(self,a,b):return ((self.D[a]+self.D[b])%5)@self.powers

def fft5(A,r,sign=1):
    """Dot-product DFT on F5^r; final axis is coefficient of zeta^j."""
    X=A.copy();h=1
    for _ in range(r):
        Y=X.reshape((-1,5,h,5));Z=np.zeros_like(Y)
        for j in range(5):
            for k in range(5):Z[:,j,:,:]+=np.roll(Y[:,k,:,:],(sign*j*k)%5,axis=-1)
        X=Z.reshape((-1,5));h*=5
    return X

def real_reduction(A):
    assert np.array_equal(A[:,1],A[:,4]) and np.array_equal(A[:,2],A[:,3])
    return np.stack((A[:,0]-A[:,2],A[:,1]-A[:,2]),axis=1)


def check(r,poly):
    K=Field(r,poly);q=K.q;eta=K.eta;scale=5**((r-1)//2)
    # A_s=sum_x psi(x^3+s*x): exact transform of a cubic phase.
    X=np.zeros((q,5),dtype=np.int64);X[np.arange(q),K.tr[K.cube]]=1
    A=real_reduction(fft5(X,r)[K.mask]);assert np.all(A%scale==0);A//=scale
    hmap={(0,0):(0,0),(2,4):(-2,0),(-2,-4):(2,0),(3,1):(2,0),(-2,1):(2,0),(-3,-1):(-2,0),(2,-1):(-2,0),(1,2):(0,-1),(-1,-2):(0,1)}
    h=np.array([hmap[tuple(a)] for a in A],dtype=np.int64)
    R=[]
    for i in range(2):
        X=np.zeros((q,5),dtype=np.int64);X[:,0]=h[:,i]
        # T h(d) = sum_s,r h(s)*eta(r)*psi(-d*r^3-s*r)
        Y=fft5(X,r,-1)[K.mask]*eta[:,None]
        Z=np.zeros_like(Y);Z[K.cube]=Y
        B=real_reduction(fft5(Z,r,-1)[K.mask]);assert np.all(B[:,1]==0);assert np.all(B[:,0]%q==0)
        R.append(B[:,0]//q)
    R=np.stack(R,axis=1)
    # Independently calculate the cubic and quadratic weighted root tests.
    w=np.arange(q,dtype=np.int64);one_minus=K.addvec(1,K.neg(w));negw=K.neg(w)
    fplus=K.addvec(K.neg(K.cube),K.cube[one_minus]);fminus=K.neg(K.addvec(K.cube,K.cube[one_minus]))
    Dp=np.zeros(q,dtype=np.int64);Dm=np.zeros(q,dtype=np.int64);Np=np.zeros(q,dtype=np.int64)
    np.add.at(Dp,fplus,eta);np.add.at(Dm,fminus,eta);np.add.at(Np,fplus,1)
    ep=eta[K.addvec(1,w)];em=eta[one_minus];E=em-ep;dp=Dp-Dp[negw];dm=Dm-Dm[negw]
    # G=sum_x psi(x^2)=+sqrt(q) for odd r, checked exactly in the same basis.
    gauss=np.bincount(K.tr[K.square],minlength=5);assert (gauss[0]-gauss[2],gauss[1]-gauss[2])==(scale,2*scale)
    assert np.array_equal(6*R[:,0],-2*dp-3*dm)
    assert np.array_equal(6*R[:,1],-3*E-dp)
    good=(R==0).all(axis=1)
    assert np.array_equal(good,(em==1)&(ep==1))
    assert good.sum()==(q-1)//4
    assert np.all((R[:,0]==0)|(R[:,1]==0))
    assert set(R[:,0])<={-2,0,2} and set(R[:,1])<={-1,0,1}
    assert (R[:,0]!=0).sum()==(5*q-1)//12 and (R[:,1]!=0).sum()==(q+1)//3
    mixed=E==2;assert set(Np[mixed])<={0,3}
    print(f'q={q}: {q} exact Airy sums, two radix-five double Fourier transforms, {q} cubic/quadratic root tests; valid {good.sum()}, real-obstruction {(R[:,0]!=0).sum()}, third-root obstruction {(R[:,1]!=0).sum()}; types {dict(Counter(map(tuple,R)))}: PASS',flush=True)

if __name__=='__main__':
    check(1,(0,))
    check(3,(1,1,0))
    check(5,(4,4,0,0,0)) # X^5-X-1
    # X^7+X+1 is tested for irreducibility; verified below.
    check(7,(1,1,0,0,0,0,0))
