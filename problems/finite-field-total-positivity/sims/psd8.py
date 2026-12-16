#!/usr/bin/env python3
"""Independent exact PSD5(3) tests, both square classes, odd prime powers.
Construct finite fields by finding a monic irreducible polynomial via trial division.
No external libraries. Direct determinant tests, independent Legendre moments,
then recurrence and unified formula. Default suite reaches q=343.
"""
from itertools import product
import argparse


def digits(a, p, k):
    z=[]
    for _ in range(k):
        z.append(a%p); a//=p
    return z


def divides(f,g,p):
    h=f[:]; d=len(g)-1
    for i in range(len(h)-1,d-1,-1):
        c=h[i]
        if c:
            for j in range(d+1):
                h[i-d+j]=(h[i-d+j]-c*g[j])%p
    return not any(h)


def irreducible(p,k):
    if k==1:return [0,1]
    divisors=[digits(a,p,d)+[1] for d in range(1,k//2+1)
              for a in range(p**d)]
    for a in range(1,p**k):
        f=digits(a,p,k)+[1]
        if f[0] and not any(divides(f,g,p) for g in divisors):return f
    raise AssertionError('no irreducible polynomial')


class Field:
    def __init__(self,p,k):
        q=p**k; f=irreducible(p,k)
        self.p=p;self.q=q;self.f=f
        ds=[digits(a,p,k) for a in range(q)]
        powers=[p**i for i in range(k)]
        def encode(t):return sum(x*y for x,y in zip(t,powers))
        def add(a,b):return encode([(x+y)%p for x,y in zip(ds[a],ds[b])])
        def mul(a,b):
            c=[0]*(2*k-1)
            for i,x in enumerate(ds[a]):
                for j,y in enumerate(ds[b]): c[i+j]=(c[i+j]+x*y)%p
            for i in range(2*k-2,k-1,-1):
                for j in range(k):c[i-k+j]=(c[i-k+j]-c[i]*f[j])%p
            return encode(c[:k])
        self.add=[[add(a,b) for b in range(q)] for a in range(q)]
        self.mul=[[mul(a,b) for b in range(q)] for a in range(q)]
        self.neg=[encode([(-x)%p for x in ds[a]]) for a in range(q)]
        self.sub=[[self.add[a][self.neg[b]] for b in range(q)] for a in range(q)]
        self.chi=[-1]*q; self.chi[0]=0
        for a in range(1,q):self.chi[self.mul[a][a]]=1
        assert self.chi.count(1)==(q-1)//2
        for a in range(1,q):assert 1 in self.mul[a]


def legendre(F):
    q=F.q;mul=F.mul;sub=F.sub;chi=F.chi
    aa=[mul[x][sub[x][1]] for x in range(q)]
    a=[-sum(chi[mul[aa[x]][sub[x][r]]] for x in range(q)) for r in range(q)]
    assert sum(v*v for v in a)==q*q-2*q-1
    assert a[0]*a[0]==a[1]*a[1]==1
    plus=2*sum(a[r]**2-q for r in range(2,q) if chi[r]==1)
    minus=2*sum(a[r]**2-q for r in range(2,q) if chi[r]==-1)
    assert plus+minus==-6
    return -4-plus,plus,minus


def expected(q,u):
    if q%4==1:
        a=(q**3+3*q*q-3*q+1)//2
        b=(q**3+7*q*q-7*q+3)//4
        c,rem=divmod(q**3+16*q*q-24*q+25-u,16);assert not rem
        return a,a,b,c
    c,rem=divmod(q**3+4*q*q+24*q+37-u,16);assert not rem
    return 1,1,(q+3)//2,c


def direct(F,d):
    q=F.q;mul=F.mul;sub=F.sub;add=F.add;chi=F.chi;neg=F.neg
    a,b,c=[int(i<d) for i in range(3)]
    sq=[mul[x][x] for x in range(q)]
    X=[x for x in range(q) if chi[sub[a*b][sq[x]]] >= 0]
    Y=[y for y in range(q) if chi[sub[a*c][sq[y]]] >= 0]
    Z=[z for z in range(q) if chi[sub[b*c][sq[z]]] >= 0]
    # det=a*b*c-a*z^2-b*y^2-c*x^2+2*x*y*z
    zz=[mul[a][sq[z]] for z in Z]
    count=0
    for x in X:
        base=sub[a*b*c][mul[c][sq[x]]]
        for y in Y:
            bb=sub[base][mul[b][sq[y]]]
            xy=mul[x][y];xy=add[xy][xy]
            zzprod=mul[xy];bbsub=sub[bb]
            count+=sum(chi[add[bbsub[v]][zzprod[z]]] >= 0 for z,v in zip(Z,zz))
    return count


def total(q,ns):
    s=(q-1)//2
    return ns[0]+3*s*ns[1]+3*s*s*ns[2]+s**3*ns[3]


def run(cases):
    for p,maxk in cases:
        u0=2; up=None; prev=2;cur=None
        for k in range(1,maxk+1):
            F=Field(p,k);q=F.q
            u,plus,minus=legendre(F)
            if k==1:up=u;cur=u
            else:
                prev,cur=cur,up*cur-p**3*prev
                assert u==cur,(p,k,u,cur)
            assert u*u<=4*q**3
            ns=expected(q,u)
            checked=tuple(direct(F,d) for d in range(4))
            assert checked==ns,(p,k,checked,ns)
            P=total(q,ns)
            B=(q**6+37*q**5+147*q**4-80*q**3+29*q*q-21*q+15 if q%4==1
               else q**6+q**5+15*q**4+24*q**3+5*q*q+39*q+43)
            assert 128*P==B-(q-1)**3*u
            print(f'p={p:2d} k={k} q={q:4d} u={u:7d} N={ns} P={P} PASS',flush=True)

if __name__=='__main__':
    run([(3,5),(5,3),(7,3),(11,2),(13,2),(17,2),(19,1),(23,1),(29,1),(31,1),(37,1),(41,1),(43,1),(47,1)])
