#!/usr/bin/env python3
"""Exact replay of reciprocal-node prefix factorization for 0<q<1."""
from fractions import Fraction as F
from functools import lru_cache
from math import prod, comb
from itertools import combinations
from inverse_prefix_agent2 import matmul, eye, determinant

def check(n,q,minor_tests=False):
    p=1/q; t=p-1
    @lru_cache(None)
    def g(a,b,Q):
        if b<0 or b>a:return F(0)
        if b==0:return F(1)
        return g(a-1,b-1,Q)+Q**b*g(a-1,b,Q)
    @lru_cache(None)
    def P(h,u,j):
        if h<1 or j<1 or j>h:return F(0)
        if h==1:return g(u+2,2,q)
        return sum((q**(2*h*(u-v))*(sum((q**w*P(h-1,w,j-1) for w in range(v+1)),F(0))+q**(j-1)*P(h-1,v,j)) for v in range(u+1)),F(0))
    qi=lambda a,Q:(Q**a-1)/(Q-1)
    B=[[q**(h*h-j*(h-j))*prod(qi(2*i-1,q) for i in range(1,h+1))*P(h,n-h,j) if j<=h else F(0) for j in range(1,n+1)] for h in range(1,n+1)]
    K=eye(n); V=eye(n)
    for a in range(n,0,-1):
        L=eye(n)
        for i in range(a,n+1):
            L[i-1][i-1]=q**i+p**(1-a)
            if i<n:L[i-1][i]=F(1)
        T=L
        for b in (n-2*a+1,n-2*a+2):
            U=eye(n)
            for i in range(a,n+1):
                for j in range(i,n+1):
                    U[i-1][j-1]=1/prod(p**b-q**k for k in range(i,j+1))
            T=matmul(T,U)
        K=matmul(K,T)
        W=eye(n)
        for b in (n-2*a+2,n-2*a+1):
            D=eye(n)
            for i in range(a,n+1):
                D[i-1][i-1]=p**b-q**i
                if i<n:D[i-1][i]=F(1)
            W=matmul(W,D)
        Z=eye(n)
        for i in range(a,n+1):
            for j in range(i,n+1):Z[i-1][j-1]=1/prod(p**(1-a)+q**k for k in range(i,j+1))
        W=matmul(W,Z)
        V=matmul(W,V)
        SW=[[(-1)**(i+j)*W[i][j] for j in range(n)] for i in range(n)]
        assert matmul(T,SW)==eye(n)
    L=[[q**(k*(k-1))*g(j-1,k-1,q) if j>=k else F(0) for j in range(1,n+1)] for k in range(1,n+1)]
    LinvS=[[q**(comb(k-j,2)-k*(k-1))*g(k-1,j-1,q) if k>=j else F(0) for k in range(1,n+1)] for j in range(1,n+1)]
    K=matmul(K,L); V=matmul(LinvS,V)
    R=[t**j*prod(qi(i,p) for i in range(1,j+1))*p**(-j) for j in range(1,n+1)]
    C=[t**h*p**(2*h*n-h) for h in range(1,n+1)]
    I=[[R[j-1]*C[h-1]*K[h-1][j-1] for h in range(1,n+1)] for j in range(1,n+1)]
    direct=[[V[j-1][h-1]/(R[j-1]*C[h-1]) for j in range(1,n+1)] for h in range(1,n+1)]
    SI=[[(-1)**(i+j)*I[i][j] for j in range(n)] for i in range(n)]
    assert matmul(B,SI)==eye(n) and matmul(SI,B)==eye(n) and B==direct,(n,q)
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
    for q in (F(1,2),F(2,3),F(4,5),F(3,7)):
        for n in range(1,11):
            a,b=check(n,q,n<=5);entries+=a;minors+=b
    print(f'PASS {entries} exact inverse/direct entries and {minors} complementary minors for 0<q<1')
