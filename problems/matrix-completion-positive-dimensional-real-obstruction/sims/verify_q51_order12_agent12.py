#!/usr/bin/env python3
"""Exact certificate for the order-12 Dressler--Krone Q5.1 companion."""
from itertools import product
import sympy as s
I=s.eye(4)
P=s.Matrix([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]])
Q=s.Matrix([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]])
assert P.T==-P and Q.T==-Q and P*P==Q*Q==-I and P*Q==-Q*P
B=s.Matrix([[1,0,0,0],[0,0,0,1],[0,1,0,0],[0,0,1,0],[1,1,0,0],[0,0,1,1],[-1,-1,-1,0],[-1,1,-1,-1]])
C=s.Matrix([[1,0,0,0,1,0,-1,-1],[0,0,1,0,1,0,-1,-1],[0,0,0,1,0,1,-1,-1],[0,1,0,0,0,1,0,1]])
H=s.Matrix([[1,0,0,0],[3,1,0,0],[2,-1,1,0],[-1,-2,0,1]])
T=s.Matrix([[1,1,2,3],[0,1,0,2],[0,0,1,2],[0,0,0,1]])
assert B.rank()==C.rank()==4 and H.det()==T.det()==1
assert H.row(0)==I.row(0) and T.col(0)==I.col(0)
g=[0,0,1,1,2,2,3,4]
S=[(i,j) for i,j in product(range(8),repeat=2) if g[i]==g[j]]
N=s.Matrix([list(B.row(i).T*C.col(j).T) for i,j in S])
assert len(S)==14 and N.rank()==14
for i,j in product(range(8),repeat=2):
    p=(B.row(i)*P*C.col(j))[0]; q=(B.row(i)*Q*C.col(j))[0]
    assert (p==q==0)==((i,j) in S)
for i,j in product(range(4),repeat=2):
    assert ((H*P*T)[i,j]==(H*Q*T)[i,j]==0)==((i,j)==(0,0))
x,y=s.symbols('x y'); A=T.inv()*(I+x*P+y*Q)*H.inv()
E=s.zeros(4); E[0,0]=1
assert s.factor(A.det())==(x*x+y*y+1)**2
assert s.factor((A+E).det())==(x*x+y*y+1)*(x*x+y*y+2)
assert s.factor(A.inv()[0,0])==1/(x*x+y*y+1)
print('PASS: 14 independent normals, 50 variable X entries, 15 variable Y entries, exact coercive polynomial')
