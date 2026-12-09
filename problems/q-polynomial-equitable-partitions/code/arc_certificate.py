"""Exact rational certificate for the 30-vertex arc graph. Standard library only."""
from fractions import Fraction as F
from itertools import permutations
X = list(permutations(range(6), 2))
n = len(X)
A = [[int(x != y and (i == k or i == l or j == k) and (i,j) != (l,k))
      for y in X for k,l in [y]] for x in X for i,j in [x]]

def rank(cols):
    B = {}
    for c in cols:
        v = list(map(F,c))
        for p,w in sorted(B.items()):
            if v[p]:
                s=v[p]
                v=[a-s*b for a,b in zip(v,w)]
        if any(v):
            p=next(i for i,a in enumerate(v) if a)
            q=v[p]; B[p]=[a/q for a in v]
    return len(B)

def apply(v): return [sum(a*b for a,b in zip(row,v)) for row in A]
def mul(u,v): return [a*b for a,b in zip(u,v)]
def is_eig(v,l): return apply(v)==[l*a for a in v]
assert all(A[i][i]==0 and sum(A[i])==12 for i in range(n))
assert all(A[i][j]==A[j][i] for i in range(n) for j in range(n))
one=[1]*n
Fs=[[2*(i==a)+(j==a) for i,j in X] for a in range(6)]
V1=[[a-b for a,b in zip(Fs[k],Fs[5])] for k in range(5)]
assert all(is_eig(v,4) for v in V1)
W1=[one]+V1
W2=W1+[mul(u,v) for u in W1 for v in W1]
W3=W2+[mul(u,v) for u in W1 for v in W2]
assert [rank(W1),rank(W2),rank(W3)]==[6,20,30]
def shift(v,l):return [a-l*b for a,b in zip(apply(v),v)]
assert all(not any(shift(shift(shift(v,12),4),-3)) for v in W2)
cols=[[int(i==j) for i in range(n)] for j in range(n)]
assert all(not any(shift(shift(shift(shift(v,12),4),-3),1)) for v in cols)
assert rank([shift(v,1) for v in cols])==20
assert rank([shift(v,4) for v in cols])==25
assert rank([shift(v,12) for v in cols])==29
E=[[F(2*(4*(i==k)+2*(i==l)+2*(j==k)+(j==l))-3,42) for k,l in X] for i,j in X]
assert len({x for row in E for x in row})==5
assert all(is_eig(col,4) for col in zip(*E))
assert rank(list(zip(*E)))==5
assert all(sum(E[i][k]*E[k][j] for k in range(n))==E[i][j] for i in range(n) for j in range(n))
def color(x):
    i,j=x
    if i==5:return j
    if j==5:return i
    return (3*(i+j))%5
def rot(x,t):return tuple(5 if i==5 else (i+t)%5 for i in x)
P=[[i for i,x in enumerate(X) if color(x)==c] for c in range(5)]
orbits=sorted({min(rot(x,t) for t in range(5)) for x in X})
Q=[[i for i,x in enumerate(X) if min(rot(x,t) for t in range(5))==o] for o in orbits]
assert len(P)==5 and len(Q)==6
assert all(len(set(p)&set(q))==1 for p in P for q in Q)
for parts in (P,Q):
    assert sorted(i for p in parts for i in p)==list(range(n))
    assert all(len({sum(A[i][j] for j in q) for i in p})==1 for p in parts for q in parts)
print('PASS: spectrum 12^1,4^5,-3^14,1^10; filtration ranks 1,6,20,30; projector has 5 entries; orthogonal equitable 5 x 6 partitions')
