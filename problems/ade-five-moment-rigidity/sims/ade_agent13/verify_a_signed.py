#!/usr/bin/env python3
"""Exact A-binomial basis, arithmetic bounds, and literal equality witnesses."""
from fractions import Fraction as Q
from math import comb, factorial
import sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def raw(r,J):
    f=[C(r+1,2*j)*factorial(2*j)//factorial(j) for j in range(J)]
    v=[r]
    for i in range(1,J):v.append(i*f[i]-sum(f[i-j]*v[j] for j in range(1,i)))
    return v

def inverse(M):
    n=len(M); T=[[Q(x) for x in row]+[Q(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        k=next(k for k in range(i,n) if T[k][i]);T[i],T[k]=T[k],T[i]
        a=T[i][i];T[i]=[x/a for x in T[i]]
        for k in range(n):
            if k!=i:
                a=T[k][i];T[k]=[x-a*y for x,y in zip(T[k],T[i])]
    return [row[n:] for row in T]

def matvec(M,v):return [sum(a*b for a,b in zip(row,v)) for row in M]
def matmul(A,B):return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]

W={
7:([3,3,3,9,11,14,16,22,22,22,25],[1,1,2,7,7,10,15,18,18,23,24,24]),
8:([1,1,1,5,6,6,6,6,8,12,12,12,13,13,15,15,19,19,19,20,22],[2,3,3,3,7,7,9,9,10,10,10,14,16,16,16,16,17,21,21,21]),
9:([2,3,3,3,7,8,8,9,13,13,16,16,20,21,21,22,26,26,26,27,29],[1,1,1,5,6,6,6,6,12,12,14,15,17,17,23,23,23,23,24,28,28,28]),
10:([1,1,1,5,5,6,8,12,12,12,14,14,15,18,18,23,23,23,23,24,25,31,31,31,32,34],[2,3,3,3,9,10,11,11,11,11,16,16,19,20,20,22,22,22,26,28,29,29,33,33,33]),
}

def certify(N,J):
    piv=list(map(list,zip(*(raw(r,J) for r in range(1,J+1)))))
    B=[[C(r,j) for r in range(1,J+1)] for j in range(1,J+1)]
    T=matmul(B,inverse(piv))
    for r in range(1,N+1):assert matvec(T,raw(r,J))==[C(r,j) for j in range(1,J+1)]
    # Every signed residual t_j is a difference of two partial partition sums,
    # each nonnegative and at most C(N,j). This includes triangular solve stages.
    # Integer finite differences and exact DP have explicit worst-case bounds.
    arithmetic=N*max(C(N,j) for j in range(J+1))*2**J
    for m in range(J,N+1):
        for a in range(1,J):
            for b in range(1,J-a+1):
                tab=[C(m-k,a)*C(k,b) for k in range(J+1)];co=[]
                for j in range(J+1):co.append(tab[0]);tab=[y-x for x,y in zip(tab,tab[1:])]
                assert co[0]==0
                arithmetic=max(arithmetic,sum(abs(co[j])*C(N,j) for j in range(1,J+1)))
    assert arithmetic<2**127
    print('N',N,'J',J,'signed128_bound',arithmetic)
    if J in W:
        x,y=W[J];assert not set(x)&set(y)
        X=[sum(r**j for r in x) for j in range(1,J+1)];Y=[sum(r**j for r in y) for j in range(1,J+1)];assert X==Y
        assert [sum(raw(r,J)[j] for r in x) for j in range(J)]==[sum(raw(r,J)[j] for r in y) for j in range(J)]
        print('witness rank',sum(x),'power_sums',*X,'next_difference',sum(r**(J+1) for r in x)-sum(r**(J+1) for r in y))

if __name__=='__main__':
    if len(sys.argv)>1:certify(int(sys.argv[1]),int(sys.argv[2]))
    else:
        for j,(x,_) in W.items():certify(sum(x),j)
