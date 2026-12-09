"""Exact finite bridge and binary net diagnostics for the all-fixed-ratio theorem.
Python 3.9+ standard library. Run without -O.
"""
from math import gcd,isqrt,lcm,prod
from fractions import Fraction as F

def primes(n):
    s=bytearray(b"\x01")*(n+1)
    s[:2]=b"\x00\x00"
    for p in range(2,isqrt(n)+1):
        if s[p]:
            s[p*p::p]=b"\x00"*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if s[p]]

def extra(B):
    e=1
    for p in primes(isqrt(B)):
        a=p
        while a*p<=B: a*=p
        e*=a//p
    return e

def reserve_bound(B):
    H=(B-1).bit_length()
    J=2*H+2
    return 6*(1<<(H+J*(J+1)))*extra(B)

def net(B,y):
    H=(B-1).bit_length()
    J=2*H+2
    S=J*(J+1)//2
    v=1<<S
    raw=(v<<H)*(v-1)*prod((1<<i)+1 for i in range(1,J+1))
    h=(y-1).bit_length()-1
    x=v<<h
    for i in range(1,J+1):
        assert x%(1<<i)==0
        z=(x>>i)*((1<<i)+1)
        if z<y*v: x=z
    assert raw%x==0
    assert raw%v==raw%(v-1)==0
    assert 0<y*v-x and (y*v-x)*((1<<J)+1)<=y*v
    return v,x

ROWS=[
 (20000,7,1423,192),
 (40000,8,2243,336),
 (80000,18,2223,272),
 (160000,19,4211,477),
 (320000,20,8001,855),
 (640000,21,15239,1512),
 (1280000,22,29091,2729),
 (2560000,23,55653,4914),
 (5120000,24,106667,8911),
 (10240000,25,204801,16212),
]

def bridge():
    # Earlier exact 1743-term cap9989 witness, grouped CRT identity.
    B0=10000
    ps=[p for p in primes(1427) if p>=457]
    assert len(ps)==138
    assert 4*sum(F(1,p) for p in ps)+F(len(ps),420)<1
    assert 7*max(ps)<=B0
    C=420*prod(ps)
    assert C>2*B0*reserve_bound(2*B0)
    print("bridge",B0,2*B0,"PASS")
    for B0,m,pmin,s in ROWS:
        D=lcm(*range(1,m+1)); u=len(primes(m)); P=B0//m
        assert pmin>m
        pool=[p for p in primes(P) if p>=pmin]
        assert len(pool)>=s
        assert F(u*s,pmin)+F(s,D)<=1
        C=D*pmin**s
        assert C>2*B0*reserve_bound(2*B0)
        print("bridge",B0,2*B0,"PASS")
    assert ROWS[-1][0]*2>=20000000

if __name__=="__main__":
    for B in (2,3,7,30,100,1000):
        for y in range(2,B+1):
            net(B,y)
    print("binary net PASS")
    bridge()
