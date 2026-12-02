#!/usr/bin/env python3
"""Exact diagnostic for the rank-five twisted orbit obstruction."""
def mul(a,b):
    c=0
    while b:
        if b&1: c^=a
        b>>=1; a<<=1
        if a&32: a^=37
    return c
def trace(a):
    s=0
    for _ in range(5): s^=a; a=mul(a,a)
    assert s in (0,1)
    return s
def lin(cols,x):
    r=0
    for i,c in enumerate(cols):
        if x>>i&1: r^=c
    return r
pi=(1,2,4,14,23)
X=tuple(x for x in range(32) if trace(x)==0)
assert len(X)==16 and len({lin(pi,x) for x in range(32)})==32
def signatures(w):
    result=set()
    for c in range(1,32):
        vals=tuple(mul(w,lin(pi,mul(c,x)))>>1 for x in X)
        if len(set(vals))==16: result.add(vals)
    return result
S={w:signatures(w) for w in range(1,32)}
assert all(len(s)==16 for s in S.values())
assert not S[1]&S[2]
assert tuple(x>>1 for x in X) not in S[1]
def frob(x,j):
    for _ in range(j): x=mul(x,x)
    return x
assert not any(all(lin(pi,x)==mul(a,frob(x,j)) for x in range(32))
               for a in range(1,32) for j in range(5))
print("PASS: 31 quotient families of size 16; w=1,2 disjoint; published psi incompatible; nonsemilinear twist")
