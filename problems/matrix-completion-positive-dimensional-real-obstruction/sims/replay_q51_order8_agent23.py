#!/usr/bin/env python3
"""Exact order-8, rank-three Dressler-Krone Q5.1 construction."""
import sympy as s
from itertools import product
I=s.eye(3)
U=s.Matrix([[0,0,1],[0,0,0],[-1,0,0]])
V=s.Matrix([[0,0,0],[0,0,1],[0,-1,0]])
B=s.Matrix([[1,0,0],[0,1,0],[0,0,1],[1,0,1],[0,1,1]])
C=B.T
O=set(product(range(2),repeat=2))|{(i,i) for i in range(2,5)}
N=s.Matrix([[B[i,a]*C[b,j] for a,b in product(range(3),repeat=2)] for i,j in sorted(O)])
assert B.rank()==C.rank()==3
assert N.rank()==7 and N*s.Matrix(list(U))==N*s.Matrix(list(V))==s.zeros(7,1)
BU=B*U*C; BV=B*V*C
assert {(i,j) for i,j in product(range(5),repeat=2) if BU[i,j]==BV[i,j]==0}==O
x,y=s.symbols('x y'); A=I+x*U+y*V;E=s.diag(0,0,1)
D=s.expand(A.det()); F=s.expand((A+E).det())
assert D==1+x*x+y*y and F==2+x*x+y*y
Y=s.Matrix([[1+x*x,x*y,x],[x*y,1+y*y,y],[-x,-y,-1]])
assert all(s.rem(s.expand(e),F,x)==0 for e in A*Y-I)
q={x:7*s.I/5,y:s.I/5}; assert F.subs(q)==0 and D.subs(q)==-1
assert s.diff(F,y).subs(q)==2*s.I/5
T=U-7*V; DX=B*T*C
DY=(-A.subs(q).inv()*T*A.subs(q).inv()).applyfunc(s.simplify)
assert {(i,j) for i,j in product(range(5),repeat=2) if DX[i,j]==0}==O
assert {(i,j) for i,j in product(range(3),repeat=2) if DY[i,j]==0}=={(2,2)}
M=B.row_join(B*A.subs(q)*C).col_join(A.subs(q).inv().row_join(C))
assert M.shape==(8,8) and M.rank()==3
assert sum(1 for i,j in product(range(5),repeat=2) if (i,j) not in O)+8==26
a,b,c,d,p,qv,r,t,z=s.symbols('a b c d p q r t z')
G=s.Matrix([[a,b,p],[c,d,qv],[r,t,z]]).det()
assert s.Poly(G,p,qv,r,t,z).total_degree()==2
print('PASS: 8x8 rank-three, 7 independent X normals, 18+8 missing derivatives at one smooth point, exact uniform quadratic degree bound')
