import sympy as S
from fractions import Fraction as F
q=S.symbols('q')
p=[S.Integer(1),S.Integer(1)]
for m in range(2,20):
    p.append(S.expand(p[-1]-q*p[-2]))
for m in range(1,19):
    assert S.expand(p[m]**2-p[m-1]*p[m+1]-q**m)==0
for m in range(2,12):
    prod=S.Integer(1)
    for r in range(2,m):
        prod *= (p[r-2]*p[r]/p[r-1]**2)**(m-r)
    assert S.cancel(prod-p[m-1])==0
    prod2=S.Integer(1)
    for r in range(1,m):
        prod2 *= (p[r-1]*p[r+1]/p[r]**2)**(m-r)
    assert S.cancel(prod2-p[m])==0
# Exact rational h=25/8, q=8/25 gives eternal TP6 and order7 bad witness.
h=F(25,8);v=1/h
assert all(p[i].subs(q,v)>0 for i in range(6))
assert p[6].subs(q,v)<0
print('p_6(8/25) =',p[6].subs(q,v))
A=[0,h,h,1]
M=S.Matrix(6,6,lambda i,j:A[2+j-i] if 0<=2+j-i<4 else 0)
assert M.det()==h**6*p[6].subs(q,v)
print('truncated 6x6 determinant =',M.det())
print('PASS: continuant Cassini, telescoping products, exact TP6/TP7 separation')
