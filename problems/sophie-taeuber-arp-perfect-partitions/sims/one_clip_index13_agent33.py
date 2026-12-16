#!/usr/bin/env python3
"""Exact index-13 mask, periodic shape, and simple-root certificate (SymPy)."""
import sympy as s
from fractions import Fraction as F

# Primitive directions e1,e2,e1+e2, and their distance-two points.
star = [(0, 0)] + [(k*x,k*y) for x,y in [(1,0),(0,1),(1,1)] for k in (-2,-1,1,2)]
assert [m for m in range(13) if len({(x+m*y)%13 for x,y in star}) == 13] == [3,9]
assert len(star) == len(set(star)) == 13
# Derive the whole stencil table from even period drift.
a,b,c,p,q,r = s.symbols('a b c p q r')
u,v,w,d,e,f = s.symbols('u v w d e f')
V = [0,-u/2,d,-(u+v+2*w)/2,-v/2,e,f,f,e,-v/2,-(u+v+2*w)/2,d,-u/2]
S=[]
for j in range(7):
    h=lambda k: V[(j+k)%13]
    S.append(tuple(map(s.expand,(u+h(1)+h(-1)-2*h(0),v+h(4)+h(-4)-2*h(0),-w+h(1)+h(-4)-h(-3)-h(0),-w+h(-1)+h(4)-h(3)-h(0)))))
lin=[S[1][1]-a,S[1][0]-S[1][2]-b,S[1][1]-S[1][2]-p,S[4][1]-S[4][3]-c,S[4][0]-S[4][3]-q,S[3][3]-r]
M,_=s.linear_eq_to_matrix(lin,[u,v,w,d,e,f])
assert M.det()!=0
sol=s.solve(lin,[u,v,w,d,e,f])
S=[tuple(s.expand(z.subs(sol)) for z in row) for row in S]
expected=[(0,0,0,0),(a+b-p,a,a-p,a),(2*a+b+c-2*p-q-3*r,a+c-p-r,a-p,a+c-2*p-r),(b,c,0,r),(a,a+c-q,a,a-q),(a+b+c-3*p-r,a+b+2*c-3*p-2*q-r,a+c-2*p-r,a+b+c-3*p-q-r),(a+b-q-r,a+b+c-p-3*q,r,a-q)]
assert all(all(s.expand(x-y)==0 for x,y in zip(row,ref)) for row,ref in zip(S,expected))
K=[s.expand(2*x*y-z*z-t*t) for x,y,z,t in S]
assert [K[i] for i in [1,4,3]] == [2*a*b-p*p,2*a*c-q*q,2*b*c-r*r]
cycle={a:c,b:a,c:b,p:q,q:r,r:p}
assert s.expand(K[2].xreplace(cycle)-K[5]) == s.expand(K[5].xreplace(cycle)-K[6]) == s.expand(K[6].xreplace(cycle)-K[2]) == 0
# Homogeneous: rotate so a=max(a,b,c)>0 and rescale a=1.
# The necessary inequalities give 0<b,c<=1 and 0<=p,q,r<=1.
vs=[b,c,p,q,r]
eq=[s.expand((K[i]-K[1]).subs(a,1)) for i in [4,3,2,5,6]]
g=s.groebner(eq,*vs,order='grevlex',domain=s.QQ,method='f5b')
assert g.is_zero_dimensional
lex=g.fglm('lex')
assert len(lex.polys)==5
polys=[v.as_expr() for v in lex.polys]
# FGLM is exact. Independently compare quotient dimensions and verify ideal inclusion.
leading=[tuple(poly.LM(order=g.order).exponents) for poly in g.polys]
standard={(0,)*5}; todo=list(standard)
while todo:
    m=todo.pop()
    for i in range(5):
        n=tuple(x+int(j==i) for j,x in enumerate(m))
        if n not in standard and not any(all(x>=y for x,y in zip(n,ell)) for ell in leading):
            standard.add(n); todo.append(n)
assert len(standard)==32
for poly in eq: assert lex.reduce(poly)[1]==0
G=s.Poly(polys[-1],r,domain=s.QQ).clear_denoms(convert=True)[1].primitive()[1]
assert G.degree()==32 and G.gcd(G.diff()).degree()==0
forms=[]
for poly,var in zip(polys[:-1],vs[:-1]):
    assert s.expand(poly-var).free_symbols <= {r}
    forms.append(s.Poly(var-poly,r,domain=s.QQ))
# Exact rational root isolation and Horner bounds (no floats).
Q=s.Poly(15*r*r-26*r+9,r,domain=s.QQ)
assert G.rem(Q).is_zero
for poly,var in zip(forms,[1,1,r,r]):
    assert (poly-s.Poly(var,r,domain=s.QQ)).rem(Q).is_zero

def horner(poly,lo,hi):
    lo,hi=F(lo),F(hi)
    x=y=F(0)
    for coeff in poly.all_coeffs():
        corners=[x*lo,x*hi,y*lo,y*hi]
        x,y=min(corners)+F(coeff),max(corners)+F(coeff)
    return x,y

intervals=G.intervals(eps=s.Rational(1,10**70),inf=0,sup=1)
assert G.eval(0)!=0 and G.eval(1)!=0
assert len(intervals)==4
counts=[0,0]
for (lo,hi),multiplicity in intervals:
    assert multiplicity==1 and lo<hi
    if Q.count_roots(lo,hi)==1:
        assert 0<lo<hi<s.Rational(1,2)
        counts[0]+=1
    else:
        assert any(horner(poly,lo,hi)[1]<0 for poly in forms[:2])
        counts[1]+=1
assert counts==[1,3]
# Nondegeneracy at the admissible symmetric solution.
J=s.Matrix([K[i] for i in [1,4,3,2,5,6]]).jacobian([a,b,c,p,q,r])
J0=J.subs({a:1,b:1,c:1,q:p,r:p})
D=832*(p-2)*(p-1)*(13*p**4+18*p**3-11*p**2-48*p+31)
assert s.expand(J0.det()-D)==0
assert s.expand((K[2]-K[1]).subs({b:a,c:a,q:p,r:p})-(9*a*a-26*a*p+15*p*p))==0
print('PASS: mask slopes 3,9; exact stencil table; 32-degree squarefree eliminant; four roots in [0,1], three negative radial exclusions; symmetric root simple with nonsingular Jacobian.')
