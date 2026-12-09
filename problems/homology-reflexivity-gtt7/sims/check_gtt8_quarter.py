"""Exact certificate for two GTT(8) vertices; no external dependencies."""
from itertools import combinations
from fractions import Fraction
from collections import Counter

A4 = [
 [0,1,1,4,2,4,4,4], [3,0,1,4,4,3,4,3],
 [3,3,0,4,4,4,3,3], [0,0,0,0,2,2,3,1],
 [2,0,0,2,0,2,3,3], [0,1,0,2,2,0,1,3],
 [0,0,1,1,1,3,0,2], [0,1,1,3,1,1,2,0]]
A6 = [
 [0,2,2,6,6,6,6,6], [4,0,4,6,4,6,6,4],
 [4,2,0,6,6,4,4,4], [0,0,0,0,2,4,4,4],
 [0,2,0,4,0,2,4,2], [0,0,2,2,4,0,2,4],
 [0,0,2,2,2,4,0,4], [0,2,2,2,4,2,2,0]]
E=list(combinations(range(8),2)); T=list(combinations(range(8),3))

def determinant(M):
    B=[[Fraction(x) for x in r] for r in M]
    d=Fraction(1); n=len(B)
    for i in range(n):
        p=next((j for j in range(i,n) if B[j][i]),None)
        if p is None: return 0
        if p!=i: B[i],B[p]=B[p],B[i]; d=-d
        q=B[i][i]; d*=q
        for j in range(i+1,n):
            c=B[j][i]/q
            for k in range(i+1,n): B[j][k]-=c*B[i][k]
            B[j][i]=0
    return d

def verify(A,D,boxes,triangles,det):
    assert all(A[i][i]==0 for i in range(8))
    assert all(0<=A[i][j]<=D and A[i][j]+A[j][i]==D for i,j in E)
    scores=[A[i][j]+A[j][k]+A[k][i] for i,j,k in T]
    assert all(D<=s<=2*D for s in scores)
    M=[]
    for s in boxes.split():
        i,j=(int(c)-1 for c in s)
        assert A[i][j] in (0,D)
        M.append([int(e==(i,j)) for e in E])
    for s in triangles.split():
        i,j,k=(int(c)-1 for c in s)
        assert A[i][j]+A[j][k]+A[k][i] in (D,2*D)
        M.append([int(e==(i,j))+int(e==(j,k))-int(e==(i,k)) for e in E])
    assert len(M)==28 and abs(determinant(M))==det
    print('PASS denominator',D,'triangle histogram',sorted(Counter(scores).items()),'active determinant',determinant(M))

verify(A4,4,'14 16 17 18 24 25 27 34 35 36','126 128 137 138 145 156 237 258 267 347 357 358 368 458 467 468 478 567',4)
verify(A6,6,'14 15 16 17 18 24 26 27 34 35','125 128 136 137 138 235 248 256 268 278 346 347 348 357 456 458 567 578',3)
assert Fraction(A4[0][1],4)==Fraction(1,4)
assert Fraction(A6[0][1],6)==Fraction(1,3)
