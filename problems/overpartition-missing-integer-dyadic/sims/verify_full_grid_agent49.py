#!/usr/bin/env python3
"""Exact scalar and finite-rank checks of the full 3/5 strip reduction.

All arbitrary exponent assertions are proved in the accompanying note;
this tests the formulas against direct independent cumulative products.
"""
from itertools import product
from random import Random
from math import prod


def A(s, k):
    return 0 if k < 0 else (1 if k == 0 else (s-1)*s**(k-1))


def weighted_direct(B,c,i,j,H,eps,delta):
    return sum(3**b*H*A(eps,b-i)*(
        2*sum(5**v*A(delta,v-j) for v in range(c+1))
        +5**(c+1)*A(delta,c+1-j)) for b in range(B,B+7,2)) % 8


def weighted_boundary(B,c,i,j,H,eps,delta):
    S = {B,B+2,B+4,B+6}; L = {B,B+1,B+4,B+5}
    if j <= c:
        return 2*H*(i in S)*(delta == 1) % 8
    if j == c+1:
        return (3**B*5**(c+1)*H*(i in S)
                +2*H*(i in L)*(eps == -1)) % 8
    return 0


def lam(e): return (-1)**(e%2)
def tau(e): return (e*(e+1)//2)%2


def direct_genus(B,c,i,j,N,w,layers):
    # Each layer is a list of first-occurrence valuations of distinct primes.
    # We compute cumulative genus Euler products as integers, not modulo 8.
    def U(b,v):
        if b<i or v<j: return 0
        return 2**(w-1)*N*prod(1+2*e for (a,d),es in layers.items()
                              if a<=b-i and d<=v-j for e in es)
    def F(b,v):
        return U(b,v)-U(b-1,v)-U(b,v-1)+U(b-1,v-1)
    return sum(2*sum(F(b,v) for v in range(c+1))+F(b,c+1)
               for b in range(B,B+7,2)) % 8


def reduced_genus(B,c,i,j,N,w,layers):
    S = {B,B+2,B+4,B+6}
    if j>c+1 or w>=4: return 0
    v=c+1-j
    def O(a,d): return sum(layers.get((a,d),())) % 2
    def T(a,d): return sum(tau(e) for e in layers.get((a,d),())) % 2
    def C(a,d): return sum(O(x,y) for x in range(a+1) for y in range(d+1))%2
    if w==3: return 4*N*(j==c+1 and i in S)%8
    if w==2:
        if j<=c:
            return 4*N*((i in S)+sum(O(b-i,v) for b in S if b>=i))%8
        return (2*N*lam(O(0,0))*(i in S)+4*N*sum(O(b-i,0) for b in S if b>i))%8
    z=0
    for b in S:
        u=b-i
        if u<0: continue
        z+=4*T(u,v)
        if v==0:
            if u==0: z+=lam(O(0,0))
            else: z+=lam(C(u-1,0))*(lam(O(u,0))-1)
        elif u==0:
            z+=2*lam(C(0,v-1))*(1-O(0,v))
        else:
            L=lam(C(u-1,v-1)); h=lam(sum(O(u,d) for d in range(v)))
            g=lam(sum(O(a,v) for a in range(u)))
            corner=O(u,v)
            z+=4*(h==-1 and g==1)-2*L*h*g*corner
    return N*z%8


def main():
    nw=0
    for B,c,i,j,H,eps,delta in product(range(2,9),range(8),range(15),range(10),range(0,8,2),[-1,1],[-1,1]):
        a=weighted_direct(B,c,i,j,H,eps,delta); b=weighted_boundary(B,c,i,j,H,eps,delta)
        assert a==b,(B,c,i,j,H,eps,delta,a,b)
        nw+=1
    rng=Random(49)
    ng=0
    for _ in range(16000):
        B=rng.randrange(2,8); c=rng.randrange(0,5)
        i=rng.randrange(0,B+9); j=rng.randrange(0,c+4)
        N=rng.randrange(1,33); w=rng.randrange(1,6)
        layers={}
        for _ in range(rng.randrange(1,25)):
            a=rng.randrange(0,B+8); d=rng.randrange(0,c+3)
            layers.setdefault((a,d),[]).append(rng.randrange(1,13))
        a=direct_genus(B,c,i,j,N,w,layers); b=reduced_genus(B,c,i,j,N,w,layers)
        assert a==b,(B,c,i,j,N,w,layers,a,b)
        ng+=1
    print(f'{nw} exact weighted full-grid field cases PASS')
    print(f'{ng} independent integer-Euler genus full-grid field cases PASS')
    print('Finite regression only; not evidence of eventual cancellation.')


if __name__=='__main__': main()
