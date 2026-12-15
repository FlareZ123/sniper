#!/usr/bin/env python3
"""Exact regression of chord points, squareclass cocycles and residue filters.

Input: REPEAT lines from quartic_triple55.cpp with its keep argument enabled
for threshold 2 (also accepts TRIPLE lines). No floats enter any assertion.
This tests known collisions, not the general number-theoretic proof.
Requires sympy for integer factoring and modular square roots.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb, isqrt, prod
import re
import sys
from sympy import factorint, sqrt_mod


def leg(a, p):
    z = pow(a % p, (p-1)//2, p)
    assert z in (1, p-1), (a, p, z)
    return int(z == p-1)


def norm_g(s, t):
    return s*s+t*t


def norm_h(A, P):
    return A*A-2*P*P


def coords(a,b):
    x,y=sorted((2*a+5,2*b+5),reverse=True)
    return x,y,(x*x+y*y-10)//8,(x*x-y*y)//8,x*x+y*y-5,x*y


def allocation(s,t,p,e,disc):
    # The chosen prime ideal is evaluation at a fixed root of disc mod p.
    root=int(sqrt_mod(disc,p)); modulus=p
    for _ in range(1,e):
        root += modulus * (-(root*root-disc)//modulus * pow(2*root,-1,p) % p)
        modulus *= p
        assert (root*root-disc)%modulus == 0
    v=(s+t*root)%modulus
    if not v: return e
    k=0
    while v%p==0:
        k+=1;v//=p
    assert k<=e
    return k


def same_squareclass(a,b):
    z=F(a,b)
    return z>0 and isqrt(z.numerator)**2==z.numerator and isqrt(z.denominator)**2==z.denominator


def qdiv(x,p):
    return x.numerator%p==0 and x.denominator%p!=0


def check(D,pairs):
    M=12*D+1;L=32*M-25
    fm={int(p):int(e) for p,e in factorint(M).items()}
    fl={int(p):int(e) for p,e in factorint(L).items()}
    assert prod(p**e for p,e in fm.items())==M
    assert prod(p**e for p,e in fl.items())==L
    P=[p for p in fm if p!=5 and p%4==1]
    Q=[q for q in fl if q!=5 and q%8 in (1,7)]
    I=[p for p in P if fm[p]%2 or not leg(5,p)]
    J=[q for q in Q if fl[q]%2 or not leg(5,q)]
    inert_g=[p for p in fm if p!=5 and p%4==3]
    inert_h=[q for q in fl if q!=5 and q%8 in (3,5)]
    data=[]
    for a,b in pairs:
        assert comb(a+4,4)+comb(b+4,4)==D
        x,y,s,t,A,B=coords(a,b)
        assert norm_g(s,t)==M and norm_h(A,B)==L
        g={p:allocation(s,t,p,fm[p],-1) for p in P}
        h={q:allocation(A,B,q,fl[q],2) for q in Q}
        for p in P:
            if leg(5,p): assert g[p] in (0,fm[p])
        for q in Q:
            if leg(5,q): assert h[q] in (0,fl[q])
        data.append((x,y,s,t,A,B,g,h))
    counts=[0]*7
    for i,j in combinations(data,2):
        x,y,s,t,A,B,g,h=i; z,w,S,T,C,D0,G,H=j
        U,V=y*y-5,w*w-5; d=x*x-z*z
        r0=F(z*U-x*V,d)
        Xp=F(d*d+(U-V)**2,(x-z)**2)
        assert (2*r0*Xp)**2==Xp*(Xp*Xp-20*Xp+128*M)
        a,b=x+y,z+w; u,v=2*(A+B),2*(C+D0)
        r1=F(a*v-b*u,b*b-a*a)
        X=F((u-v)**2-2*(a*a-b*b)**2,4*(a-b)**2)
        assert (r1*X)**2==X*(X*X+10*X-L)
        dg=2*norm_g(s-S,t-T);dh=2*norm_h(A-C,B-D0)
        assert same_squareclass(Xp,dg) and same_squareclass(X,dh)
        gg={p:(g[p]+G[p])%2 for p in I}
        hh={q:(h[q]+H[q])%2 for q in J}
        cg=2**((t+T)%2)*prod(p**gg[p] for p in I)
        ch=prod(q**hh[q] for q in J)
        assert same_squareclass(dg,2*M*cg)
        assert same_squareclass(dh,-L*ch)
        counts[0]+=1
        for q in Q:
            assert sum(leg(p,q)*gg[p] for p in I)%2==0
            counts[1]+=1
            if q not in J: counts[2]+=1
        for p in P:
            assert sum(leg(q,p)*hh[q] for q in J)%2==0
            counts[3]+=1
            if p not in I: counts[4]+=1
        for q in inert_h:
            bit=int((x%q==0)!=(z%q==0))
            assert bit==((t+T+sum(leg(p,q)*gg[p] for p in I))%2)
            assert bit==int(qdiv(r0,q));counts[5]+=1
        for p in inert_g:
            bit=int((a%p==0)!=(b%p==0))
            assert bit==sum(leg(q,p)*hh[q] for q in J)%2
            assert bit==int(qdiv(r1,p));counts[6]+=1
    return counts


def main():
    total=[0]*7;n=0
    for line in sys.stdin:
        m=re.match(r'(?:REPEAT|TRIPLE) (\d+) multiplicity (\d+) pairs(.*)',line)
        if m is None: continue
        D,k=map(int,m.group(1,2));pairs=[tuple(map(int,p)) for p in re.findall(r'\((\d+),(\d+)\)',m.group(3))]
        assert len(pairs)==k
        c=check(D,pairs)
        total=[a+b for a,b in zip(total,c)];n+=1
    assert n>0
    print('PASS levels:',n,'chords / real split tests / extra real split tests / Gaussian split tests / extra Gaussian split tests / real inert / Gaussian inert:',total)


if __name__=='__main__':main()
