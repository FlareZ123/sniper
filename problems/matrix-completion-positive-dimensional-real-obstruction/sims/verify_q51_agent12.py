#!/usr/bin/env python3
"""Exact certificate for the 18-by-18 Q5.1 construction (SymPy)."""
from itertools import product
import sympy as s

B=s.Matrix([[0,3,-3,0],[-4,2,-4,0],[6,1,-1,0],[-3,-3,4,4],[3,-6,2,-6],[0,-4,4,12],[-8,-2,-2,-4],[4,2,-4,7],[-10,8,0,2],[6,0,8,2],[-3,-3,-4,6],[-6,-3,9,3],[1,2,0,-3],[8,-8,0,-4]])
C=s.Matrix([[0,-2,3,-1,0,-3,1,2,-2,1,0,-3,-2,-1],[3,3,0,-1,-2,0,0,-2,2,-2,-2,-3,-1,2],[3,-1,-1,-2,2,-2,1,0,-2,2,-1,3,-1,-2],[0,-2,-3,-2,-3,-3,3,-3,3,2,3,0,1,3]])
H=s.Matrix([[1,0,0,0],[3,1,0,0],[2,-1,1,0],[-1,-2,0,1]])
T=s.Matrix([[1,1,2,3],[0,1,0,2],[0,0,1,2],[0,0,0,1]])
P=s.Matrix([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]])
Q=s.Matrix([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]])
I=s.eye(4); E=s.zeros(4);E[0,0]=1
assert P.T==-P and Q.T==-Q
assert P**2==Q**2==-I and P*Q==-Q*P
assert H.det()==T.det()==1 and H.row(0)==I.row(0) and T.col(0)==I.col(0)
assert B.rank()==C.rank()==4
N=s.Matrix([list(B.row(i).T*C.col(i).T) for i in range(14)])
assert N.rank()==14
assert N*s.Matrix(list(P))==N*s.Matrix(list(Q))==s.zeros(14,1)
# The rank-14 coefficient system imposes exactly the two-plane I+span(P,Q).
D=[(B.row(i)*C.col(i))[0] for i in range(14)]
assert N*s.Matrix(list(I))==s.Matrix(D)
# Check the actual transformed input, not just its equivalent untransformed version.
Bp=B*T; Cp=H*C
U=T.inv()*P*H.inv(); V=T.inv()*Q*H.inv(); A0=T.inv()*H.inv()
M=s.Matrix([list(Bp.row(i).T*Cp.col(i).T) for i in range(14)])
assert M.rank()==14 and Bp.rank()==Cp.rank()==4
assert M*s.Matrix(list(A0))==s.Matrix(D)
assert M*s.Matrix(list(U))==M*s.Matrix(list(V))==s.zeros(14,1)
x,y=s.symbols('x y'); z=x*x+y*y
A=A0+x*U+y*V
assert s.expand(A.det()-(1+z)**2)==0
assert s.expand((A+E).det()-(1+z)*(2+z))==0
# Formula for inverse: identity as a rational matrix, no numerical approximations.
Y=H*(I-x*P-y*Q)*T/(1+z)
assert all(s.cancel(v)==0 for v in A*Y-I)
assert s.cancel(Y[0,0]-1/(1+z))==0
# On z=-2, Y=-H*T+x*H*P*T+y*H*Q*T. Each unobserved scalar is nonconstant.
count_x=0; count_y=0
for i,j in product(range(14),repeat=2):
    if i==j: continue
    assert (B.row(i)*P*C.col(j))[0]!=0 or (B.row(i)*Q*C.col(j))[0]!=0
    count_x+=1
HP=H*P*T; HQ=H*Q*T
for i,j in product(range(4),repeat=2):
    if (i,j)==(0,0): continue
    assert HP[i,j]!=0 or HQ[i,j]!=0
    count_y+=1
assert (count_x,count_y)==(182,15)
print('PASS: exact ranks, quaternion identities, determinant factors, inverse, and all 197 missing-coordinate variations')
