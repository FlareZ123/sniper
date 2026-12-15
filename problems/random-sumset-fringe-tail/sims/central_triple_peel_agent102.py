#!/usr/bin/env python3
"""Literal tests of triple peeling. Proof is geometric, not this sample."""
from itertools import product, combinations
from random import Random

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
def sumset(A,B): return {add(a,b) for a in A for b in B}
def sym(r,eps,d): return set(r)|{neg(a) for a in r}|({(0,)*d} if eps else set())
def deficit(A,p,eps): return p*(p+eps)-(len(sumset(A,A))-1)//2 if A else 0

def check(B,r,eps,h):
    p=(len(B)-eps)//2; t=p-h
    A={a+(0,) for a in B}|set(r)|{neg(a) for a in r}
    assert len(A)==len(B)+6 and all(a[-1]>0 for a in r)
    assert deficit(A,p+3,eps)-deficit(B,p,eps)<=4*t+8
    D=sumset(A,A);old=sumset({a+(0,) for a in B},{a+(0,) for a in B})
    assert len(D-old)//2 >= len(B)+4*h+2*eps+1

rng=Random(1020316);tests=0
for h in range(1,5):
    pool=[v for v in product(range(-1,2),repeat=h) if v>(0,)*h]
    basis=[tuple(int(i==j) for j in range(h)) for i in range(h)]
    for eps in (0,1):
        for trial in range(1000):
            b=set(basis)|set(rng.sample(pool,rng.randrange(min(10,len(pool))+1)))
            B=sym(b,eps,h)
            hs=rng.choice([(1,1,1),(1,1,2),(1,2,2),(1,2,3),(1,2,4)])
            r=[]
            for k in hs:
                while True:
                    v=tuple(rng.randint(-2,2) for _ in range(h))+(k,)
                    if v not in r:r.append(v);break
            check(B,r,eps,h);tests+=1
# All symmetric centered subsets of [-1,1]^2 spanning the coordinate axes,
# and all noncollinear/equal-height triples drawn from a 3x3 offset grid.
pool=[v for v in product(range(-1,2),repeat=2) if v>(0,0)]
for m in range(1<<len(pool)):
    b={(1,0),(0,1)}|{v for i,v in enumerate(pool) if m>>i&1}
    for eps in (0,1):
        B=sym(b,eps,2)
        for r in combinations([v+(1,) for v in product(range(-1,2),repeat=2)],3):
            check(B,r,eps,2);tests+=1
print('PASS triple peeling literal cases',tests)
