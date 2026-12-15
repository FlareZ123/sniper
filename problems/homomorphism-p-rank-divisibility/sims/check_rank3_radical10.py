#!/usr/bin/env python3
"""Exact F3 linear algebra for the rank-three elementary-centre module.
No external dependencies. Formal spanning vectors are alpha and v_(a,i,j).
Solve every alternating/skew-adjoint pairing equation, not samples.
"""
from itertools import combinations, product

B = ['alpha'] + [(a,i,j) for a,i,j in product(range(3),repeat=3) if i+j]
IX = {v:i for i,v in enumerate(B)}
P = list(combinations(range(len(B)),2))
PI = {p:i for i,p in enumerate(P)}

def operator(v,k):
    if v == 'alpha':
        return None if k == 0 else (2,int(k==1),int(k==2))
    w = list(v); w[k] += 1
    return tuple(w) if w[k] <= 2 else None

def add(row,i,j,c=1):
    if i is None or j is None or i == j: return
    if i > j: i,j,c = j,i,-c
    k = PI[i,j]; row[k] = (row.get(k,0)+c)%3
    if row[k] == 0: del row[k]

def subtract(row,base,c):
    for k,v in base.items():
        row[k] = (row.get(k,0)-c*v)%3
        if not row[k]: del row[k]

piv = {}
for k in range(3):
    for i in range(len(B)):
        for j in range(i,len(B)):
            row = {}
            add(row,IX.get(operator(B[i],k)),j)
            add(row,i,IX.get(operator(B[j],k)))
            while row:
                c = min(row)
                if c in piv: subtract(row,piv[c],row[c])
                else:
                    f = row[c]; piv[c] = {k:v*f%3 for k,v in row.items()}
                    break
free = sorted(set(range(len(P)))-set(piv))
assert len(free)==13
# Back-substitute all variables as exact linear forms in the free coordinates.
expr = {k:{k:1} for k in free}
for k in sorted(piv,reverse=True):
    row = {}
    for j,c in piv[k].items():
        if j != k: subtract(row,expr[j],c)
    expr[k] = row

def pair(v,w):
    i,j = IX[v],IX[w]
    if i==j: return {}
    if i<j: return expr[PI[i,j]].copy()
    return {k:-v%3 for k,v in expr[PI[j,i]].items()}

def deg(v): return 1 if v=='alpha' else sum(v)-1

def key(v,w): return PI[IX[v],IX[w]]
a,b,c = free[-3:]
assert (B[P[a][0]],B[P[a][1]]) == ((0,2,1),(1,0,1))
assert (B[P[b][0]],B[P[b][1]]) == ((1,0,2),(1,1,0))
assert (B[P[c][0]],B[P[c][1]]) == ((1,1,0),(1,1,1))
assert pair((0,0,1),(1,2,1)) == {a:1}
assert pair((0,0,1),(2,1,1)) == {b:1}
assert pair((0,1,0),(2,1,1)) == {c:2}
for v,w in combinations(B,2):
    d=deg(v)+deg(w); f=pair(v,w)
    if d not in (0,1,3): assert not f,(v,w,f)
    if d==3: assert set(f)<=set((a,b,c))
    if d<=1: assert not set(f)&set((a,b,c))

C=[[0,0,'a',0,'b','-c'],[0,'a',0,'b','-c',0]]
D=[['-b','c',0,0,0,0,0],[0,0,0,0,'-a',0,'-b'],[0,0,0,'-a',0,'-b','c'],
   [0,0,'-a',0,0,'c',0],[0,'-a',0,'-b','c',0,0],['-a',0,'-b','c',0,0,0]]
lookup={0:{},'a':{a:1},'-a':{a:2},'b':{b:1},'-b':{b:2},'c':{c:1},'-c':{c:2}}
for d,e,M in [(0,3,C),(1,2,D)]:
    rows=[v for v in B if deg(v)==d]; cols=[v for v in B if deg(v)==e]
    assert [[pair(v,w) for w in cols] for v in rows] == [[lookup[x] for x in r] for r in M]

def rank(mat):
    A=[list(r) for r in mat]; r=0
    for k in range(len(A[0])):
        j=next((j for j in range(r,len(A)) if A[j][k]%3),None)
        if j is None: continue
        A[r],A[j]=A[j],A[r]; A[r]=[v*A[r][k]%3 for v in A[r]]
        for j in range(r+1,len(A)):
            f=A[j][k]; A[j]=[(x-f*y)%3 for x,y in zip(A[j],A[r])]
        r+=1
    return r
for av,bv,cv in product(range(3),repeat=3):
    if not (av or bv or cv): continue
    values={0:0,'a':av,'-a':-av,'b':bv,'-b':-bv,'c':cv,'-c':-cv}
    assert rank([[values[x] for x in r] for r in C])==2
    assert rank([[values[x] for x in r] for r in D])==5
print('PASS: 25 formal vectors, 300 alternating coordinates, 287 independent linear constraints; all 26 high triples have 2+5 cross-block rank')
