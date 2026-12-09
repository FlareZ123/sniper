#!/usr/bin/env python3
"""Independent exact review of Agent12 Q5.1 and new split-pencil 11x11 construction."""
from itertools import product
import sympy as s

I=s.eye(4); E=s.diag(1,0,0,0)
P=s.Matrix([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]])
Q=s.Matrix([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]])
H0=s.Matrix([[1,0,0,0],[3,1,0,0],[2,-1,1,0],[-1,-2,0,1]])
T0=s.Matrix([[1,1,2,3],[0,1,0,2],[0,0,1,2],[0,0,0,1]])

# Rank over Q is at least rank modulo prime 1009; annihilation gives the matching upper bound.
def rank_mod(M, p=1009):
    a=[[int(M[i,j])%p for j in range(M.cols)] for i in range(M.rows)]
    r=0
    for j in range(M.cols):
        k=next((k for k in range(r,M.rows) if a[k][j]),None)
        if k is None: continue
        a[r],a[k]=a[k],a[r]
        z=pow(a[r][j],-1,p)
        a[r]=[(v*z)%p for v in a[r]]
        for k in range(r+1,M.rows):
            z=a[k][j]
            a[k]=[(v-z*w)%p for v,w in zip(a[k],a[r])]
        r+=1
    return r

def verify_normals(B,C,U,V,obs,minor):
    m=B.rows
    assert C.cols==m and rank_mod(B)==rank_mod(C)==4
    normals=s.Matrix([[B[i,a]*C[b,j] for a,b in product(range(4),repeat=2)] for i,j in sorted(obs)])
    assert len(obs)==rank_mod(normals)==14
    assert normals[:,list(range(13))+[15]].det()%1009==minor
    BU=B*U*C; BV=B*V*C
    assert {(i,j) for i,j in product(range(m),repeat=2) if BU[i,j]==BV[i,j]==0}==obs
    return m*m-len(obs)

assert P*P==Q*Q==-I and P*Q+Q*P==s.zeros(4)
assert H0.det()==T0.det()==1 and H0.row(0)==I.row(0) and T0.col(0)==I.col(0)
B18=s.Matrix([[0,3,-3,0],[-4,2,-4,0],[6,1,-1,0],[-3,-3,4,4],[3,-6,2,-6],[0,-4,4,12],[-8,-2,-2,-4],[4,2,-4,7],[-10,8,0,2],[6,0,8,2],[-3,-3,-4,6],[-6,-3,9,3],[1,2,0,-3],[8,-8,0,-4]])
C18=s.Matrix([[0,-2,3,-1,0,-3,1,2,-2,1,0,-3,-2,-1],[3,3,0,-1,-2,0,0,-2,2,-2,-2,-3,-1,2],[3,-1,-1,-2,2,-2,1,0,-2,2,-1,3,-1,-2],[0,-2,-3,-2,-3,-3,3,-3,3,2,3,0,1,3]])
assert [(B18*C18)[i,i] for i in range(14)]==[0,18,19,-10,34,-44,-22,-17,42,26,28,54,-7,-36]
assert verify_normals(B18,C18,P,Q,{(i,i) for i in range(14)},743)==182
B12=s.Matrix([[1,0,0,0],[0,0,0,1],[0,1,0,0],[0,0,1,0],[1,1,0,0],[0,0,1,1],[-1,-1,-1,0],[-1,1,-1,-1]])
C12=s.Matrix([[1,0,0,0,1,0,-1,-1],[0,0,1,0,1,0,-1,-1],[0,0,0,1,0,1,-1,-1],[0,1,0,0,0,1,0,1]])
g=[0,0,1,1,2,2,3,4]
assert verify_normals(B12,C12,P,Q,{(i,j) for i,j in product(range(8),repeat=2) if g[i]==g[j]},1007)==50
assert {(i,j) for i,j in product(range(4),repeat=2) if (H0*P*T0)[i,j]==(H0*Q*T0)[i,j]==0}=={(0,0)}
x,y=s.symbols('x y'); A=I+x*P+y*Q
assert s.expand(A.det()-(1+x*x+y*y)**2)==0
assert s.expand((A+E).det()-(1+x*x+y*y)*(2+x*x+y*y))==0
print('PASS: independent order18 (197 entries) and order12 (65 entries) exact checks')

# Split pencil, order 11. Observed X positions form a 14-cycle.
V=s.Matrix([[0,0,-2,0],[0,0,0,1],[1,0,0,0],[0,-2,0,0]])
B=s.Matrix([[-4,-13,26,7],[8,26,-13,1],[4,13,26,7],[-3,-12,-4,1],[0,0,16,5],[5,32,16,5],[-15,-78,26,10]])
C=s.Matrix([[-10,-6,3,5,0,1,1],[-13,-15,3,8,0,4,4],[26,10,11,16,16,20,7],[10,2,4,5,5,7,2]])
H=s.Matrix([[1,0,0,0],[1,1,1,1],[2,1,2,2],[3,1,2,3]]); T=H.T
assert H.det()==T.det()==1 and H.row(0)==I.row(0) and T.col(0)==I.col(0)
obs={(i,i) for i in range(7)}|{(i,(i-1)%7) for i in range(7)}
assert verify_normals(B,C,P,V,obs,793)==35
A=I+x*P+y*V
F=s.expand((A+E).det());D=s.expand(A.det())
assert D==x**4+5*x*x*y*y+4*y**4+2*x*x+4*y*y+1
assert F==x**4+5*x*x*y*y+4*y**4+3*x*x+6*y*y+2
assert all(c>=0 for c in s.Poly(F-(1+x*x+y*y)**2,x,y).coeffs())
assert s.expand((x*P+y*V).det())==(x**4+5*x*x*y*y+4*y**4)
qx={x:0,y:s.I}; qy={x:s.sqrt(2)*s.I,y:0}
for q in (qx,qy): assert F.subs(q)==0 and D.subs(q)==1
assert s.diff(F,x).subs(qx)==s.diff(F,y).subs(qy)==0
assert s.diff(F,y).subs(qx)==-4*s.I and s.diff(F,x).subs(qy)==-2*s.sqrt(2)*s.I
Yx=A.subs(qx).inv(); Yy=A.subs(qy).inv()
Dx=(-H*Yx*P*Yx*T).applyfunc(s.expand); Dy=(-H*Yy*V*Yy*T).applyfunc(s.expand)
assert {(i,j) for i,j in product(range(4),repeat=2) if Dx[i,j]==Dy[i,j]==0}=={(0,0)}
print('PASS: split-pencil 11x11, 14 independent normals, 35 X + 15 Y variable entries, quartic and two tangent checks')
