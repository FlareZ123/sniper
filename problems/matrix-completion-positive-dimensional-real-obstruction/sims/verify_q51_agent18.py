#!/usr/bin/env python3
"""Independent exact checks for Agent12's two rank-four examples and rank-three improvement."""
import sympy as s
from itertools import product

P=s.Matrix([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]])
Q=s.Matrix([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]])
H=s.Matrix([[1,0,0,0],[3,1,0,0],[2,-1,1,0],[-1,-2,0,1]])
T=s.Matrix([[1,1,2,3],[0,1,0,2],[0,0,1,2],[0,0,0,1]])
assert P*P==Q*Q==-s.eye(4) and P*Q+Q*P==s.zeros(4)
assert H.det()==T.det()==1 and H.row(0)==s.eye(4).row(0) and T.col(0)==s.eye(4).col(0)
# The explicit matrices in the original article and the compact companion.
B18=s.Matrix([[0,3,-3,0],[-4,2,-4,0],[6,1,-1,0],[-3,-3,4,4],[3,-6,2,-6],[0,-4,4,12],[-8,-2,-2,-4],[4,2,-4,7],[-10,8,0,2],[6,0,8,2],[-3,-3,-4,6],[-6,-3,9,3],[1,2,0,-3],[8,-8,0,-4]])
C18=s.Matrix([[0,-2,3,-1,0,-3,1,2,-2,1,0,-3,-2,-1],[3,3,0,-1,-2,0,0,-2,2,-2,-2,-3,-1,2],[3,-1,-1,-2,2,-2,1,0,-2,2,-1,3,-1,-2],[0,-2,-3,-2,-3,-3,3,-3,3,2,3,0,1,3]])
B12=s.Matrix([[1,0,0,0],[0,0,0,1],[0,1,0,0],[0,0,1,0],[1,1,0,0],[0,0,1,1],[-1,-1,-1,0],[-1,1,-1,-1]])
C12=s.Matrix([[1,0,0,0,1,0,-1,-1],[0,0,1,0,1,0,-1,-1],[0,0,0,1,0,1,-1,-1],[0,1,0,0,0,1,0,1]])
x,y=s.symbols('x y')
for B,C,g in ((B18,C18,list(range(14))),(B12,C12,[0,0,1,1,2,2,3,4])):
    m=B.rows
    S={(i,j) for i,j in product(range(m),repeat=2) if g[i]==g[j]}
    Bt=B*T; Ct=H*C
    assert Bt.rank()==Ct.rank()==4
    # Direct coefficient extraction, rather than importing either author certificate.
    a=s.symbols('a:16'); Z=s.Matrix(4,4,a)
    equations=[(Bt.row(i)*Z*Ct.col(j)-B.row(i)*C.col(j))[0] for i,j in sorted(S)]
    N,rhs=s.linear_eq_to_matrix(equations,a)
    A0=T.inv()*H.inv(); U=T.inv()*P*H.inv(); V=T.inv()*Q*H.inv()
    assert N.rank()==14 and N*s.Matrix(list(A0))==rhs
    assert N*s.Matrix(list(U))==N*s.Matrix(list(V))==s.zeros(14,1)
    A=A0+x*U+y*V
    E=s.zeros(4);E[0,0]=1
    assert s.Poly((A+E).det(),x,y)==s.Poly((1+x*x+y*y)*(2+x*x+y*y),x,y)
    assert s.Poly(A.det(),x,y)==s.Poly((1+x*x+y*y)**2,x,y)
    Y=H*(s.eye(4)-x*P-y*Q)*T/(1+x*x+y*y)
    assert (Y*A-s.eye(4)).applyfunc(s.cancel)==s.zeros(4)
    X=Bt*A*Ct
    coords=[X[i,j] for i,j in product(range(m),repeat=2) if (i,j) not in S]
    coords += [(-H*T+x*H*P*T+y*H*Q*T)[i,j] for i,j in product(range(4),repeat=2) if (i,j)!=(0,0)]
    assert all(s.Poly(f,x,y).total_degree()==1 for f in coords)
    print('Independent rank-four replay: n=%d, %d varying coordinates PASS'%(m+4,len(coords)))

# New rank-three example, n=8.
B=s.Matrix([[1,0,0],[0,1,0],[0,0,1],[1,0,1],[0,1,1]])
C=B.T; A=s.Matrix([[1,0,x],[0,1,y],[-x,-y,1]])
S={(0,0),(0,1),(1,0),(1,1),(2,2),(3,3),(4,4)}
a=s.symbols('a:9'); Z=s.Matrix(3,3,a)
N,rhs=s.linear_eq_to_matrix([(B.row(i)*(Z-s.eye(3))*C.col(j))[0] for i,j in sorted(S)],a)
assert N.rank()==7 and N*s.Matrix(list(A))==rhs
E=s.diag(0,0,1)
assert A.det()==1+x*x+y*y and (A+E).det()==2+x*x+y*y
X=B*A*C; Y=s.Matrix([[1+y*y,-x*y,-x],[-x*y,1+x*x,-y],[x,y,1]])
assert (A*Y-(1+x*x+y*y)*s.eye(3)).applyfunc(s.expand)==s.zeros(3)
# Parameterize the nonsingular conic by x+i*y=t, x-i*y=-2/t.
t=s.symbols('t',nonzero=True)
sub={x:(t-2/t)/2,y:(t+2/t)/(2*s.I)}
coords=[X[i,j] for i,j in product(range(5),repeat=2) if (i,j) not in S]
coords += [-Y[i,j] for i,j in product(range(3),repeat=2) if (i,j)!=(2,2)]
assert len(coords)==26
assert all(s.cancel(s.diff(f.subs(sub,simultaneous=True),t))!=0 for f in coords)
print('Rank-three n=8: independent normals, exact determinant, all 26 rational-coordinate derivatives PASS')
