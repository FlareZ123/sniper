#!/usr/bin/env python3
'''Independent binary degree-nine replay. No external dependencies.

Uses a different field presentation, GF(2)[z]/(z^9+z^5+1), Rabin
irreducibility criterion, binary column ranks, and direct graph-set tests.
'''
from collections import Counter
from itertools import product
N=9
P=(1<<9)|(1<<5)|1
S=1<<N

def rem(a,b):
    while a and a.bit_length()>=b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b: a,b=b,rem(a,b)
    return a

def mul(a,b):
    c=0
    while b:
        if b&1: c ^= a
        b >>= 1; a <<= 1
    return rem(c,P)

def powr(a,e):
    r=1
    while e:
        if e&1:r=mul(r,a)
        a=mul(a,a);e>>=1
    return r

def rank(cols):
    basis={}
    for x in cols:
        while x:
            j=x.bit_length()-1
            if j in basis:x ^= basis[j]
            else:
                basis[j]=x;break
    return len(basis)

def trace(x):return x ^ powr(x,8) ^ powr(x,64)
def f(x):return powr(x,8)^powr(trace(x),2)
def g(x):return powr(x,64)^powr(trace(x),2)
def star(x):return powr(x,64)^powr(trace(x),4)

def main():
    # Rabin: x^(2^9)=x mod P, and gcd(P, x^(2^(9/3))-x)=1.
    assert powr(2,512)==2 and gcd(P,powr(2,8)^2)==1
    E=[x for x in range(S) if powr(x,8)==x]
    H=[x for x in range(S) if trace(x)==0]
    assert len(E)==8 and len(H)==64 and rank(H)==6
    F=[f(x) for x in range(S)];G=[g(x) for x in range(S)];A=[star(x) for x in range(S)]
    weights=[]
    for vals in (F,G):
        w=[9-rank([vals[1<<i]^mul(u,1<<i) for i in range(N)]) for u in range(S)]
        weights.append(w)
    assert weights[0]==weights[1]
    assert Counter(weights[0])=={0:109,1:385,3:18}
    # Exact graph scalar-equivalence (including adjoint) on basis only:
    for h in (F,A):
        assert all(any(mul(lam,h[1<<i])!=G[mul(lam,1<<i)] for i in range(N)) for lam in range(1,S))
    # Verify both intrinsic E-cores by literal field-multiplier test.
    C=[]
    for vals in (F,G):
        core=[x for x in range(S) if all(vals[mul(e,x)]==mul(e,vals[x]) for e in E)]
        assert core==H
        C.append({(x,vals[x]) for x in core})
    assert all({(mul(lam,x),mul(lam,y)) for x,y in C[0]}!=C[1] for lam in range(1,S))
    # Direct trace-zero / inverse-trace-zero lines, independently compare rank-3 slopes.
    roots1={powr(x,7) for x in H if x}
    roots2={powr(x,7) for x in range(1,S) if trace(powr(x,510))==0}
    assert len(roots1)==len(roots2)==9 and not roots1&roots2
    assert roots1|roots2=={u for u in range(S) if weights[0][u]==3}
    print('Rabin irreducibility PASS; |E|=8; |ker T|=64')
    print('512 slopes, full nullity vectors equal; weights:',sorted(Counter(weights[0]).items()))
    print('511 scalar comparisons against each of f and f*; 511 E-core scalar comparisons PASS')
    print('18 heavy slopes exactly the disjoint trace-zero / reciprocal-trace-zero sets PASS')

if __name__=='__main__':main()
