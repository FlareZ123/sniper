#!/usr/bin/env python3
"""Exact rank-two order-9 Mobius gluing witness: all observed and derivative checks."""
from sympy import QQ, sqrt, Rational, Matrix, symbols, expand, discriminant
from itertools import product

# Exact core elimination and compact forbidden interval.
x,y,a=symbols('x y a')
B=Matrix([[0,1],[-2,-1]]); C=Matrix([[2,1],[-2,-2]])
A=Matrix([[x,a],[-2,y]]); H=A.det(); N=C*A.adjugate()*B
F=expand(2*H-N[0,1]); G=expand(2*H-N[1,0])
assert B.det()*C.det()!=0 and expand(2*F-2*G)==-12*a+10*x-4*y-4
Q=expand(F.subs(y,5*x/2-3*a-1)); assert Q==5*x*x-6*a*x-6*x+8*a
Delta=discriminant(Q,x); assert Delta==36*a*a-88*a+36
assert Delta.subs(a,Rational(3,4))==-Rational(39,4)
assert Delta.subs(a,Rational(5,4))==-Rational(71,4)
e,f=symbols('e f'); M=Matrix([[e,Rational(9,8),1],[Rational(9,8),f,1],[1,1,1]])
assert expand(M.det())==expand((e-1)*(f-1)-Rational(1,64))
print('PASS: exact quadratic, negative discriminant interval, Mobius determinant')

K=QQ.algebraic_field(sqrt(-16631)); z=K.from_sympy(sqrt(-16631))
class D:
    def __init__(self,v=0,d=0):
        self.v=K.convert(v); self.d=K.convert(d)
    def __add__(self,o):
        o=dual(o); return D(self.v+o.v,self.d+o.d)
    __radd__=__add__
    def __neg__(self):return D(-self.v,-self.d)
    def __sub__(self,o):return self+-dual(o)
    def __rsub__(self,o):return dual(o)+-self
    def __mul__(self,o):
        o=dual(o);return D(self.v*o.v,self.d*o.v+self.v*o.d)
    __rmul__=__mul__
    def __truediv__(self,o):
        o=dual(o);return D(self.v/o.v,(self.d*o.v-self.v*o.d)/(o.v*o.v))
    def __rtruediv__(self,o):return dual(o)/self
    def __repr__(self):return f'({K.to_sympy(self.v)} ; {K.to_sympy(self.d)})'
def dual(x):return x if isinstance(x,D) else D(x)
def mm(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def inv(A):
    a,b=A[0];c,d=A[1];t=a*d-b*c
    assert t.v!=K.zero
    return [[d/t,-b/t],[-c/t,a/t]]
def cols(A,J):return [[row[j] for j in J] for row in A]
def mat(rows):return [[dual(x) for x in row] for row in rows]
def core(a,x0):
    a=dual(a); x0=K.convert(x0)
    assert 5*x0*x0-6*a.v*x0-6*x0+8*a.v==K.zero
    assert 10*x0-6*a.v-6!=K.zero
    x=D(x0,(6*x0-8)/(10*x0-6*a.v-6)*a.d)
    y=5*x/2-3*a-1
    A=mat([[x,a],[-2,y]]); B=mat([[0,1],[-2,-1]]); C=mat([[2,1],[-2,-2]])
    U=mat([[1,0],[0,1]])+mm(C,inv(A)); V=[ar+br for ar,br in zip(A,B)]
    M=mm(U,V)
    assert M[2][3].v==M[3][2].v==K.convert(2)
    assert M[2][3].d==M[3][2].d==K.zero
    return U,V,M
# Gadget factorization in the coordinate frame of rows 0 and 2.
e=D(2,1); f=1+Rational(1,64)/(e-1)
w=Rational(1,8)/(e-1)
Ug=mat([[1,0],[w,1-w],[0,1]]); Vg=mat([[e,Rational(9,8),1],[1,1,1]])
Mg=mm(Ug,Vg)
assert Mg[1][1].v==f.v and Mg[1][1].d==f.d
U1,V1,M1=core(e,Rational(8,5)); U2,V2,M2=core(f,(387+z)/320)
def frame(u,v):
    a=sum(x*y for x,y in zip(u,v)); assert a.v!=K.zero
    return [[v[0]/a,-u[1]],[v[1]/a,u[0]]]
def attach(U,V,i,t):
    P=frame(U[0],[row[1] for row in V]); G=frame(Ug[i],[row[i] for row in Vg])
    T=mat([[1,0],[0,t]])
    L=mm(mm(P,T),inv(G))
    U=mm(U,L);V=mm(inv(L),V)
    assert all(U[0][j].v==Ug[i][j].v and U[0][j].d==Ug[i][j].d for j in range(2))
    assert all(V[j][1].v==Vg[j][i].v and V[j][1].d==Vg[j][i].d for j in range(2))
    return U,V
U1,V1=attach(U1,V1,0,D(2,6)); U2,V2=attach(U2,V2,1,D(3,7))
U=Ug+U1[1:]+U2[1:]
V=[a+[b[j] for j in (0,2,3)]+[c[j] for j in (0,2,3)] for a,b,c in zip(Vg,V1,V2)]
M=mm(U,V)
obs={}
for i,j in product(range(3),repeat=2):
    if (i,j) not in {(0,0),(1,1)}:obs[i,j]=Mg[i][j].v
coreobs={(i,j) for i,j in product(range(4),repeat=2) if i!=j and (i,j)!=(0,1)}
for base,attachid,Kc in [(3,0,M1),(6,1,M2)]:
    rows=[attachid,base,base+1,base+2]; cols=[base,attachid,base+1,base+2]
    for i,j in coreobs:obs[rows[i],cols[j]]=Kc[i][j].v
assert len(obs)==29
for (i,j),v in obs.items():assert M[i][j].v==v and M[i][j].d==K.zero,(i,j,M[i][j],K.to_sympy(v))
missing={(i,j) for i,j in product(range(9),repeat=2) if (i,j) not in obs}
assert len(missing)==52 and all(M[i][j].d!=K.zero for i,j in missing)
for i in range(9): print(' '.join('*' if (i,j) in obs else '+' for j in range(9)))
print('PASS: exact 9x9 rank-two completed matrix, 29 observed entries and all 52 missing derivatives nonzero on one arc')
