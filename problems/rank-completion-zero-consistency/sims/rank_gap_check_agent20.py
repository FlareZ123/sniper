from itertools import combinations
from fractions import Fraction as F
import sympy as sp

# Independently recover the observed minors, contradictions and Schur lift.
Q=[[1,1,None,2],[1,1,1,None],[1,None,1,1],[1,2,2,None]]
y,w,a,b=sp.symbols('y w a b')
Qf=sp.Matrix([[1,1,a,2],[1,1,1,y],[1,b,1,1],[1,2,2,w]])
assert Qf.extract([0,1,3],[0,1,3]).det()==2-y
assert Qf.extract([1,2,3],[0,2,3]).det()==y-1
obs=[]; singular=[]
for I in combinations(range(4),2):
    for J in combinations(range(4),2):
        if any(Q[i][j] is None for i in I for j in J): continue
        obs.append((I,J)); d=Q[I[0]][J[0]]*Q[I[1]][J[1]]-Q[I[0]][J[1]]*Q[I[1]][J[0]]
        if d==0: singular.append((I,J))
assert len(obs)==8 and len(singular)==3
assert singular==[((0,1),(0,1)),((1,2),(0,2)),((1,3),(1,2))]
t=sp.symbols('t',positive=True)
e=sp.ones(4,1); x=sp.Matrix([1,t,0,1/t]); P=sp.Matrix.hstack(e,(1-t)*e+t*x,e+t*x,e+x)
assert all(sp.limit(P[i,j],t,0,dir='+')==Q[i][j] for i in range(4) for j in range(4) if Q[i][j] is not None)
assert P.extract([0,2],[0,3]).det()!=0
# choose distinct row 3 from rows 1/2 and row 4, missing (3,2) = 1.
assert sp.Matrix([[1,1,1,2],[1,1,1,2],[1,1,1,1],[1,2,2,2]]).rank()==3
A=[[0,None,1,None,None],[0,0,None,1,None],[None,0,0,None,1],[1,None,None,None,None],[None,1,None,None,None]]
assert all(sum(A[i][j] is not None and A[k][j] is not None for j in range(5))<=1 for i,k in combinations(range(5),2))
U=sp.Matrix([[1,0],[t,0],[t,0],[0,1],[1,0]]); V=sp.Matrix([[0,1,1,1/t,1/t],[1,0,0,0,0]])
At=U*V
assert all(sp.limit(At[i,j],t,0,dir='+')==A[i][j] for i in range(5) for j in range(5) if A[i][j] is not None)
U3=sp.Matrix([[1,0,0],[0,1,0],[0,0,1],[0,0,1],[1,0,0]])
V3=sp.Matrix([[0,1,1,0,0],[0,0,0,1,0],[1,0,0,0,1]])
A3=U3*V3
assert A3.rank()==3
assert all(A3[i,j]==A[i][j] for i in range(5) for j in range(5) if A[i][j] is not None)
for s in range(1,21):
    B=sp.eye(s)+sp.ones(s); C=sp.ones(5,s); v=sp.ones(s,1);v[0]=2; D=v*sp.ones(1,5)
    assert C*B.inv()*D==sp.ones(5)
    H=B.row_join(D).col_join(C.row_join(A3+sp.ones(5)))
    assert H.rank()==s+3
    assert set(B)|set(C)|set(D)=={1,2}
    assert set(A[i][j]+1 for i in range(5) for j in range(5) if A[i][j] is not None)=={1,2}
print('Independent exact symbolic check: 8 minors, 3 singular, both degenerations, rank-3 realizations, 20 binary-anchor lifts PASS.')
