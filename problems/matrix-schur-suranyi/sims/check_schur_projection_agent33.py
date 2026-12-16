#!/usr/bin/env python3
"""Exact finite trace certificates. Standard library only."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from collections import Counter

def canon(w, projection=False):
    if projection:
        w=tuple(x for i,x in enumerate(w) if not i or x!=w[i-1])
        if len(w)>1 and w[0]==w[-1]: w=w[:-1]
    return min(v[i:]+v[:i] for v in (w,w[::-1]) for i in range(len(v)))

def determinant(M):
    M=[[F(x) for x in row] for row in M]; ans=F(1)
    for i in range(len(M)):
        j=next((j for j in range(i,len(M)) if M[j][i]),None)
        if j is None: return 0
        if j!=i: M[i],M[j]=M[j],M[i]; ans=-ans
        p=M[i][i]; ans*=p
        for j in range(i+1,len(M)):
            c=M[j][i]/p
            for k in range(i+1,len(M)): M[j][k]-=c*M[i][k]
            M[j][i]=0
    return ans

L_values=[99,100,-72,100,-100,82,-54,-68,-100]
classes=sorted({min(canon(tuple(q[x] for x in w)) for q in permutations(range(3))) for w in product(range(3),repeat=5)})
assert len(classes)==len(L_values)
L=dict(zip(classes,L_values))
def ell(w): return L[min(canon(tuple(q[x] for x in w)) for q in permutations(range(3)))]
p=[{(0,0):1,(0,1):-1,(0,2):-1,(1,2):1},{(1,1):1,(0,1):-1},{(2,2):1,(0,2):-1},{(0,1):1,(1,0):-1},{(0,2):1,(2,0):-1},{(1,2):1,(2,1):-1}]
M=[[sum(c*d*ell((0,)+u[::-1]+v) for u,c in a.items() for v,d in b.items()) for b in p] for a in p]
assert M==[[195,178,160,-46,-32,32],[178,200,164,-28,-14,18],[160,164,200,-14,-28,-18],[-46,-28,-14,28,18,-14],[-32,-14,-28,18,28,14],[32,18,-18,-14,14,64]]
assert [determinant([row[:k] for row in M[:k]]) for k in range(1,7)]==[195,7316,439920,3122224,23864432,216092928]
assert 3*(ell((0,)*5)-ell((0,)*4+(1,))-ell((0,)*4+(2,))+ell((0,)*3+(1,2)))==-3
H=[[2,-1,0,0,0,0,0,0,-1,0,-1,1],[-1,2,-1,0,-1,1,0,0,0,0,1,-1],[0,-1,2,0,1,-1,0,-1,0,0,0,0],[0,0,0,2,0,-1,-1,0,1,0,0,-1],[0,-1,1,0,2,-1,0,0,0,-1,0,0],[0,1,-1,-1,-1,2,1,0,-1,0,0,0],[0,0,0,-1,0,1,2,-1,-1,-1,1,0],[0,0,-1,0,0,0,-1,2,0,1,-1,0],[-1,0,0,1,0,-1,-1,0,2,0,0,0],[0,0,0,0,-1,0,-1,1,0,2,-1,0],[-1,1,0,0,0,0,1,-1,0,-1,2,-1],[1,-1,0,-1,0,0,0,0,0,0,-1,2]]
W=list(permutations(range(4),2)); assert len(W)==12 and H==[list(row) for row in zip(*H)]
lhs=Counter()
for i,u in enumerate(W):
    for j,v in enumerate(W): lhs[canon(u[::-1]+v,True)]+=H[i][j]
rhs=Counter()
for w in combinations(range(4),2): rhs[canon(w,True)]+=4
for w in combinations(range(4),3): rhs[canon(w,True)]-=8
rhs[canon(tuple(range(4)),True)]+=8
assert {k:v for k,v in lhs.items() if v}==dict(rhs)
for t in range(13):
    assert determinant([[int(i==j)*t-H[i][j] for j in range(12)] for i in range(12)])==t**4*(t-6)*(t-2)**3*(t*t-6*t+4)**2
print("PASS: quintic dual minors and 4-projection exact trace identity + characteristic polynomial")
