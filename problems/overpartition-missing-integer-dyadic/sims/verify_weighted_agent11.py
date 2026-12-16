#!/usr/bin/env python3
"""Independent finite diagnostics for the weighted involution proof.

Standard library only. No finite range is assumed in the theorem.
"""
from math import isqrt

def divisors(n):
    for a in range(1, isqrt(n)+1):
        if n % a == 0:
            yield a
            if a*a != n:
                yield n//a

def d(n):
    return sum(1 for _ in divisors(n))

def split(n):
    h = (n & -n).bit_length()-1
    return h, n >> h

def S(n):
    return sum(d(n-u*u) for u in range(1, isqrt(n-1)+1, 2))

def predicted(n):
    h, m = split(n)
    assert h >= 3
    return 2*((d(m)+sum(m//a > (1 << (h-2))*a for a in divisors(m))) % 2)

def F(x,y,z):
    return ((x>0)-(x<0)) if x%2==0 and y%2==1 and z%2==0 and y*(z//2)%4==1 else 0

def check_identity(n):
    triples={(u,a,(n-u*u)//a) for u in range(-isqrt(n-1),isqrt(n-1)+1)
             for a in divisors(n-u*u)}
    def G(t):
        u,a,b=t
        return F(b-2*u,u+a,2*u+2*a-b)
    def H(t):
        u,a,b=t
        return F(a+b,u,a-b)
    R=sum(map(H,triples))
    L=sum(map(G,triples))
    BG=sum(G(t) for t in triples if 2*t[0]+t[1]-t[2]==0)
    BH=sum(H(t) for t in triples if 2*t[0]-t[1]+t[2]==0)
    assert R == S(n)
    assert 2*L == R+2*BG-BH
    assert S(n)%4 == predicted(n)
    for t in triples:
        u,a,b=t
        if 2*u+a-b>0:
            w=(b-u,2*u+a-b,b)
            assert w in triples and 2*w[0]+w[1]-w[2]>0
            assert G(t)==-G(w)
            assert (w[2]-w[0],2*w[0]+w[1]-w[2],w[2])==t
        if 2*u+a-b<0:
            w=(u+a,a,b-2*u-a)
            assert w in triples and 2*w[0]-w[1]+w[2]>0
            assert G(t)==H(w)
            assert (w[0]-w[1],w[1],2*w[0]-w[1]+w[2])==t

if __name__=="__main__":
    for n in range(8,10000,8):
        assert S(n)%4 == predicted(n)
    for n in range(8,513,8):
        check_identity(n)
    for n in range(2,27):
        N=1<<n
        c=sum((-1)**k*d(N-k*k) for k in range(1,isqrt(N-1)+1))
        assert c%4 == (0,1,2,1)[n%4], (n,c)
    print("PASS: 1249 general N, 64 explicit triple identities, 25 dyadic c values")
