#!/usr/bin/env python3
"""Exact polynomial-support and direct small-field checks of interpolation.
No external libraries. Finite tests supplement the all-q proof in the note.
Run with --fields to include full trace-coset maps for q=16,32,64.
"""
from collections import Counter
from math import comb
import argparse

# x^u y^v lambda^j: characteristic-two support as a set.
A={(0,0,0),(-1,2,0),(1,2,1),(1,1,1),(0,2,1),(0,1,1)}
B={(0,0,0),(2,1,0),(1,2,1),(1,1,1),(0,2,1),(0,1,1)}

def mul(A,B):
    out=set()
    for u,v,j in A:
        for a,b,c in B:
            z=(u+a,v+b,j+c)
            if z in out: out.remove(z)
            else: out.add(z)
    return out

def power(A,n):
    out={(0,0,0)}
    while n:
        if n&1: out=mul(out,A)
        A={(2*u,2*v,2*j) for u,v,j in A}
        n//=2
    return out

def bit(s,j):
    return int(j>0 and ((j-1)&s)==0)

def c9(j):
    return int(j%16 in (1,3,5,7))

def digit_hit(s,q,u,v):
    t=(-(u+v*q)*pow(q+2,-1,q*q+1))%(q*q+1)
    T,U=divmod(t,q)
    return bit(s,T+1)*bit(s,U)

def direct_hit(s,q,u,v):
    t=(-(u+v*q)*pow(q+2,-1,q*q+1))%(q*q+1)
    return sum(bit(s,l)*bit(s,(t-q*l)%(q*q+1)) for l in range(q*q+1))%2

def stable_hit(res,u,v):
    if u==v==0:return 0
    d=u-2*v
    ell=next(l for l in range(1,6) if (d+l*(res+2))%5==0)
    n0=(13*(d+2*ell))%16
    de=-1 if ell<=2 else -2 if ell<=4 or 1-2*(d//5)-v>=0 else -3
    return c9(n0+de+1)*c9(-2*n0+ell-v)

def counts(C,hit):
    out=[0]*10
    for u,v,j in C:out[j]+=hit(u,v)
    return out

EXPECTED={1:[0,11,2,0,2,0,2,8,2,0],2:[0,0,5,3,3,3,3,4,0,4],4:[0,0,2,6,5,4,4,6,0,0]}

def polynomial_certificate():
    C=mul(power(A,3),power(B,6))
    assert len(C)==420
    assert all(-39<=u-2*v<=0 and 0<=v<=18 and 0<=j<=9 for u,v,j in C)
    assert {(u,v,j) for u,v,j in C if (u,v)==(0,0)}=={(0,0,0)}
    for q in (16,32,64):
        res=q%5
        assert counts(C,lambda u,v:digit_hit(9,q,u,v))==EXPECTED[res]
        assert counts(C,lambda u,v:direct_hit(9,q,u,v))==EXPECTED[res]
        assert counts(C,lambda u,v:stable_hit(res,u,v))==EXPECTED[res]
        for k in (q*16,q*256):
            assert counts(C,lambda u,v:digit_hit(9,k,u,v))==EXPECTED[res]
        print('q mod 5',res,'counts',EXPECTED[res])
    # Independent replay of A96's exact original three certificates, using a
    # separate two-variable Laurent support (j=0).
    L={(2,1,0),(1,3,0),(0,1,0),(1,1,0),(0,2,0),(1,2,0)}
    LQ={(2-v,1+u,0) for u,v,j in L}
    for q,a,b,nn,ss in ((16,3,3,80,3),(32,7,1,114,23),(64,5,3,114,25)):
        C0=mul(power(L,a),power(LQ,b));s=a+b
        assert len(C0)==nn
        assert sum(digit_hit(s,q,u,v) for u,v,j in C0)%2==1
        assert sum(direct_hit(s,q,u,v) for u,v,j in C0)%2==1
        assert sum(digit_hit(s,16*q,u,v) for u,v,j in C0)==ss
    print('A96 finite coefficients independently reproduced')

# Exact GF(2^n) operations with an independently found irreducible modulus.
def rem(a,b):
    while a and a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
    return a

def gcdpoly(a,b):
    while b:a,b=b,rem(a,b)
    return a

class Field:
    def __init__(self,n,mod=None):
        self.n=n; self.size=1<<n
        if mod is None:
            for i in range(1,1<<n,2):
                self.mod=self.size|i
                if self.irreducible():break
            else:raise ValueError('no irreducible')
        else:
            self.mod=mod
            assert self.irreducible()
    def mul(self,a,b):
        r=0
        while b:
            if b&1:r^=a
            b>>=1;a<<=1
            if a&self.size:a^=self.mod
        return r
    def pow(self,a,k):
        r=1
        while k:
            if k&1:r=self.mul(r,a)
            a=self.mul(a,a);k>>=1
        return r
    def inv(self,a):
        assert a
        return self.pow(a,self.size-2)
    def div(self,a,b):return self.mul(a,self.inv(b))
    def irreducible(self):
        z=2
        for i in range(1,self.n+1):
            z=self.mul(z,z)
            if i<=self.n//2 and gcdpoly(z^2,self.mod)!=1:return False
        return z==2
    def addtrace(self,a,q,m):
        r=0
        for _ in range(m):r^=a;a=self.pow(a,q)
        return r

# Find one primitive element, using exact prime-factor tests.
def factor(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:n//=p
        p+=1
    if n>1:yield n

def primitive(F):
    ds=list(factor(F.size-1))
    return next(g for g in range(2,F.size) if all(F.pow(g,(F.size-1)//p)!=1 for p in ds))

def check_q4(e):
    F=Field(2*e);q=4;m=e//2;Q=q**m
    g=primitive(F);lam=F.pow(g,(F.size-1)//3)
    lams=[0,1,lam,lam^1]
    seen=[set() for _ in lams]
    for x in range(F.size):
        y=F.addtrace(x,q,m);c=F.pow(y,Q)^y
        G1=x^y^c^F.mul(c,F.pow(y,q-1))
        G3=x^y^F.mul(c,F.pow(y^c,q-1))
        for i,l in enumerate(lams):seen[i].add(G1^F.mul(l,G1^G3))
    assert [len(S)==F.size for S in seen]==[m%2==0,m%2==0,False,False]
    print('direct full field q=4 e=',e,'mod',hex(F.mod),'image sizes',[len(S) for S in seen])

def check_m2(q):
    k=q.bit_length()-1; Q=q*q; F=Field(4*k); g=primitive(F)
    mul=F.mul; pwr=F.pow
    # Norm-one group, one representative p for each nonidentity element.
    root=pwr(g,Q-1);x=1;rows=[];zeros=0
    for _ in range(Q):
        x=mul(x,root);p=F.div(x,x^1);r=pwr(p,q)
        B1=r^F.div(r,p)^F.div(p^1,r)
        B3=r^F.div(r^1,p^1)^F.div(p,r^1)
        t=B1^pwr(B1,Q)
        assert t==B3^pwr(B3,Q)
        if not t:zeros+=1;continue
        rows.append((F.div(B1,t),F.inv(t)))
    assert zeros==(4 if k%4==3 else 0)
    print('q=',q,'modulus=',hex(F.mod),'zero output trace count=',zeros)
    if zeros:return
    r0=pwr(g,(F.size-1)//(q-1));l=1;lams=[0]
    for _ in range(q-1):lams.append(l);l=mul(l,r0)
    assert len(set(lams))==q
    expected=EXPECTED[q%5]
    for l in lams:
        seen=set();moment=0
        for P,I in rows:
            w=P^mul(l,I);seen.add(w)
            wq=pwr(w,q)
            moment^=mul(pwr(w,3),pwr(wq,6))
        target=0
        for j,c in enumerate(expected):
            if c&1:target^=pwr(l,j)
        assert moment==target
        assert (len(seen)==Q)==(l==0)
    print('all',q,'coefficients: exact moment and permutation classification PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--fields',action='store_true');args=p.parse_args()
    polynomial_certificate()
    if args.fields:
        for e in (2,4,6,8):check_q4(e)
        for q in (8,16,32,64):check_m2(q)
