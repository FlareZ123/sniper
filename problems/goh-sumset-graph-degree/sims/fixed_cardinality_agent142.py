#!/usr/bin/env python3
"""Finite diagnostics for the strengthened sharp formulas."""
from itertools import product
from math import gcd

def data(B,C,p=None):
    if p is None: add=lambda x,y:x+y
    else: add=lambda x,y:(x+y)%p
    A=B|C
    S={add(x,y) for x in A for y in B}
    return len(S),min(sum(x!=y and add(x,y) not in S for y in C) for x in C)

def iz(b,c,d): return min(3*b+c-2,2*b+c+d-2)
def az(b,c):
    return min(h*(1+(c+h-1)//h) for h in range(b,2*b))

def cyclic(b,c):
    h=min(range(b,2*b),key=lambda h:h*(1+(c+h-1)//h))
    y=(c+h-1)//h
    Q=4*y+5
    p=h*Q
    B={i*Q for i in range(b)}
    sizes=[h-b+1]*y
    remain=c-sum(sizes)
    assert remain>=0
    for i in range(y):
        extra=min(remain,h-sizes[i]); sizes[i]+=extra; remain-=extra
    assert remain==0
    C={y+1+i+j*Q for i,s in enumerate(sizes) for j in range(s)}
    assert len(B)==b and len(C)==c and not B&C
    return B,C,p

def norm(B,C):
    m=min(B|C)
    g=0
    for x in B|C: g=gcd(g,x-m)
    return {(x-m)//g for x in B},{(x-m)//g for x in C}

def check():
    n=0
    for v in product(range(3),repeat=11):
        B={i for i,x in enumerate(v) if x==1}
        C={i for i,x in enumerate(v) if x==2}
        if not B or not C: continue
        b,c=len(B),len(C)
        M,d=data(B,C)
        B1,C1=norm(B,C); L=max(B1|C1)
        assert d<=L+1-b-c+1
        if d:
            assert M>=iz(b,c,d),(B,C,M,d)
            if M==min(3*b+d-1,2*b+2*d-1):
                assert c==d+1
                if b>d:
                    if 0 not in B1: B1,C1={L-x for x in B1},{L-x for x in C1}
                    assert B1==set(range(b))
                    assert C1==set(range(b+d-1,b+2*d))
        n+=1
    for b in range(1,21):
        for c in range(2,31):
            B,C,p=cyclic(b,c)
            assert data(B,C,p)==(az(b,c),c-1)
            for d in range(1,c):
                if d<=b:
                    B=set(range(b)); C=set(range(b+d-1,b+d+c-1))
                    assert data(B,C)==(iz(b,c,d),d)
    k=0
    for p in range(2,11):
        for v in product(range(3),repeat=p):
            B={i for i,x in enumerate(v) if x==1}
            C={i for i,x in enumerate(v) if x==2}
            if not B or not C: continue
            M,d=data(B,C,p); b,c=len(B),len(C)
            if d: assert M>=az(b,c),(p,B,C,M,d)
            if b+c<=6: assert b*d<=M
            k+=1
    assert data({0,3,6},{1,4,7,10},12)==(8,3)
    print(f"PASS: {n} integer colorings, {k} cyclic colorings, exact fixed-size constructions and normalized equality.")
if __name__=="__main__": check()
