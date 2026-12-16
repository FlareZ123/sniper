#!/usr/bin/env python3
"""Exact census for the Proposition 4 counterexample and original numerical orders."""
from itertools import product
from math import gcd
Q, POLY = 16, 0b10011

def mul(x, y):
    z = 0
    while y:
        if y & 1:
            z ^= x
        y >>= 1
        x <<= 1
        if x & Q:
            x ^= POLY
    return z

def power(x, n):
    z = 1
    while n:
        if n & 1:
            z = mul(z, x)
        n >>= 1
        x = mul(x, x)
    return z

def matmul(A, B):
    a, b, c, d = A
    e, f, g, h = B
    return (mul(a,e)^mul(b,g),mul(a,f)^mul(b,h),
            mul(c,e)^mul(d,g),mul(c,f)^mul(d,h))

def normalize(A):
    scale = power(next(x for x in A if x), Q-2)
    return tuple(mul(x,scale) for x in A)

def frob(A, j):
    return tuple(power(x,1<<j) for x in A)

def smul(X, Y):
    A, i = X
    B, j = Y
    return normalize(matmul(A,frob(B,i))), (i+j)%4

def main():
    a = 2
    assert power(a,15)==1 and power(a,3)!=1 and power(a,5)!=1
    assert all(power(x,15)==1 for x in range(1,16))
    H = {normalize(A) for A in product(range(Q),repeat=4)
         if mul(A[0],A[3])!=mul(A[1],A[2])}
    assert len(H)==4080
    T = (normalize((0,a,1,0)),2)
    assert smul(T,T)==(normalize((a,0,0,power(a,4))),0)
    counts = [sum(smul((B,j),T)==smul(T,(B,j)) for B in H) for j in range(4)]
    assert counts==[5,0,5,0]
    print('PGL order',len(H),'G order',4*len(H),'centralizers by field exponent',counts)
    print('centralizer order',sum(counts),'field index',4,'divides?',sum(counts)%4==0)
    q,n,m = 64,3,3
    group = m
    for k in range(n):
        group *= q**n-q**k
    group //= q-1
    u,s = m*q**(n-1),(q**n-1)//(q-1)
    assert group==844215551262720 and (u,s,gcd(u,s))==(12288,4161,3)
    print('original group order',group,'two centralizers',u,s,'defect',gcd(u,s),'class-size lcm',group//3)

if __name__=='__main__':
    main()
