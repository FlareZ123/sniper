"""Exact rational-polynomial certificate for the alternative small-gap inverse proof.
No sampling of field sizes; every identity is checked in Q(b,u,v) or Z(a,b,j).
"""
import sympy as s
from functools import lru_cache
b,u,v,a,j=s.symbols('b u v a j');w=a-b
M=s.Matrix([[w+2*j-1,w-1,w+j-1],[(w+2*j-3)*(a+j-1)*(b+1),(w-3)*(b-j+1)*(a-1),(w+j-3)*(a-1)*(b+1)],[(w+2*j-5)*(a+j-1)*(a+j-2)*(b+1)*(b+2),(w-5)*(b-j+1)*(b-j+2)*(a-1)*(a-2),(w+j-5)*(a-1)*(a-2)*(b+1)*(b+2)]])
F=6*b+2*j*w-8*j+w*w-3*w+8
assert s.expand(M.det()-j*j*(b+1)*(j+1)*(a-1)*(a+b-1)*(j+w-3)*F)==0
print('all-size rank identity PASS',flush=True)

def row(a,b,j,k,A,B,f):
 i=a-1-k;y=b-j+k;N=i+y
 @lru_cache(None)
 def T(C,l,h):
  if l==0:return s.Integer(1)
  if l<h:return s.Integer(0)
  return sum(C[m]*T(C,l-m,h) for m in range(1,l+1))
 res=(i-y)*f[j]
 for l in range(1,j+1):
  if l>=k+1:res+=f[j-l]*s.rf(N,l)*(i-y+l)/s.rf(i+1,l)*T(tuple(A[:l+1]),l,k+1)
  if l>=j-k:res+=f[j-l]*s.rf(N,l)*(i-y-l)/s.rf(y+1,l)*T(tuple(B[:l+1]),l,j-k)
 return s.factor(res)

def matrix(a,b,j,A,B,f,cols):
 return s.linear_eq_to_matrix([row(a,b,j,k,A,B,f) for k in range(max(0,j-b) if isinstance(b,(int,s.Integer)) else 0,j)],cols)

def low(w,b):
 b=s.sympify(b)
 a=b+w;A=[0,0,u,s.Symbol('A3')];B=[0,v,s.Symbol('B2'),s.Symbol('B3')];f=[1,s.Symbol('f1'),s.Symbol('f2'),s.Symbol('f3')]
 dets=([1,8*(b-1)*(2*b-1)/(b*(b+1)),1728*(2*b-3)**2*(2*b-1)**2/(b*(b+1)**2*(b+2)**2*(b+3))] if w==1 else [2,4*(2*b-1)**2/((b-1)*(b+1)),6912*(b-1)**2*(2*b-1)**2*(2*b+1)/((b-2)*(b+1)**2*(b+2)**2*(b+3)*(b+4))])
 for j,cols in [(1,[f[1]]),(2,[B[2],f[2]]),(3,[A[3],B[3],f[3]])]:
  M,rhs=matrix(a,b,j,A,B,f,cols)
  assert s.cancel(M.det()-dets[j-1])==0
  sol=dict(zip(cols,map(s.factor,M.inv()*rhs)))
  A=[s.sympify(x).subs(sol,simultaneous=True) for x in A];B=[s.sympify(x).subs(sol,simultaneous=True) for x in B];f=[s.sympify(x).subs(sol,simultaneous=True) for x in f]
 return A,B,f
low(1,b)
A,B,f=low(2,b)
A+=[s.Symbol('A4')];B+=[s.Symbol('B4')];f+=[s.Symbol('f4')]
M,rhs=matrix(b+2,b,4,A,B,f,[A[4],B[4],f[4]])
P=24*b*b*u-(b+1)*(b+2)*(b+3)*v*v
Q=24*(b-1)**2*u-(b+1)*(b+2)*(b+3)*v*v
K=92160*(2*b-3)**3*(2*b-1)*(2*b+1)**2/(b*(b-3)*(b-2)*(b+1)**3*(b+2)**4*(b+3)**4*(b+4)*(b+5))
assert s.cancel(M.row_join(rhs).det(method='domain-ge')-K*P*Q)==0
print('gap-two weight-four determinant b>=4 PASS',flush=True)
A,B,f=low(2,s.Integer(3))
A+=[s.Symbol('A4')];B+=[0];f+=[s.Symbol('f4')]
M,rhs=matrix(5,3,4,A,B,f,[A[4],f[4]])
assert s.cancel(M.row_join(rhs).det()+s.Rational(84,125)*(4*u-5*v*v)*(9*u-5*v*v))==0
print('gap-two weight-four determinant b=3 PASS',flush=True)
