#!/usr/bin/env python3
"""Independent Q6.2 arithmetic replay, alternate irreducible bases.
Trial division by every monic binary polynomial through half the degree.
Shift-and-reduce multiplication, independent of the candidate's pmul/pmod pair.
"""
def rem(a, b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def irreducible(p, m):
    return all(rem(p, d) for k in range(1, m//2+1)
               for d in range(1<<k, 1<<(k+1)))

def mul(a,b,p,m):
    c=0
    for _ in range(m):
        if b&1: c ^= a
        b >>= 1
        a <<= 1
        if a >> m: a ^= p
    return c

def power(a,k,p,m):
    r=1
    while k:
        if k&1: r=mul(r,a,p,m)
        a=mul(a,a,p,m)
        k//=2
    return r

def tr(a,e,p):
    m=2*e; t=0
    for _ in range(e):
        t ^= a
        a=power(a,4,p,m)
    return t

def f(a,e,p):
    m=2*e
    return mul(a,tr(a,e,p),p,m)^power(a,5,p,m)^power(a,8,p,m)

def source(x,e,p):
    m=2*e
    A=tr(x,e,p); B=0; y=x
    for _ in range(e-1):
        B ^= y
        y=power(y,4,p,m)
    C=power(x^power(x,4,p,m),4**(e-2),p,m)
    return mul(A,B,p,m)^mul(C,B,p,m)^mul(A,A,p,m)

for e,excluded in [(3,67),(5,1033),(7,16417)]:
    m=2*e
    # Deterministic choose next available basis, not the proof's basis.
    p=next(p for p in range((1<<m)|1,1<<(m+1),2) if p!=excluded and irreducible(p,m))
    seen={}; collision=None
    for x in range(1<<m):
        y=f(x,e,p)
        assert source(x,e,p)==f(power(x,4**(e-2),p,m),e,p)
        if y in seen and collision is None: collision=(seen[y],x,y)
        seen[y]=x
    assert (collision is None)==(e==3)
    if collision:
        a,b,y=collision
        assert a!=b and f(a,e,p)==f(b,e,p)==y
    print('e',e,'alternate modulus',p,'image size',len(seen),'first collision',collision)
print('Independent Q6.2 finite replay PASS')
