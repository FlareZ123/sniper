#!/usr/bin/env python3
"""Independent exact reconstruction of A9's original polynomial certificate.
Uses homogeneous monomial expansion (not a Bernstein-product implementation).
Standard library only. Run with Python 3; floating point plays no role.
"""
from fractions import Fraction as F
from math import comb, factorial
from functools import lru_cache

A = [6933502552,5937728634,7136376541,1758127658,7923722665,
     -46327560096,101007837954,-161228350504,146660348751,-64919712584,10839616875]
DEN = 10**10
DEG = len(A)-1
D = 3*DEG

@lru_cache(None)
def exps(d):
    return [(i,j,d-i-j) for i in range(d+1) for j in range(d-i+1)]

def multinomial(d,x):
    return factorial(d)//(factorial(x[0])*factorial(x[1])*factorial(x[2]))

def mult(a,b):
    c = {}
    for (i,j,k),u in a.items():
        for (p,q,r),v in b.items():
            x = (i+p,j+q,k+r)
            c[x] = c.get(x,0)+u*v
    return c

def homogeneous(which):
    out = {x:0 for x in exps(DEG)}
    for m,co in enumerate(A):
        for x in exps(DEG-m):
            if which==0:
                y = (x[0]+m,x[1],x[2])
                out[y] += co*multinomial(DEG-m,x)
            elif which==1:
                y = (x[0],x[1]+m,x[2])
                out[y] += co*multinomial(DEG-m,x)
            else:
                for r in range(m+1):
                    y = (x[0]+r,x[1]+m-r,x[2])
                    out[y] += co*multinomial(DEG-m,x)*comb(m,r)
    return out

def solve(mat,b):
    n = len(mat)
    a = [[F(x) for x in row]+[F(b[i])] for i,row in enumerate(mat)]
    for i in range(n):
        j = next(j for j in range(i,n) if a[j][i])
        a[i],a[j] = a[j],a[i]
        z = a[i][i]
        a[i] = [x/z for x in a[i]]
        for j in range(n):
            if j!=i and a[j][i]:
                z = a[j][i]
                a[j] = [x-z*y for x,y in zip(a[j],a[i])]
    return [row[-1] for row in a]

def coeffs():
    h = mult(mult(homogeneous(0),homogeneous(1)),homogeneous(2))
    q = {x:F(v,DEN**3*multinomial(D,x)) for x,v in h.items()}
    es = exps(D)
    ps = [x for x in es if x[0]<=x[1]]
    assert len(es)==496 and len(ps)==256
    assert all(q[i,j,k]==q[j,i,k] for i,j,k in es)
    M = [[0]*len(ps) for _ in range(D+2)]
    for l,(i,j,k) in enumerate(ps):
        for p,r in ([(i,j),(j,i)] if i!=j else [(i,j)]):
            M[p+r+1][l] += 1
            M[p][l] += 2
    v = [2*(D+1)-sum(M[j][l]*q[x] for l,x in enumerate(ps)) for j in range(D+2)]
    mat = [[sum(x*y for x,y in zip(u,w)) for w in M] for u in M]
    b = solve(mat,v)
    c = {}
    for l,(i,j,k) in enumerate(ps):
        c[i,j,k] = c[j,i,k] = sum(M[jj][l]*b[jj] for jj in range(D+2))
    f = {x:q[x]+c[x] for x in es}
    for j in range(D+2):
        assert sum(f[x]*((x[0]+x[1]+1==j)+2*(x[0]==j)) for x in es)==2*(D+1)
    return q,c

def bern(l,u):
    b = [sum(F(A[k],DEN)*comb(k,j)*l**(k-j)*(u-l)**j for k in range(j,DEG+1)) for j in range(DEG+1)]
    return [sum(b[j]*F(comb(i,j),comb(DEG,j)) for j in range(i+1)) for i in range(DEG+1)]

def main():
    q,c = coeffs()
    assert min(q.values())>F(1,4) and max(q.values())<3
    assert max(abs(v) for v in c.values())<F(1,30000)
    assert min(bern(F(0),F(1)))>F(2,3)
    assert min(bern(F(9,20),F(1,2)))>F(11,10)
    assert min(bern(F(9,10),F(1)))>F(21,10)*max(bern(F(0),F(1,20)))
    l,eps,delta = F(1,20),F(1,100),F(1,30000)
    assert eps*l*l/42-(4*delta*delta+F(4,3)*(eps*eps+2*eps*delta)*l*l)==F(67,262500000)>F(1,5000000)
    print("PASS: independent exact A9 certificate; 496 coefficients, 256 symmetric variables, 32 marginal identities, interval bounds and strict gap.")

if __name__=="__main__":
    main()
