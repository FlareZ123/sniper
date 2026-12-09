#!/usr/bin/env python3
"""Exact certificate: 182-element commutative medial magma. Python stdlib only."""
from collections import Counter
from itertools import product, combinations

F = [30,24,7,3,6,23,4,18,6,7,30,28,23,3,24,18,6,15,15,23,30,4,28,3,18,30,0,23,28,6,15]
PERM = [24,35,30,27,14,44,18,52,4,23,11,2,17,13,6,47,28,7,46,5,43,55,40,38,9,39,33,36,22,15,12,8,48,31,29,41,37,21,32,45,3,42,51,19,26,10,25,0,54,1,56,20,53,16,50,34]
CENTERS = [45,31,28,35,55,43,37,55,40,18,36,0,9,8,32,32,4,47,14,34,14,54,26,27,48,5,56,15,1,9,26,19,43,48,28,6,22,10,15,51,13,20,4,3,10,24,53,20,39,36,16,35,53,46,11,47,40,11,24,43,25,33,23,34,31,53,19,45,27,39,2,2,42,50,23,17,51,0,5,11,41,49,7,29,44,30,38,38,18,12,20,23,25,24,41,21,56,44,12,22,10,46,54,52,1,42,52,49,7,16,29,30,50,8,48,6,3,18,28,49,13,17,21,33,37]

def projective(q):
    return [(1,x,y) for x in range(q) for y in range(q)] + [(0,1,y) for y in range(q)] + [(0,0,1)]

def dot(x,y,q):
    return sum(a*b for a,b in zip(x,y)) % q

def normalize(x,q):
    t=next(a for a in x if a)
    return tuple(a*pow(t,-1,q)%q for a in x)

P=projective(5); Q=projective(7); A=list(product(range(5),repeat=3))
N=len(A); m=len(Q); n=N+m; D=sorted(set(F)); star=PERM[0]
assert (N,m,n,len(D))==(125,57,182,11)
assert len(F)==len(P) and all(0<=j<len(P) and dot(P[i],P[j],5)==0 for i,j in enumerate(F))
assert len(PERM)==1+5*len(D) and len(set(PERM))==len(PERM) and all(0<=j<m for j in PERM)
assert len(CENTERS)==N and set(CENTERS)==set(range(m)) and set(Counter(CENTERS).values())=={2,3}
idx={v:i for i,v in enumerate(P)}
Dindex={v:i for i,v in enumerate(D)}
lines=[[j for j,l in enumerate(Q) if dot(p,l,7)==0] for p in Q]
assert all(len(ls)==8 for ls in lines)
L=[]
for b in range(m):
    row=[]
    for c in range(m):
        common=sorted(set(lines[b])&set(lines[c]))
        assert len(common)==(8 if b==c else 1)
        row.append(common[0])
    L.append(row)

def mul(i,j):
    if i>=N and j>=N:
        return N+star
    if i>=N:
        i,j=j,i
    if j>=N:
        return N+L[j-N][CENTERS[i]]
    if i==j:
        return N+star
    d=normalize(tuple((a-b)%5 for a,b in zip(A[i],A[j])),5)
    ell=F[idx[d]]
    t=dot(P[ell],A[i],5)
    return N+PERM[1+5*Dindex[ell]+t]

M=[[mul(i,j) for j in range(n)] for i in range(n)]
assert all(M[i][j]==M[j][i] for i in range(n) for j in range(n))
image={x for row in M for x in row}
assert image==set(range(N,n))
assert all(M[i][j]==N+star for i in image for j in image) # medial for all n^4 tuples
H=[Counter(row) for row in M]
maxima={'AA':(-1,None),'AB':(-1,None),'BB':(-1,None)}
for i,j in combinations(range(n),2):
    hi,hj=H[i].copy(),H[j].copy()
    hi[M[i][j]]-=1; hj[M[j][i]]-=1 # literal two original exclusions
    score=sum((hi&hj).values())
    assert score==sum((H[i]&H[j]).values())-1
    kind='AA' if j<N else 'BB' if i>=N else 'AB'
    if score>maxima[kind][0]: maxima[kind]=(score,(i,j))
r=max(x[0] for x in maxima.values())
assert r==89 and r<(n-1)//2==90
print(f'n={n}, r={r}, conjectured lower bound={(n-1)//2}, image={len(image)}')
print('maxima and witnesses:',maxima)
print('all 16471 unordered distinct row pairs checked, commutativity and image-square collapse PASS')
