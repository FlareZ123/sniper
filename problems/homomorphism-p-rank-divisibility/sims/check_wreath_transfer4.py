#!/usr/bin/env python3
"""Diagnostics for triangular profile transfer; exact integer arithmetic.

Checks arbitrary abstract triangular wreath-type maps, their monoid support
lemma, literal (small) nonabelian-base wreath lift counts, and CRT high precision.
The manuscript proves the general theorem; these are finite diagnostics.
"""
from itertools import product
from math import gcd, lcm
import random


def transform(v, rows, r):
    return tuple((v[i]+sum(c*pow(v[j],e,r) for j,c,e in rows[i]))%r
                 for i in range(len(v)))


def multiply(v,w,r): return tuple(a*b%r for a,b in zip(v,w))


def monoid(rows,r):
    one=(1,)*len(rows); seen={one}; todo=[one]
    while todo:
        v=todo.pop()
        for w in [transform(v,rows,r)] + [multiply(v,u,r) for u in seen]:
            if w not in seen: seen.add(w);todo.append(w)
    return seen


def check_support():
    rng=random.Random(4273); tests=0; vectors=0
    for r in (2,3,5,7):
        for d in range(1,6 if r<=3 else 4):
            for k in range(75):
                rows=[[(j,rng.randrange(r),rng.randrange(1,4*r+1)) for j in range(i)] for i in range(d)]
                C=monoid(rows,r)
                es={tuple(pow(a,r-1,r) for a in v) for v in C}
                assert es <= C
                assert all(all(a in (0,1) for a in e) for e in es)
                assert all(any(transform(e,rows,r)[i] for e in es) for i in range(d))
                assert all(transform(v,rows,r) in C for v in C)
                # Independently check the full triangular permutation and r-power period.
                V=list(product(range(r),repeat=d))
                assert len({transform(v,rows,r) for v in V})==len(V)
                for v in rng.sample(V,min(8,len(V))):
                    u=transform(v,rows,r); steps=1
                    while u!=v:
                        u=transform(u,rows,r);steps+=1
                        assert steps<=r**d
                    assert (r**d)%steps==0
                tests+=1; vectors+=len(C)
    return tests,vectors


def check_precision():
    tests=0
    for P in [(2,3),(2,3,5),(2,3,7),(3,5),(2,5,11)]:
        L=lcm(*(r-1 for r in P))
        for order in range(2,80):
            if gcd(order,L)!=1 or any(order%r==0 for r in P): continue
            n=next(n for n in range(1,L+2) if (n*order-1)%L==0)
            for p in P:
                for k in range(1,7):
                    n0=p**(k-1)
                    for S in range(1,order+1):
                        if order%S:continue
                        e=n0*order//S
                        for a in range(4):
                            assert pow(1+p*a,e,p**k)==1
                            for r in P:
                                if r==p: continue
                                assert pow(0,e,r)==0 and pow(1,e,r)==1
                                assert pow(0,n*order//S,r)==0 and pow(1,n*order//S,r)==1
                            tests+=1
    return tests


# Literal cyclic-source map enumeration into regular wreaths. Base S3 is
# nonabelian; its six permutations are multiplied as functions.
def permutations_group():
    from itertools import permutations
    elems=list(permutations(range(3))); index={x:i for i,x in enumerate(elems)}
    table=[[index[tuple(a[b[t]] for t in range(3))] for b in elems] for a in elems]
    return table, index[(0,1,2)]


def cyclic_table(q): return [[(a+b)%q for b in range(q)] for a in range(q)],0


def check_literal_wreath():
    checks=0
    for bt,identity in [permutations_group(),cyclic_table(2),cyclic_table(3)]:
        b=len(bt)
        for q in (2,3):
            for n in (1,2):
                if b**(n*q)*q>40000: continue
                coords=n*q; one=((identity,)*coords,0)
                def mul(x,y):
                    v,s=x; w,t=y
                    return (tuple(bt[v[i]][w[(i//q)*q+(i-s)%q]] for i in range(coords)),(s+t)%q)
                def power(x,m):
                    z=one
                    for _ in range(m): z=mul(z,x)
                    return z
                def hcyc(m):
                    total=0
                    for x in range(b):
                        z=identity
                        for _ in range(m): z=bt[z][x]
                        total+=z==identity
                    return total
                for m in (1,2,3,4,6):
                    actual=[0]*q
                    for v in product(range(b),repeat=coords):
                        for s in range(q):
                            if power((v,s),m)==one: actual[s]+=1
                    for s in range(q):
                        S=q//gcd(q,s)
                        expected=0 if m%S else (b**(S-1)*hcyc(m//S))**(n*q//S)
                        assert actual[s]==expected,(b,q,n,m,s,actual[s],expected)
                        checks+=1
    return checks


if __name__=='__main__':
    print('triangular systems, profile vectors:',check_support())
    print('high-precision cases:',check_precision())
    print('literal wreath fiber counts:',check_literal_wreath())
    print('PASS')
