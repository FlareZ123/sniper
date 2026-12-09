#!/usr/bin/env python3
"""Exact certificate for the binary first-odd additive lift.
Bits encode F_2[T] or F_2[X] coefficients. Stdlib only.
"""
from itertools import combinations
from math import gcd as integer_gcd
def degree(a): return a.bit_length()-1
def mul(a,b):
    c=0
    while b:
        if b&1: c^=a
        a<<=1; b>>=1
    return c
def rem(a,b):
    assert b
    while a and degree(a)>=degree(b): a^=b<<(degree(a)-degree(b))
    return a
def gcd(a,b):
    while b: a,b=b,rem(a,b)
    return a
def quotient(a,b):
    q=0
    while a and degree(a)>=degree(b):
        k=degree(a)-degree(b); q^=1<<k; a^=b<<k
    assert a==0
    return q
def lcm(a,b): return mul(quotient(a,gcd(a,b)),b)
def span(basis):
    s=[0]
    for b in basis: s += [a^b for a in s]
    assert len(set(s))==2**len(basis)
    return s[1:]
def irreducible(p):
    x=2
    for _ in range(degree(p)//2):
        x=rem(mul(x,x),p)
        if gcd(x^2,p)!=1: return False
    return True
def rank(rows):
    piv={}
    for x in rows:
        while x:
            d=degree(x)
            if d in piv: x^=piv[d]
            else: piv[d]=x; break
    return len(piv)
def check(n,p,B,step=1):
    assert degree(p)==2*n+1 and irreducible(p)
    S=span(B); assert len(S)==15 and all(degree(b)<degree(p) for b in S)
    cols={b:[rem(b<<(step*i),p) for i in range(n)] for b in S}
    assert all(rank(cols[b]+cols[c])==2*n for b,c in combinations(S,2))
def components(a):
    return tuple(sum(((a>>(2*i+j))&1)<<i
                     for i in range((degree(a)+2)//2)) for j in (0,1))
def squarevar(a): return mul(a,a) # binary identity a(T^2)=a(T)^2
def conductor(B):
    D,L=1,0
    for b,c in combinations(span(B),2):
        u,v=components(b); w,z=components(c)
        d=mul(u,z)^mul(v,w)
        assert d
        D=lcm(D,d)
        h=max(degree(b),degree(c))-3
        if h>=0:
            L=max(L,h+2*max(degree(v),degree(z))-2*degree(d)+1,
                  h+2*max(degree(u),degree(w))-2*degree(d))
    return D,L
P0=3865
B0=[891,934,220,916]
D=1014528240
FACTORS=[(2,4),(3,5),(7,1),(11,1),(13,1),(19,1),(25,1),(31,1)]
MISSING={63:304005586665808038058895986806831646969,
65:2990618156899630046722631025323318278547,
68:233855224587737372183262643028854207099797,
69:737649012333513757799963530521152829466483}
def main():
    check(5,P0,B0,2)
    assert conductor(B0)==(D,11)
    M=squarevar(D)
    assert degree(M)==58 and gcd(M,P0)==1
    product=1
    for f,e in FACTORS:
        assert irreducible(f)
        for _ in range(e): product=mul(product,f)
    assert product==D and len(set(f for f,e in FACTORS))==len(FACTORS)
    phi=2**degree(M)
    for f,e in FACTORS:
        phi=phi//(2**degree(f))*(2**degree(f)-1)
    G=phi*2**11
    assert phi==34093450395648000 and G==69823386410287104000
    assert (2+(G-1)*(69+1))**2<2**145
    for n,p in MISSING.items():
        f=706^(7017352<<(n-22))
        check(n,p,[1,f,(f<<1)^4,(f<<2)^6])
    # The earlier 56 first-odd moduli cover every odd d from 11 to 121.
    assert [n for n in range(61,72) if
            all((2*n+1)%d for d in range(11,122,2))]==sorted(MISSING)
    print("PASS base 105 ranks; exact D,L,phi; four missing 420 ranks; coverage")
if __name__=="__main__": main()
