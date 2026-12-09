#!/usr/bin/env python3
from fractions import Fraction as F
from random import Random
from itertools import combinations_with_replacement
def det(A):
    A=[r[:] for r in A];ans=F(1);n=len(A)
    for i in range(n):
        k=next((k for k in range(i,n) if A[k][i]),None)
        if k is None:return F(0)
        if k!=i:A[i],A[k]=A[k],A[i];ans=-ans
        v=A[i][i];ans*=v
        for j in range(i+1,n):
            f=A[j][i]/v
            if f:
                for l in range(i+1,n):A[j][l]-=f*A[i][l]
                A[j][i]=F(0)
    return ans
def check(x,equality=False):
    n=len(x);w=[[x[i]*x[j]/(1+x[i]*x[j])**2 if i!=j else F(0) for j in range(n)] for i in range(n)]
    s=[sum(r) for r in w];V=sum(s)/2
    Q=[[s[i] if i==j else w[i][j] for j in range(n)] for i in range(n)]
    L=[[s[i] if i==j else -w[i][j] for j in range(n-1)] for i in range(n-1)]
    lhs=det(Q);rhs=4*V*F(n-2,n)**(n-1)*det(L)
    assert lhs<=rhs,(x,lhs,rhs)
    assert (lhs==rhs)==(equality or n==2),(x,lhs,rhs)
rng=Random(1311);count=0
for n in range(2,13):
    for x in (F(1,3),F(1),F(2),F(5,7)):
        check([x]*n,True);count+=1
        check([x]*(n-1)+[x**-3],True);count+=1
    for _ in range(100):
        x=[F(rng.randint(1,100),rng.randint(1,100)) for _ in range(n)]
        w=[x[i]*x[j]/(1+x[i]*x[j])**2 for i in range(n) for j in range(i+1,n)]
        check(x,len(set(w))==1);count+=1
for n in range(3,8):
    for x in combinations_with_replacement([F(1,4),F(1,2),F(1),F(2),F(4)],n):
        w=[x[i]*x[j]/(1+x[i]*x[j])**2 for i in range(n) for j in range(i+1,n)]
        check(x,len(set(w))==1);count+=1
print('Exact covariance determinant checks:',count)
