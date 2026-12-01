#!/usr/bin/env python3
"""Exact regression for the structural Newton-gap theorems (stdlib only)."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb, factorial, prod


def det(M):
    n=len(M)
    return sum((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
               *prod(M[i][p[i]] for i in range(n)) for p in permutations(range(n)))


def V(I): return prod(I[j]-I[i] for i in range(len(I)) for j in range(i+1,len(I)))


def C(n,k): return comb(n,k) if 0<=k<=n else 0


def schur(I,K): return F(det([[i**k for k in K] for i in I]),V(I))


def G(n,t): return prod(1+t*i for i in range(n))


def gamma(i,j,t):
    return sum(C(i,k)*C(j,k)*factorial(k)*t**k*G(j,t)
               *prod(1+t*h for h in range(k,i)) for k in range(min(i,j)+1))


def gamma_checks():
    count=0
    for i,j,t in product(range(13),range(13),[F(1,3),F(2,5),F(2),F(4)]):
        assert gamma(i,j,t)==G(i+j,t)
        count+=1
    return count


def pascal_comparison():
    count=0
    for a,b,c,d,e in combinations(range(23),5):
        B=[[C(j,i) for j in [c,d,e]] for i in [a,b,c]]
        assert det(B)>=det([row[1:] for row in B[:2]])
        count+=1
    return count


def poly_add(a,b):
    return [((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0))
            for i in range(max(len(a),len(b)))]


def poly_mul(a,b):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c


def poly_det(M):
    n=len(M);out=[]
    for p in permutations(range(n)):
        t=[(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))]
        for i in range(n):t=poly_mul(t,M[i][p[i]])
        out=poly_add(out,t)
    return out


def pentry(i,j):
    if i>j:return []
    if i==j:return [0]+[C(i,h) for h in range(1,i+1)]
    return [0]*(j-i)+[C(j,i)*C(i,h) for h in range(i+1)]


def coverage_checks():
    count=0
    for m in [1,2,3]:
        for I in combinations(range(7),m):
            for J in combinations(range(7),m):
                assert all(x>=0 for x in poly_det([[pentry(i,j) for j in J] for i in I]))
                count+=1
    p4=poly_det([[pentry(i,j) for j in (2,3,4,5)] for i in (0,1,2,3)])
    assert p4==[0]*8+[-4,-14,-12,5,12,6,1]
    return count


def cubic_direct(I,J,h):
    m=len(I);ans=F(0)
    for p in permutations(range(m)):
        n=[I[i]+J[p[i]] for i in range(m)]
        sign=(-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m))
        ans+=sign*F(sum(x**3 for x in n)*sum(x*x for x in n)**h,2**h*factorial(h))
    return ans/(V(I)*V(J))


def cubic_positive(I,J,h):
    m=len(I);S2=sum(x*x for x in I+J);P3=sum(x**3 for x in I+J);ans=F(0)
    for K in combinations(range(h+2),m):
        s=sum(K)
        if s<=h:
            l=h-s
            ans+=F(P3*S2**l,2**l*factorial(l)*prod(factorial(k) for k in K))*schur(I,K)*schur(J,K)
        if s-1<=h:
            for b in K:
                if b<1 or b+1 in K:continue
                K1=tuple(b+1 if k==b else k for k in K)
                l=h-s+1
                ans+=F(3*S2**l,2**l*factorial(l)*factorial(b-1)*prod(factorial(k) for k in K if k!=b))*(schur(I,K1)*schur(J,K)+schur(I,K)*schur(J,K1))
    return ans


def cubic_checks():
    count=0
    for I,J in [((0,1),(0,1)),((0,3),(2,5)),((0,1,2),(0,2,4)),((1,4,8),(2,3,6)),((0,1,3,6),(0,2,5,7))]:
        for h in range(0,9):
            a=cubic_direct(I,J,h);b=cubic_positive(I,J,h)
            assert a==b and a>=0,(I,J,h,a,b)
            count+=1
    return count


if __name__=='__main__':
    print('gamma identities',gamma_checks())
    print('Pascal comparisons',pascal_comparison())
    print('coverage production minors',coverage_checks(),'and exact negative order four')
    print('cubic first-variation identities',cubic_checks())
