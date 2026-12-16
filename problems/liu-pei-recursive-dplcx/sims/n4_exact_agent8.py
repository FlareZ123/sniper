"""Exact rational certificates for the named recursive DPLCX triangles.
Requires SymPy; no LP solver or floating point is used.
"""
from math import comb
import sympy as s

a,b,r,u,v,w=s.symbols('a b r u v w', nonnegative=True)
# For a deficit polynomial in (a,b,r), each record (m,U,V,t,c)
# pays -c X^m with (c/2)(t X^U+t^(-1) X^V), U+V=2m.
CERT={
('M',3,2,2):[((1,1,3),(0,2,2),(2,0,4),'2',8)],
('S',3,2,2):[((1,1,3),(0,2,2),(2,0,4),'3',28)],
('A',3,2,2):[((1,1,3),(0,2,2),(2,0,4),'5/2',10)],
('M',4,2,3):[((2,1,4),(1,2,3),(3,0,5),'7/3',18),((1,1,3),(0,2,1),(2,0,5),'2',30),((1,1,4),(0,2,3),(2,0,5),'1',6)],
('M',4,3,2):[((1,2,4),(0,3,3),(2,1,5),'7/3',18),((1,1,5),(0,2,3),(2,0,7),'3',16),((1,1,4),(0,2,3),(2,0,5),'2',16)],
('M',4,3,3):[((1,1,4),(0,2,3),(2,0,5),'7/3',18)],
('S',4,2,3):[((2,1,4),(1,2,3),(3,0,5),'3',84),((1,1,3),(0,2,2),(2,0,4),'11/3',408),((1,1,4),(1,0,5),(1,2,3),'1',3)],
('S',4,3,2):[((1,2,4),(0,3,3),(2,1,5),'3',84),((1,1,5),(0,2,3),(2,0,7),'6',68),((1,1,4),(0,2,3),(2,0,5),'1',28)],
('S',4,3,3):[((1,1,4),(0,2,3),(2,0,5),'3',84)],
('A',4,2,3):[((2,1,4),(1,2,3),(3,0,5),'3',28),((1,1,3),(0,2,2),(2,0,4),'7/2',112)],
('A',4,3,2):[((1,2,4),(0,3,3),(2,1,5),'3',28),((1,1,5),(0,2,4),(2,0,6),'8/3',46),((1,1,4),(0,2,3),(2,0,5),'2',11)],
('A',4,3,3):[((1,1,4),(0,2,3),(2,0,5),'3',28)],
}
PARAM={
'M':(1,False,12,11,10,1,21*u+63,-18*u**2-30*u+70,4*u**3+2*u**2+5*u+7,[4,8*v+64,13*v**2-68*v+81,5*v**3-12*v**2-6*v+21],2),
'S':(2,False,81,40,28,2,66*u+396,-42*u**2-204*u+431,7*u**3+28*u**2+38*u+35,[14,125*v+596,86*v**2-494*v+714,14*v**3-54*v**2-3*v+132],3),
'A':(2,True,62,22,18,1,42*u+210,-28*u**2-112*u+261,5*u**3+17*u**2+21*u+51,[26,47*v+364,40*v**2-234*v+380,9*v**3-41*v**2+34*v+42],3),
}
def polypos(expr,*args):
 return all(c>=0 for c in s.Poly(expr,*args).coeffs())
def bernpos(P,var,lo,hi):
 p=s.Poly(P.subs(var,lo+(hi-lo)*w),w);n=p.degree()
 return all(sum(p.nth(j)*s.Rational(comb(i,j),comb(n,j)) for j in range(i+1))>=0 for i in range(n+1))
def mon(m):
 return s.prod(x**k for x,k in zip((a,b,r),m))
def deficit(model,n,h,j):
 S,A,*_=PARAM[model];row=[1];R=[row]
 for i in range(1,n+2):
  row=[(row[k-1] if k else 0)+((S-int(A and k==0))*row[k] if k<len(row) else 0)+(row[k+1] if k+1<len(row) else 0) for k in range(i+1)];R.append(row)
 x=[r**k*(1+a)**max(k-h,0) for k in range(n+2)];y=[(1+b)**max(k-j,0) for k in range(n+2)]
 z=[sum(c*x[k]*y[i-k] for k,c in enumerate(row)) for i,row in enumerate(R)]
 return s.expand(z[n-1]*z[n+1]-z[n]**2)
for key,cert in CERT.items():
 P=deficit(*key)
 for m,U,V,t,c in cert:
  t=s.Rational(t)
  assert t>0 and c>0 and all(i+j==2*k for i,j,k in zip(U,V,m))
  P-=s.Rational(c,2)*(t*mon(U)+mon(V)/t-2*mon(m))
 assert polypos(P,a,b,r),key
for model in PARAM:
 S,flag,X,Y,Z,mult,A,B,C,p,H=PARAM[model]
 Q=s.Poly(s.expand(deficit(model,4,2,2).subs(a,u/r)),r)
 for (i,),P in Q.terms():
  if i not in (2,3,4): assert polypos(P,u,b),(model,i)
 assert 4*X*Z>=Y**2
 assert polypos(Q.nth(4)-(X*b*b-Y*b*u+Z*u*u),u,b)
 assert s.expand(Q.nth(2)-mult*(1+b)*(A*b*b+B*b+C))==0
 assert polypos(A,u) and polypos(C,u)
 assert all(c<=0 for (k,),c in s.Poly(B,u).terms() if k>=1) and B.subs(u,1)>=0
 assert polypos((4*A*C-B*B).subs(u,1+w),w)
 assert polypos(Q.nth(3).subs(b,0),u)
 assert s.expand(Q.nth(3).subs(u,v*b)-sum(c*b**i for i,c in enumerate(p)))==0
 p0,p1,p2,p3=p
 assert p0>=0 and polypos(p1,v)
 assert all(bernpos(p3,v,s.Rational(i,2),s.Rational(i+1,2)) for i in range(2*H))
 assert polypos(p3.subs(v,H+w),w)
 if model=='M':
  assert bernpos(p2,v,s.Integer(0),s.Integer(1)) and polypos(p2.subs(v,4+w),w)
  det=s.expand(4*p1*p3-p2*p2)
  assert all(bernpos(det,v,s.Rational(i,2),s.Rational(i+1,2)) for i in range(2,8))
 else:
  q=s.Poly(p2,v);assert q.nth(2)>0 and 4*q.nth(2)*q.nth(0)>=q.nth(1)**2
print('PASS: 3 named index-3 and 12 named index-4 hinge cases; exact rational certificates.')
