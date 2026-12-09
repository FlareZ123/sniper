#!/usr/bin/env python3
"""Exact replay of chamber identities and the affine moment obstruction."""
from math import comb, factorial
from fractions import Fraction as F

def gamma(N):
    a = [1]
    g = [1]
    for n in range(1, N+1):
        a = [sum((2*n+i+1)*v for i,v in enumerate(a[:k+1]))
             for k in range(n+1)]
        g.append(sum(a))
    return g

def chamber(n, boundary=True):
    if n == 0:
        return 1
    d = {(0,0,0): 1}
    def add(a,b,c,v):
        d[a,b,c] = d.get((a,b,c),0) + v
    for a in range(n+1):
        for b in range(a+1):
            for c in range(b+1):
                v = d.get((a,b,c),0)
                if a < n:
                    add(a+1,b,c,v)
                if b < a:
                    w = ((a+1 if b == 0 else 1)
                         * (comb(n-c+2,2) if b+1 == n else 1)
                         if boundary else 1)
                    add(a,b+1,c,v*w)
                if c < b:
                    add(a,b,c+1,v*(b-c))
    return d[n,n,n]

def weighted(N,p):
    b = {(0,0):F(1)}
    for n in range(1,N+1):
        for k in range(n+1):
            b[n,k] = (b.get((n-1,k),0)+b.get((n,k-1),0))/((p+1)*n+k)
    return [b[n,n]*factorial((p+2)*n) for n in range(N+1)]

if __name__ == "__main__":
    G = gamma(35)
    assert [chamber(n) for n in range(36)] == G
    assert [chamber(n,False) for n in range(36)] == weighted(35,1)
    assert G[:6] == [1,6,81,1806,57447,2399058]
    EX,EY,EX2,EY2,EXY = F(1,3),1,F(7,30),F(3,2),F(7,10)
    det = (EX2-EX**2)*(EY2-EY**2)-(EXY-EX*EY)**2
    assert det == -F(11,150)
    print("Both chamber identities match exactly through n=35.")
    print("gamma:",G[:10])
    print("All weighted:",weighted(10,1))
    print("Affine covariance determinant:",det)
