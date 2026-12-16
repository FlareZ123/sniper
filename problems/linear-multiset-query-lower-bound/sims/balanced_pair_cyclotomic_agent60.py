#!/usr/bin/env python3
"""Literal histogram, parity-classification, cyclotomic chain and concentration checks."""
from collections import defaultdict
from itertools import product
from math import isqrt
import random


def word_a(a):
    return tuple(x for t in a for x in (t, -t))


def word_b(b):
    assert b[0] == b[-1]
    h = [b[i//2]-b[0] if i%2 == 0 else -b[0] for i in range(2*len(b)-1)]
    return tuple(y-x for x,y in zip(h,h[1:]))


def canonical(w):
    return min(w,w[::-1])


def deck(w):
    p=[0]
    for t in w: p.append(p[-1]+t)
    n=len(w)
    # Signed interval sums, equivalent to binary composition with size known.
    return tuple(tuple(sorted(p[i+s]-p[i] for i in range(n-s+1))) for s in range(1,n+1))


def dh(a,k):
    m=len(a)
    d=(sum(a[m-k:])-sum(a[:k]))//2
    h=sum(x!=y for x,y in zip(a,a[k:]))
    return d,h


def predicted(a,btype=False):
    r=len(a)-int(btype); n=2*r
    out=[]
    for s in range(1,n+1):
        k=s//2
        if s%2:
            d,_=dh(a,k+int(btype))
            out.append((-1,)*(r-k-d)+(1,)*(r-k+d))
        else:
            d,h=dh(a,k)
            out.append((-2,)*((h-d)//2)+(0,)*(n-s+1-h)+(2,)*((h+d)//2))
    return tuple(out)


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return tuple(c)


def signed_chains(m):
    """All strict divisor chains, with alternating digit signs; F constant +1."""
    def rec(k):
        if k==m:
            yield ()
        else:
            for d in range(2,m//k+1):
                if m%(k*d)==0:
                    for tail in rec(k*d): yield (d,)+tail
    result=set(); chains=0
    for ds in rec(1):
        chains+=1
        p=(1,); stride=1
        for i,d in enumerate(ds):
            q=[0]*(1+(d-1)*stride)
            for j in range(d): q[j*stride]=(-1)**(j*(i%2))
            p=mul(p,q); stride*=d
        result.add(p)
    assert len(result)==chains
    return result


def exact_checks():
    formulas=0; fibers=0; full=0; collisions=0
    for r in range(1,13):
        classes=defaultdict(set)
        afib=defaultdict(set); bfib=defaultdict(set)
        for a in product((-1,1), repeat=r):
            w=word_a(a); d=deck(w)
            assert d==predicted(a); formulas+=1
            classes[d].add(canonical(w)); afib[d].add(canonical(w))
        for middle in product((-1,1),repeat=r-1):
            for endpoint in (-1,1):
                b=(endpoint,)+middle+(endpoint,); w=word_b(b); d=deck(w)
                assert d==predicted(b,True); formulas+=1
                classes[d].add(canonical(w)); bfib[d].add(canonical(w))
        assert all(len(v)==1 for v in afib.values())
        assert all(len(v)==1 for v in bfib.values())
        assert all(len(v)<=2 for v in classes.values())
        actual={frozenset(v) for v in classes.values() if len(v)==2}
        expect=set()
        for f in signed_chains(2*r+1):
            b=f[::2];a=f[1::2]
            assert b==b[::-1] and a==a[::-1]
            x,y=canonical(word_a(a)),canonical(word_b(b))
            assert deck(x)==deck(y)
            if x!=y: expect.add(frozenset((x,y)))
        assert actual==expect, (r,actual,expect)
        assert len(actual)==len(signed_chains(2*r+1))-1
        collisions+=len(actual); fibers+=len(classes)
        if r<=7:
            # Unrestricted binary competitors, not just height-2 words.
            for w in product((-1,1),repeat=2*r):
                if sum(w):continue
                d=deck(w); full+=1
                if d in classes: assert canonical(w) in classes[d]
        print('r=',r,'two-orbit fibers=',len(actual))
    print('PASS literal formulas',formulas,'fibers',fibers,'unrestricted balanced competitors',full,'nontrivial cross fibers',collisions)


def block_checks():
    rng=random.Random(6003); checks=0
    for r in (16,31,64,127,256):
        L=2*(r.bit_length()-1); K=(r-2)//L; t=r-2-K*L
        if K==0: continue
        for rep in range(50):
            def block():
                x=[1]*(L//2)+[-1]*(L//2); rng.shuffle(x); return x
            blocks=[block() for _ in range(K)]
            def flatten(bs):return (1,)+tuple(x for b in bs for x in b)+tuple((-1)**i for i in range(t))+(-1,)
            a=flatten(blocks);j=rng.randrange(K);blocks[j]=block();c=flatten(blocks)
            for k in range(1,r):
                d,h=dh(a,k); dc,hc=dh(c,k)
                assert abs(d)<=L+3 and abs(dc)<=L+3
                assert abs(h-hc)<=2*L;checks+=1
    print('PASS block bounded differences',checks)


if __name__=='__main__':
    exact_checks();block_checks()
