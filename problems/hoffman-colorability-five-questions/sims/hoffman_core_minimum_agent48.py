#!/usr/bin/env python3
"""Exact integer certificates for minimum order of Hoffman-core increase.
No external dependencies.  Every leading/principal minor is recomputed.
"""
from itertools import combinations
from fractions import Fraction

def det(M):
    n=len(M)
    if n==0: return 1
    A=[list(row) for row in M]; prev=1; sign=1
    for k in range(n-1):
        if A[k][k]==0:
            j=next((j for j in range(k+1,n) if A[j][k]),None)
            if j is None: return 0
            A[k],A[j]=A[j],A[k]; sign=-sign
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=A[i][j]*p-A[i][k]*A[k][j]
                assert x%prev==0
                A[i][j]=x//prev
        for i in range(k+1,n): A[i][k]=0
        prev=p
    return sign*A[-1][-1]

def mat(n,E):
    A=[[0]*n for _ in range(n)]
    for i,j in E: A[i][j]=A[j][i]=1
    return A

def shifted(A,p,q,sign):
    return [[p*(i==j)+sign*q*x for j,x in enumerate(row)] for i,row in enumerate(A)]

def principal(A,S): return [[A[i][j] for j in S] for i in S]

def posdef(A): return all(det(principal(A,range(k)))>0 for k in range(1,len(A)+1))

def neg_minor(A):
    for k in range(len(A),0,-1):
        for S in combinations(range(len(A)),k):
            d=det(principal(A,S))
            if d<0:return S,d
    return None

W={(0,i) for i in range(1,6)}|{tuple(sorted((i,1+i%5))) for i in range(1,6)}
N=[{j for i,j in W if i==v}|{i for i,j in W if j==v} for v in range(6)]
allowed={S for U in N for k in range(1,len(U)+1) for S in combinations(sorted(U),k)}
# (neighbor set representative, a=p/100), all rotations/reflections checked.
reps=[(1,),(1,2),(1,3),(1,2,3),(1,2,4),(1,2,3,4),(1,2,3,4,5),(0,),(0,1),(0,1,3)]
covered=set()
for S in reps:
    orbit={tuple(sorted(0 if v==0 else 1+(sgn*(v-1)+r)%5 for v in S)) for sgn in (-1,1) for r in range(5)}
    assert orbit<=allowed and not orbit&covered
    covered|=orbit
    A=mat(7,W|{(v,6) for v in S})
    for p in range(150,301):
        if posdef(shifted(A,2*p,100,-1)):
            m=neg_minor(shifted(A,p,100,1))
            if m:
                print('WHEEL',S,'a=',Fraction(p,100),'negative minor',m)
                break
    else: raise AssertionError(S)
assert covered==allowed and len(allowed)==42
# 8-vertex witness. H=G-7, retract 7->5.
E={(0,3),(0,4),(0,6),(1,3),(1,5),(1,6),(2,4),(2,5),(2,6),(3,4),(3,5),(4,5)}
A=mat(7,E); B=mat(8,E|{(2,7),(3,7),(4,7)})
assert all(A[5][i] for i in (2,3,4))
assert posdef(shifted(A,18,5,-1))
assert neg_minor(shifted(A,9,4,1))
assert posdef(shifted(B,23,10,1))
assert neg_minor(shifted(B,39,10,-1))
# H 4-vertex-critical: explicit coloring for every vertex deletion via exact backtracking.
def colorable(A,k,omit=None):
    V=[v for v in range(len(A)) if v!=omit]; colors={}
    def rec(i):
        if i==len(V):return True
        v=V[i]
        for c in range(k):
            if all(c!=colors[w] or not A[v][w] for w in colors):
                colors[v]=c
                if rec(i+1):return True
                del colors[v]
        return False
    return rec(0)
assert not colorable(A,3) and colorable(A,4)
assert all(colorable(A,3,i) for i in range(7))
print('PASS: all 42 wheel extensions h<3; explicit 8-vertex witness h(G)>1+39/23>13/5>h(H).')
