#!/usr/bin/env python3
"""Independent exact finite checks accompanying Agent 11's #4422 review."""
from math import comb
from itertools import product

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def scalar(n,e,k,S):
    # Direct signed prefix, NOT the closed binomial formula in A22.
    return sum((-1)**j*C(n//e,j)*sum(k-e*j-i+1 for i in range(1,k-e*j+1) if i%e in S) for j in range(k//e+1))

corners=[scalar(105,5,k,set(range(1,5)))+6*scalar(105,35,k,{7,14,21,28}) for k in range(35,51,3)]
assert corners==[208932,69468,-409146,119964,523104,-417460],corners
assert 4*C(29,9)>9*11**6 and 13**6<15*11**6 and 12*C(65,5)>77**3*140

# Direct subset-sum dynamic programming, no Fourier formulas.
G=list(product(range(3),range(5),range(7))); n=len(G)
idx={v:i for i,v in enumerate(G)}
add=[[idx[tuple((a+b)%p for a,b,p in zip(x,y,(3,5,7)))] for y in G] for x in G]
sub=[[idx[tuple((a-b)%p for a,b,p in zip(x,y,(3,5,7)))] for y in G] for x in G]
A=[i for i,v in enumerate(G) if v not in ((0,0,0),(1,0,0))]
maxk=51
T=[[0]*n for _ in range(maxk+1)]; T[0][0]=1
for b in A:
    for k in range(maxk,0,-1):
        for x in range(n): T[k][add[x][b]]+=T[k-1][x]
# Invert the single optional-point factor by the recursion E_b(k,x)=T(k,x)-E_b(k-1,x-b).
# R_b(k,x)=E_b(k-1,x-b), where E_b counts subsets not containing b.
R={}
for b in A:
    prev=[0]*n; prev[0]=1
    table=[[0]*n for _ in range(maxk+1)]
    for k in range(1,maxk+1):
        row=[prev[sub[x][b]] for x in range(n)]
        table[k]=row
        prev=[t-r for t,r in zip(T[k],row)]
        assert min(prev)>=0
    R[b]=table
count=0
for k in range(2,52):
    for X in range(3):
        x=idx[(X,0,0)]
        v=[R[b][k][x] for b in A]
        assert min(v)<max(v), (k,X)
        assert sum(v)==k*T[k][x]
        count+=1
assert count==150
print('six scalar corners:',corners)
print('three exact dominance comparisons: PASS')
print('literal incidence profiles:',count,'PASS')
