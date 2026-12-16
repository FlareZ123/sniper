#!/usr/bin/env python3
"""Independent exact GF(2)[X] verifier for odd width m=2n-7.
Certificate rows m P a (hex coefficient bits); P monic irreducible of degree m,
a irreducible of positive degree <= (m+3)//2. All fifteen nonzero quotients
Q of degree <=3 are excluded by complete factor-degree subset sums.
"""
from pathlib import Path
from sys import argv
from math import comb
from fractions import Fraction as F

# Byte-expansion square, integer long division, Euclidean gcd. This is separate
# from the search's precomputed modular-reduction tables / bit-array arithmetic.
SQ = tuple(sum(((b >> j) & 1) << (2*j) for j in range(8)) for b in range(256))

def deg(f):
    return f.bit_length()-1

def mod(a,b):
    db=deg(b)
    assert b
    while deg(a)>=db:
        a ^= b << (deg(a)-db)
    return a

def divexact(a,b):
    q=0; db=deg(b)
    assert b
    while deg(a)>=db:
        s=deg(a)-db; q ^= 1<<s; a ^= b<<s
    assert a==0
    return q

def gcd(a,b):
    while b: a,b=b,mod(a,b)
    return a

def sq(a):
    out=0; j=0
    while a:
        out |= SQ[a&255]<<j
        a >>= 8; j += 16
    return out

def mul(a,b):
    out=0
    while b:
        if b&1: out ^= a
        a <<= 1; b >>= 1
    return out

def irreducible(f):
    n=deg(f)
    if n<1: return False
    if n==1: return True
    if not f&1: return False
    # Full all-small-degree test, not the search's Rabin prime-divisor shortcut.
    x=2; z=x
    for i in range(1,n+1):
        z=mod(sq(z),f)
        if 2*i<=n and gcd(z^x,f)!=1: return False
    return z==x

def derivative(f):
    out=0
    while f:
        i=(f&-f).bit_length()-1
        f ^= 1<<i
        if i%2: out ^= 1<<(i-1)
    return out

def sqrtpoly(f):
    out=0
    while f:
        i=(f&-f).bit_length()-1
        f ^= 1<<i
        assert i%2==0
        out ^= 1<<(i//2)
    return out

def squarefree(f):
    """Return (squarefree factor, multiplicity) using derivative and gcd.
    In characteristic 2 the residual inseparable part is recursively square-rooted.
    """
    if f==1: return []
    c=gcd(f,derivative(f)); w=divexact(f,c); i=1; out=[]
    while w!=1:
        y=gcd(w,c); z=divexact(w,y)
        if z!=1: out.append((z,i))
        w=y; c=divexact(c,y); i+=1
    if c!=1:
        out.extend((g,2*j) for g,j in squarefree(sqrtpoly(c)))
    return out

def squarefree_degrees(f):
    """Distinct-degree factorization of a squarefree polynomial."""
    out=[]; x=2; z=mod(x,f); i=1
    while f!=1 and 2*i<=deg(f):
        z=mod(sq(z),f)
        g=gcd(f,z^x)
        if g!=1:
            assert deg(g)%i==0
            out.extend([i]*(deg(g)//i)); f=divexact(f,g)
            if f==1: break
            z=mod(z,f)
        i+=1
    if f!=1: out.append(deg(f))
    return out

def degree_multiset(f):
    out=[]
    for g,e in squarefree(f):
        for d in squarefree_degrees(g): out.extend([d]*e)
    assert sum(out)==deg(f)
    return out

def no_balanced(f,h):
    ds=degree_multiset(f)
    bits=1
    for d in ds: bits |= bits<<d
    lo=max(0,deg(f)-h)
    return not any((bits>>j)&1 for j in range(lo,h+1))

def verify(path,lo=27,hi=425):
    rows=[(int(m),int(p,16),int(a,16)) for m,p,a in (line.split() for line in Path(path).read_text().splitlines() if line.strip() and not line.startswith('#'))]
    rows=[(m,p,a) for m,p,a in rows if lo<=m<=hi]
    assert [m for m,p,a in rows]==list(range(lo if lo%2 else lo+1,hi+1,2))
    cnt=0
    for m,p,a in rows:
        h=(m+3)//2
        assert deg(p)==m and irreducible(p),('P',m)
        assert 1<=deg(a)<=h and irreducible(a),('a',m)
        for q in range(1,16):
            f=a^mul(p,q)
            assert f and no_balanced(f,h),(m,q,degree_multiset(f))
            cnt+=1
    print(f'PASS {len(rows)} moduli, {cnt} complete nonzero-translate exclusions [{lo},{hi}]')

if __name__=='__main__':
    path=argv[1] if len(argv)>1 else Path(__file__).with_name('odd5_witnesses.txt')
    lo=int(argv[2]) if len(argv)>2 else 27
    hi=int(argv[3]) if len(argv)>3 else 425
    verify(path,lo,hi)
