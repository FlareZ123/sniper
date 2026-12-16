#!/usr/bin/env python3
"""Exact replay of inverse divided-difference factorization, no dependencies."""
from fractions import Fraction as F
from functools import lru_cache
from math import prod, comb
from itertools import combinations

def matmul(A,B):
    n=len(A)
    return [[sum((A[i][k]*B[k][j] for k in range(n)), F(0)) for j in range(n)] for i in range(n)]

def eye(n):
    return [[F(i==j) for j in range(n)] for i in range(n)]

def determinant(A):
    A=[row[:] for row in A]; d=F(1); n=len(A)
    for i in range(n):
        pivot=next((k for k in range(i,n) if A[k][i]),None)
        if pivot is None: return F(0)
        if pivot!=i: A[i],A[pivot]=A[pivot],A[i]; d=-d
        x=A[i][i]; d*=x
        for k in range(i+1,n):
            c=A[k][i]/x
            for j in range(i+1,n): A[k][j]-=c*A[i][j]
    return d

def check(n,q,minor_tests=False):
    p=1/q; r=q-1
    @lru_cache(None)
    def g(a,b,Q):
        if b<0 or b>a:return F(0)
        if b==0:return F(1)
        return g(a-1,b-1,Q)+Q**b*g(a-1,b,Q)
    @lru_cache(None)
    def P(h,t,j):
        if h<1 or j<1 or j>h:return F(0)
        if h==1:return g(t+2,2,q)
        return sum((q**(2*h*(t-v))*(sum((q**u*P(h-1,u,j-1) for u in range(v+1)),F(0))+q**(j-1)*P(h-1,v,j)) for v in range(t+1)),F(0))
    def qi(a):return (q**a-1)/r
    B=[[q**(h*h-j*(h-j))*prod(qi(2*i-1) for i in range(1,h+1))*P(h,n-h,j) if j<=h else F(0) for j in range(1,n+1)] for h in range(1,n+1)]
    K=eye(n)
    for a in range(n,0,-1):
        L=eye(n); b=1-a
        for i in range(a,n+1):
            L[i-1][i-1]=1+p**(b+i)
            if i<n:L[i-1][i]=p**b
        T=L
        for b in (n-2*a+1,n-2*a+2):
            U=eye(n)
            for i in range(a,n+1):
                for j in range(i,n+1):
                    U[i-1][j-1]=p**(b*(j-i))/prod(1-p**(b+k) for k in range(i,j+1))
            T=matmul(T,U)
        K=matmul(K,T)
    C=[r**h*p**(2*h*n-comb(h,2)) for h in range(1,n+1)]
    R=[prod(1-p**i for i in range(1,j+1))*p**comb(j,2) for j in range(1,n+1)]
    I=[[R[j-1]*C[h-1]*K[h-1][j-1] for h in range(1,n+1)] for j in range(1,n+1)]
    for j in range(1,n+1):
        for h in range(1,n+1):
            def A(d):
                if d<h:return F(0)
                return q**(-h*h)*prod(qi(2*i) for i in range(d-h+1,d+1))/prod(qi(i) for i in range(n+d-2*h+1,n+d+1))
            v=sum(((-1)**(d-h)*p**comb(j-d,2)*g(j,d,p)*A(d) for d in range(h,j+1)),F(0))
            assert I[j-1][h-1]==v,(n,q,j,h)
    SI=[[(-1)**(i+j)*I[i][j] for j in range(n)] for i in range(n)]
    assert matmul(B,SI)==eye(n) and matmul(SI,B)==eye(n),(n,q)
    cnt=0
    if minor_tests:
        full=set(range(n)); db=determinant(B)
        for k in range(1,n+1):
            for A in combinations(range(n),k):
                for D in combinations(range(n),k):
                    val=determinant([[B[i][j] for j in D] for i in A])
                    Ac=sorted(full-set(A)); Dc=sorted(full-set(D))
                    v=db*determinant([[I[i][j] for j in Ac] for i in Dc])
                    assert val==v and (val>0)==all(i>=j for i,j in zip(A,D)),(n,q,A,D)
                    cnt+=1
    return n*n,cnt

if __name__=='__main__':
    entries=minors=0
    for q in (F(2),F(3,2),F(5,4),F(7,3)):
        for n in range(1,11):
            a,b=check(n,q,n<=5);entries+=a;minors+=b
    print(f'PASS {entries} exact inverse entries and {minors} complementary minors; both matrix inverse products verified')
