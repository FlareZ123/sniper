"""Exact arithmetic diagnostic for the forced all-E-light quotient.

Checks all disjoint matching cycle types with no alternating 4-cycle, up to
s=14. The manuscript proves the structural reduction; this is only an
independent arithmetic check of the displayed invariant-block matrices.
"""
from itertools import product
from math import isqrt
def zeros(n): return [[0]*n for _ in range(n)]
def eye(n): return [[int(i==j) for j in range(n)] for i in range(n)]
def add(*a): return [[sum(x[i][j] for x in a) for j in range(len(a[0]))] for i in range(len(a[0]))]
def scale(k,a): return [[k*x for x in row] for row in a]
def mul(a,b):
    n=len(a)
    return [[sum(a[i][k]*b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def restr(a):
    n=len(a)
    return [[a[i][j]-a[i][-1] for j in range(n-1)] for i in range(n-1)]
def block(rows):
    n=len(rows[0][0]); return [sum((rows[i][j][k] for j in range(len(rows[0]))),[]) for i in range(len(rows)) for k in range(n)]
def parts(n,lo=6):
    if n==0:
        yield ()
    for k in range(lo,n+1,2):
        for rest in parts(n-k,k):
            yield (k,)+rest
def case(s,cycles):
    L=zeros(s); C=zeros(s); off=0
    for m in cycles:
        for i in range(0,m,2):
            x=off+i; y=off+i+1; L[x][y]=L[y][x]=1
        for i in range(1,m,2):
            x=off+i; y=off+(i+1)%m; C[x][y]=C[y][x]=1
        off+=m
    I=eye(s); Z=zeros(s); J=[[1]*s for _ in range(s)]
    R=add(J,scale(-1,I),scale(-1,mul(L,C)),scale(-1,mul(C,L)))
    assert all(set(row)<={0,1} and sum(row)==s-3 for row in R)
    assert all(sum(R[i][k]*R[j][k] for k in range(s))>=s-6 for i in range(s) for j in range(s))
    M=block([[restr(x) for x in row] for row in [[add(I,L),I,scale(s-3,I),R],[I,mul(mul(C,L),C),mul(C,R),scale(s-3,C)],[I,Z,scale(-1,L),scale(-1,C)],[Z,C,scale(-1,C),scale(-1,L)]]])
    D=block([[restr(x) for x in row] for row in [[add(I,scale(-1,J),scale(2,L)),add(I,scale(-1,C)),scale(s-3,I),R],[add(I,scale(-1,C)),Z,Z,Z],[I,Z,Z,scale(-1,I)],[Z,Z,scale(-1,I),Z]]])
    assert mul(M,M)==add(scale(s-1,eye(len(M))),D)
    assert sum(M[i][i] for i in range(len(M)))==s-1
    assert (s+1)+(s-1)==2*s and isqrt(s)**2!=s and isqrt(s-2)**2!=s-2
    print(s,cycles,"PASS")
if __name__=="__main__":
    for s in (8,10,12,14):
        for c in parts(s): case(s,c)
