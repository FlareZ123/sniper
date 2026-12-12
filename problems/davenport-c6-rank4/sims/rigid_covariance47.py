"""Exact integer checks for the projected unary rigidity (no third-party dependencies)."""
from itertools import combinations, combinations_with_replacement, product
from fractions import Fraction
from collections import defaultdict

U = [(1,1,0),(1,-1,0),(1,0,1),(1,0,-1),(0,1,-1),(0,1,1)]
Y = [u for u in U for _ in range(2)]
E = list(combinations_with_replacement(range(3),3))
idx = {e:i for i,e in enumerate(E)}
duals = [sum(((w & (i+4)).bit_count()%2)<<i for i in range(12))
         for w in range(16)]
classes = defaultdict(list)
for J in combinations(range(12),3):
    mask = sum(1<<j for j in J)
    classes[min(mask^d for d in duals)].append(J)
assert len(classes)==116

def tri(a,b,c):
    out=[0]*10
    for i,j,k in product(range(3),repeat=3):
        out[idx[tuple(sorted((i,j,k)))]] += a[i]*b[j]*c[k]
    return out

def row(K):
    return [sum(col) for col in zip(*(tri(*(Y[j] for j in J)) for J in K))]

def det(A):
    A=[list(map(Fraction,r)) for r in A]
    out=Fraction(1)
    for i in range(len(A)):
        k=next((k for k in range(i,len(A)) if A[k][i]),None)
        if k is None: return 0
        if k!=i: A[k],A[i]=A[i],A[k];out=-out
        q=A[i][i];out*=q
        for k in range(i+1,len(A)):
            c=A[k][i]/q
            for j in range(i,len(A)): A[k][j]-=c*A[i][j]
    return out

basis=[
[(1,1,0,1,0,1,1,0,1,0),(0,0,1,0,1,0,0,1,0,1)],
[(-1,1,0,-1,0,-1,1,0,1,0),(0,0,1,0,-1,0,0,1,0,1)],
[(0,1,0,0,1,0,1,0,1,0),(1,0,1,1,0,1,0,1,0,1)],
[(0,1,0,0,-1,0,1,0,1,0),(-1,0,1,-1,0,-1,0,1,0,1)],
[(1,0,0,1,-1,1,0,0,0,0),(0,-1,1,0,0,0,-1,1,-1,1)],
[(1,0,0,1,1,1,0,0,0,0),(0,1,1,0,0,0,1,1,1,1)]]
rows=[(0,1,3,5,7,19,20,25),(0,1,3,5,7,9,11,13),
      (0,2,4,6,7,8,9,17),(0,2,4,6,7,8,10,22),
      (0,2,4,6,7,8,10,18),(0,2,4,6,7,8,9,22)]
cols=[tuple(range(8))]*4+[(0,1,2,3,4,6,7,8)]*2
T=(2,1,0,0,0,0,1,0,-1,0)
assert all(sum(a*b for a,b in zip(row(K),T))==2 for K in classes.values())
for j in range(6):
    g=2*j
    M=[row(K) for K in classes.values() if all(g not in J for J in K)]
    assert len(M)==61
    assert all(sum(a*b for a,b in zip(m,n))==0 for m in M for n in basis[j])
    free=[i for i in range(10) if i not in cols[j]]
    assert abs(det([[n[i] for i in free] for n in basis[j]]))==1
    d=det([[M[i][k] for k in cols[j]] for i in rows[j]])
    assert d==[-256,256,-256,-256,256,256][j]
    print('g=',g,'minor=',d)
M=[row(K) for K in classes.values()]
assert det([M[i] for i in (0,2,4,6,8,10,11,13,31,44)])==32768
print('all-class minor=32768')
