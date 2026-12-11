#!/usr/bin/env python3
"""Independent exact replay for the complementary-cluster cycle construction.
No random search is needed for tilability; the random instances below are tests of the proof.
"""
from collections import Counter, deque
from itertools import combinations, product
from math import gcd
from random import Random
import sys

Z=(0,0)
I=(0,1)
P2=(1,1)

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[0],-a[1])
def sub(a,b):return add(a,neg(b))
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(n,a):return (n*a[0],n*a[1])
def rot(a,j):return (a,(-a[1],a[0]),neg(a),(a[1],-a[0]))[j%4]
def norm(a):return a[0]*a[0]+a[1]*a[1]
def divexact(a,b):
    n=norm(b); c=mul(a,(b[0],-b[1])); assert n>0
    return (c[0]//n,c[1]//n) if c[0]%n==c[1]%n==0 else None

def val2(a):
    assert a!=Z
    n=0
    while (b:=divexact(a,P2)) is not None:a=b;n+=1
    return n

def egcd(a,b):
    if b==0:return (abs(a),1 if a>=0 else -1,0)
    g,u,v=egcd(b,a%b);return (g,v,u-(a//b)*v)

class Quotient:
    def __init__(self,g):
        x,y=g; c,u,v=egcd(y,x); assert c>0
        self.a=norm(g)//c;self.b=(u*x-v*y)%self.a;self.c=c
        self.n=self.a*c
        assert self.label(g)==self.label(rot(g,1))==0
    def label(self,z):
        x,y=z;q,r=divmod(y,self.c);return (x-q*self.b)%self.a+self.a*r
    def rep(self,k):return (k%self.a,k//self.a)
    def plus(self,k,z):return self.label(add(self.rep(k),z))

# For pi=2+i, i=-2; for pi=2-i, i=2 modulo pi.
def color(z,sgn):return (z[0]-2*sgn*z[1])%5

def cycles(G,d,eps):
    seen=set(); result=[]
    if eps==0:
        for g in range(G.n):
            if g in seen:continue
            row=[]; h=g
            while h not in row:
                row.append(h); h=G.plus(h,d)
            assert h==g and len(row)%2==0 and not (set(row)&seen)
            for i in range(0,len(row),2):result.append((row[i:i+2],[0,2]))
            seen.update(row)
    else:
        H={0}; Q=deque([0]); id_=rot(d,1)
        while Q:
            h=Q.popleft()
            for z in (d,id_):
                k=G.plus(h,z)
                if k not in H:H.add(k);Q.append(k)
        H2={G.label(scale(2,G.rep(h))) for h in H}
        assert len(H)==4*len(H2)
        for g in range(G.n):
            if g in seen:continue
            for b in sorted(H2):
                h=G.plus(g,G.rep(b));square=[h,G.plus(h,d),G.plus(h,add(d,id_)),G.plus(h,id_)]
                assert len(set(square))==4 and not (set(square)&seen)
                result.append((square,[0,1,2,3]));seen.update(square)
    assert len(seen)==G.n
    return result

def tile(gamma,d,B0,C0,sgn):
    """B0 and C0 normalized inside gamma R, A=gamma B0 U (d+gamma C0)."""
    pi=(2,sgn);bc={color(z,sgn) for z in B0};cc={color(z,sgn) for z in C0}
    assert len(bc)==len(B0) and len(cc)==len(C0) and len(B0)+len(C0)==5
    dc=set(range(5))-bc; eps=0
    if len(cc)==2:
        u,v=sorted(cc);x,y=sorted(dc);ratio=(y-x)*pow(v-u,-1,5)%5
        eps=int(ratio in (2,3))
    assert val2(gamma)>=val2(d)+(2 if eps else 1)
    c=mul(gamma,((sum(cc)*pow(len(cc),-1,5))%5,0))
    s=mul(gamma,((sum(dc)*pow(len(dc),-1,5))%5,0))
    B=[mul(gamma,z) for z in B0];C=[mul(gamma,z) for z in C0]
    A=B+[add(d,z) for z in C]
    G=Quotient(gamma);T=Quotient(mul(gamma,pi));used=Counter(); ntiles=0
    for verts,js in cycles(G,d,eps):
        t=G.rep(verts[0]); first=t
        for k,j in enumerate(js):
            assert G.label(t)==verts[k]
            cells=[T.label(add(t,rot(z,j))) for z in A]
            assert len(set(cells))==5
            used.update(cells);ntiles+=1
            t=add(add(t,rot(add(d,c),j)),neg(rot(s,js[(k+1)%len(js)])))
        assert T.label(t)==T.label(first)
    assert ntiles==G.n and sorted(used.items())==[(k,1) for k in range(T.n)]
    return eps,T.n

if __name__=='__main__':
    rng=Random(84); hist=Counter(); count=0;cells=0
    # Exhaust all 3+2 and 4+1 normalized scalar residues and both primes,
    # for representative even-order and square-cycle separation quotients.
    for r in (3,4):
        for B in combinations(range(5),r):
            for C in combinations(range(5),5-r):
                for s in (-1,1):
                    for g,d in [((2,0),(1,0)),((2,2),(1,2)),((10,0),(1,0)),((6,2),(3,0)),((20,0),(2,0))]:
                        b=[(v,0) for v in B];c=[(v,0) for v in C]
                        e,n=tile(g,d,b,c,s);hist[r,e]+=1;count+=1;cells+=n
    # Include the weaker +1 parity case whenever the complement ratio is +/-1.
    for _ in range(2000):
        r=rng.choice((3,4));sgn=rng.choice((-1,1));d=Z
        while d==Z:d=(rng.randint(-15,15),rng.randint(-15,15))
        v=val2(d); gap=rng.choice((1,2,3));g0=(rng.choice((1,3,5,-3)),rng.choice((0,2,-2)))
        g=mul(g0,(1,0))
        for __ in range(v+gap):g=mul(g,P2)
        if norm(g)>1000:continue
        def group(k):
            out=[];colors=set()
            while len(out)<k:
                z=(rng.randint(-25,25),rng.randint(-25,25));x=color(z,sgn)
                if x not in colors:colors.add(x);out.append(z)
            return out
        B,C=group(r),group(5-r)
        bc={color(z,sgn) for z in B};cc=sorted(color(z,sgn) for z in C);dc=sorted(set(range(5))-bc)
        eps=int(len(cc)==2 and ((dc[1]-dc[0])*pow(cc[1]-cc[0],-1,5)%5) in (2,3))
        if gap==1 and eps:continue
        e,n=tile(g,d,B,C,sgn);hist[r,e]+=1;count+=1;cells+=n
    print('PASS',count,'literal quotient covers;',cells,'cells;',dict(sorted(hist.items())))
