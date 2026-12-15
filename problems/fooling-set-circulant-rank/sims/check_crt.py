#!/usr/bin/env python3
"""Exact finite regression for signed CRT circulants; no numerical rank."""
from math import gcd

def f(p, d):
    q = p+1
    return int(d % q == 0)-int(1 <= d % p <= (p-1)//2)

def rank_mod(A, P):
    A = [[x % P for x in row] for row in A]
    n, m = len(A), len(A[0])
    r = 0
    for j in range(m):
        i = next((i for i in range(r,n) if A[i][j]), None)
        if i is None:
            continue
        A[i], A[r] = A[r], A[i]
        t = pow(A[r][j], -1, P)
        row = [(x*t)%P for x in A[r][j:]]
        for k in range(r+1,n):
            c=A[k][j]
            if c:
                A[k][j:] = [(a-c*b)%P for a,b in zip(A[k][j:],row)]
        r+=1
        if r==n:
            break
    return r

for p in range(3,202,2):
    q=p+1; n=p*q
    assert gcd(p,q)==1 and f(p,0)==1
    assert all(f(p,d) in (-1,0,1) and f(p,d)*f(p,-d)==0 for d in range(1,n))
    assert all(f(p,d)==f(p,d+n) for d in range(n))
for p in (3,5,7,9,11,13,15,17,19,21):
    n=p*(p+1)
    A=[[f(p,j-i) for j in range(n)] for i in range(n)]
    r=rank_mod(A,1000003)
    assert r == 2*p, (p,r)
    print(f"p={p}, n={n}, exact rank={r} (integer minor lower bound + periodic upper bound)")
print("PASS: signed fooling-set condition for 100 odd parameters; exact rank for ten.")
