#!/usr/bin/env python3
"""Literal group-law checks for balanced dihedral charts.

The source D_{2^(e+1)} is presented by r^(2^e)=s^2=1, s*r*s=r^-1.
We enumerate actual pairs in each target component and tally projected
characters; no index-two-kernel counting formula is used in enumeration.
"""
from collections import Counter
from itertools import product
from math import prod


def mul_d(x, y, N):
    u, t = x
    v, z = y
    return ((u + (-v if t else v)) % N, t ^ z)


def inv_d(x, N):
    u,t=x
    return ((u if t else -u) % N,t)


def mul_u(x,y,N):
    a,b,t=x
    c,d,z=y
    if t:
        c,d=d,c
    return ((a+c)%N,(b+d)%N,t^z)


def inv_u(x,N):
    a,b,t=x
    return ((-b)%N,(-a)%N,t) if t else ((-a)%N,(-b)%N,t)


def power(x,k,mul,one):
    y=one
    while k:
        if k&1:
            y=mul(y,x)
        x=mul(x,x)
        k//=2
    return y


def count_pairs(e,elts,mul,inv,one,projection):
    rs=[x for x in elts if power(x,1<<e,mul,one)==one]
    ss=[y for y in elts if mul(y,y)==one]
    out=Counter()
    for r in rs:
        ri=inv(r)
        for s in ss:
            if mul(mul(s,r),s)==ri:
                out[projection(r,s)]+=1
    return out


def dihedral(e,n):
    N=1<<n
    return count_pairs(e,list(product(range(N),range(2))),
                       lambda x,y:mul_d(x,y,N),lambda x:inv_d(x,N),(0,0),
                       lambda r,s:((r[1],s[1]),(r[0]%2,s[0]%2)))


def permutation(e,j):
    N=1<<j
    return count_pairs(e,list(product(range(N),range(N),range(2))),
                       lambda x,y:mul_u(x,y,N),lambda x:inv_u(x,N),(0,0,0),
                       lambda r,s:(r[2],s[2]))


def tau(e,f):
    return e if f==(0,1) else 1


def run():
    chars=list(product(range(2),repeat=2))
    zero=(0,0)
    gates=weights=regular=0
    for e in range(1,8):
        u=permutation(e,1)
        for f in chars:
            expected=16 if f==zero else (4 if f==(0,1) or e==1 else 8)
            assert u[f]==expected,(e,f,u[f],expected)
            regular+=1
        m=e-1
        B=4*e-2
        for g in (e,e+1):
            c=dihedral(e,g+1)
            for f,b in product(chars,repeat=2):
                exp=4 if f==b==zero else (1<<(g+tau(e,f))) if f!=zero and b in (zero,f) else 0
                assert c[(f,b)]==exp,(e,g,f,b,c[(f,b)],exp)
                gates+=1
            if g==e:
                for f in chars:
                    assert c[(f,zero)]*u[f]**m==1<<B
                    if f!=zero:
                        assert c[(f,f)]*u[f]**m==1<<B
        for n in (e,e+1,e+2):
            c=dihedral(e,n)
            for f in chars:
                actual=sum(c[(f,b)] for b in chars)
                expected=4 if f==zero else 1<<(n+tau(e,f))
                assert actual==expected,(e,n,f,actual,expected)
                balanced=actual*u[f]**m
                assert balanced==1<<(B if f==zero else B+n-e)
                weights+=1
        # All local homomorphism fibres independent after fixing anchor and bit.
        for d in range(0,7):
            ns=[e+2*(1<<i) for i in range(d)]
            total=sum(prod((1<<(2*B)) if f==zero else ((1<<(2*B))+(1<<(2*B+n-e))) for n in ns) for f in chars)
            assert total==1<<(2*B*d+2*(1<<d)),(e,d)
    print(f'PASS: {gates} literal gate fibres, {weights} literal weight fibres, {regular} literal permutation fibres; 49 global carry identities.')

if __name__=='__main__':
    run()
