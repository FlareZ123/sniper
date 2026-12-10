#!/usr/bin/env python3
"""Literal independent checks for q=16,32,128 auxiliary/quadric seeds.
Binary polynomial encoding; no dependencies and no randomized search.
"""
def rem(a,b):
    n=b.bit_length()
    while a and a.bit_length()>=n:a^=b<<(a.bit_length()-n)
    return a
def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a

class Field:
    def __init__(self,n,mod):
        self.n=n;self.mod=mod;self.Q=1<<n
        assert mod.bit_length()==n+1
        y=2
        for k in range(1,n+1):
            y=self.mul(y,y)
            if k<=n//2:assert gcd(mod,y^2)==1
        assert y==2
    def mul(self,x,y):
        z=0
        while y:
            if y&1:z^=x
            y>>=1;x<<=1
            if x>>self.n:x^=self.mod
        return z
    def pow(self,x,e):
        z=1
        while e:
            if e&1:z=self.mul(z,x)
            e>>=1;x=self.mul(x,x)
        return z
    def inv(self,x):
        assert x
        return self.pow(x,self.Q-2)
    def div(self,x,y):return self.mul(x,self.inv(y))
    def frob(self,x,h):
        for i in range(h):x=self.mul(x,x)
        return x
    def trace(self,x,h):
        z=0
        for _ in range(h):z^=x;x=self.mul(x,x)
        return z
    def evalpoly(self,a,x):
        z=0
        for k in range(a.bit_length()-1,-1,-1):z=self.mul(z,x)^((a>>k)&1)
        return z

def xor(xs):
    z=0
    for x in xs:z^=x
    return z

def binary_rank(xs):
    piv={}
    for x in xs:
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
    return len(piv)

def check_twist(E,q,S,B,b,v):
    infinity=E.Q;bb=E.pow(b,q)
    assert v and E.pow(v,q)==v
    def bar(x):return infinity if x==infinity else E.pow(x,q)
    def M(x):
        if x==infinity:return b
        if x==bb:return infinity
        return b^E.div(v,x^bb)
    assert not (S & {M(bar(x)) for x in S})
    assert not (B & {M(bar(x)) for x in B})

def check16():
    q=16;h=4;K=Field(40,1099511627833)
    g,t,b,v,omega=12281077661,12281077661,477230374444,26385567437,539236333549
    x,y=516268164442,436623168734
    assert K.pow(g,q)==g and K.pow(g,4)!=g
    basis=[K.pow(g,i) for i in range(h)];assert binary_rank(basis)==h
    assert K.pow(t,q)==t and t not in (0,1)
    assert K.pow(b,q*q)==b and b^K.pow(b,q)==t
    assert v and K.pow(v,q)==v
    assert all(K.trace(K.div(v,K.mul(s,r)),h)==0 for s in [t,t^1] for r in [t,t^1])
    assert K.pow(omega,q*q)==omega and omega^K.pow(omega,q)==1
    f=lambda z:K.trace(z,h)
    assert f(y)!=K.pow(b,q) and f(x)==b^K.div(v,f(y)^K.pow(b,q))
    X=[1,x^y,K.mul(omega,x)^K.mul(K.pow(omega,q),y),K.mul(x,y)]
    assert all(K.pow(a,q**10)==a for a in X)
    assert all(any(K.pow(a,q**d)!=a for a in X) for d in [1,2,5])
    Y=[K.pow(a,q**5) for a in X]
    W=[K.mul(X[i],Y[j])^K.mul(X[j],Y[i]) for i in range(4) for j in range(i+1,4)]
    assert all(K.pow(w,q**5)==w for w in W)
    assert binary_rank([K.mul(w,a) for w in W for a in basis])==5*h
    p=[475175297382,26385567436,475175297383,465981275899,1,1]
    assert all(K.pow(a,q)==a for a in p) and any(p)
    assert xor(K.mul(a,w) for a,w in zip(p,W))==0
    assert K.mul(p[0],p[5])^K.mul(p[1],p[4])^K.mul(p[2],p[3])==475175297383
    print('q16 degree-ten place: field, trace strip, exact degree, rank 5 over F16, anisotropic kernel PASS')

def check32():
    q=32;E=Field(10,1033);L=Field(20,1048585);theta=10365;g=693892
    assert L.evalpoly(E.mod,theta)==0 and L.pow(theta,E.Q)==theta
    decode={L.evalpoly(a,theta):a for a in range(E.Q)};assert len(decode)==E.Q
    assert L.pow(g,1025)==1 and L.pow(g,205)!=1 and L.pow(g,25)!=1
    S=set()
    for i in range(205):
        z=L.pow(g,5*i);S.add(decode[z^L.inv(z)])
    assert len(S)==103
    check_twist(E,q,S,{0,E.Q},314,854)
    print('q32 nonsplit dihedral degree 10: 103 image values and branch disjointness PASS')
    S={E.pow(E.pow(x,4)^x,3) for x in range(E.Q)}|{E.Q}
    assert len(S)==87
    check_twist(E,q,S,{0,E.Q},7,566)
    print('q32 affine-group degree 12: 87 image values and branch disjointness PASS')

def check128():
    F=Field(7,131);U=[0,2,65,67];v=54
    assert len(set(U))==4 and U[1]^U[2]==U[3] and 1 not in U and v
    S=[s^1 for s in U]
    assert all(F.trace(F.div(v,F.mul(s,t)),7)==0 for s in S for t in S)
    print('q128 dimension-two trace strip: all 16 trace equations PASS')

if __name__=='__main__':
    check16();check32();check128()
