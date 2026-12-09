#!/usr/bin/env python3
"""Exact verifier for binary AU(2,r+4) at width 2r, r odd 11..127.

Uses coefficient lists over GF(4), independent of the bitplane witness search.
For each monic modulus P, prove irreducibility by the Frobenius/gcd criterion.
For each nonzero linear Q over GF(4), determine the complete irreducible
factor-degree multiset of 1+QP by repeated distinct-degree gcd stripping.
Check no divisor degree j has both j and deg(1+QP)-j <= (r+1)//2.
The manuscript proves the equivalence with exactly one distinct inverse pair.
"""
from pathlib import Path
import sys

# 0,1,w,w+1, with w^2=w+1. Addition is XOR.
MUL=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
INV=(0,1,3,2)

def trim(a):
    while a and not a[-1]: a.pop()
    return a

def add(a,b):
    c=a.copy() if len(a)>=len(b) else b.copy()
    d=b if len(a)>=len(b) else a
    for i,x in enumerate(d): c[i]^=x
    return trim(c)

def scale(a,c): return trim([MUL[c][x] for x in a])

def divrem(a,b):
    if not b: raise ZeroDivisionError
    a=a.copy(); q=[0]*max(0,len(a)-len(b)+1)
    # Precompute constant multiples of the divisor (no polynomial bitplane code).
    multiples=[scale(b,c) for c in range(4)]
    inverse=INV[b[-1]]
    while len(a)>=len(b):
        c=MUL[inverse][a[-1]]; j=len(a)-len(b);q[j]=c
        for i,v in enumerate(multiples[c]): a[i+j]^=v
        trim(a)
    return trim(q),a

def rem(a,b): return divrem(a,b)[1]

def gcd(a,b):
    while b: a,b=b,rem(a,b)
    return scale(a,INV[a[-1]]) if a else []

def fourth(a,p):
    if not a: return []
    # Every coefficient is fixed by fourth power in GF(4).
    z=[0]*(4*len(a)-3)
    for i,c in enumerate(a): z[4*i]=c
    return rem(z,p)

X=[0,1]

def irreducible(p,r):
    assert len(p)==r+1 and p[-1]==1 and p[0]!=0
    h=X
    for i in range(1,r+1):
        h=fourth(h,p)
        if i<=r//2: assert gcd(add(h,X),p)==[1],(r,i)
    assert h==X,r

def degree_multiset(f):
    """All irreducible factor degrees with multiplicity; no squarefree assumption."""
    n=len(f)-1; h=X; i=0; ds=[]
    while 2*(i+1)<=len(f)-1:
        i+=1;h=fourth(h,f)
        while True:
            g=gcd(add(h,X),f); d=len(g)-1
            if d==0:break
            assert d>0 and d%i==0
            ds += [i]*(d//i)
            f,rr=divrem(f,g); assert not rr
            if len(f)==1:
                assert sum(ds)==n
                return ds
            h=rem(h,f)
    if len(f)>1:ds.append(len(f)-1)
    assert sum(ds)==n
    return ds

def check(r,p0,p1):
    p=[((p0>>i)&1)|(((p1>>i)&1)<<1) for i in range(r+1)]
    assert p0>>r==1 and p1>>r==0
    irreducible(p,r)
    h=(r+1)//2
    for a in range(4):
        for b in range(4):
            if not (a or b):continue
            f=add(add(scale(p,a),[0]+scale(p,b) if b else []),[1])
            ds=degree_multiset(f)
            possible={0}
            for d in ds:possible|={i+d for i in possible}
            lo=len(f)-1-h
            assert not (possible & set(range(lo,h+1))),(r,a,b,ds)

def main():
    src=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('au_odd_ground31_witnesses.txt')
    rows=[tuple(map(int,l.split())) for l in src.read_text().splitlines() if l.strip() and not l.startswith('#')]
    assert [r for r,_,_ in rows]==list(range(11,129,2))
    lo=int(sys.argv[2]) if len(sys.argv)>2 else 11
    hi=int(sys.argv[3]) if len(sys.argv)>3 else 127
    n=0
    for r,p0,p1 in rows:
        if lo<=r<=hi:
            check(r,p0,p1); n+=1
            print(f'PASS r={r}',flush=True)
    print(f'PASS {n} moduli and {15*n} translate exclusions; selected range {lo}..{hi}')
if __name__=='__main__':main()
