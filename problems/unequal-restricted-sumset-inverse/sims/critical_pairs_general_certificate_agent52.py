#!/usr/bin/env python3
"""Exact all-size rank and nonsingular compatibility certificate, b>=5.
SymPy 1.14.0; rational-function arithmetic only.
"""
from sympy.polys.fields import field
from sympy import QQ, factor, symbols, resultant, Matrix, factorint
from functools import lru_cache
from math import gcd
import sympy as sp
K,b,w,u=field('b,w,u',QQ);a=b+w

def prod(xs):
 r=K.one
 for x in xs:r*=x
 return r

def rising(x,n):return prod(x+k for k in range(n))
def offsets(x,ks):return prod(x+k for k in ks)

def W(j,s,l,side):
 n=a+b-1-j;i=a-1-s;y=b-j+s
 return rising(n,l)*(i-y+(l if side==0 else -l))/rising((i if side==0 else y)+1,l)

def equations(j,rows,C):
 @lru_cache(None)
 def red(l,h,side):
  if l==0:return K.one
  if l<h:return K.zero
  return sum((c*red(l-k,h,side) for k,c in enumerate(C[side]) if 0<k<=l),K.zero)
 return [(w+j-1-2*s)*C[2][j]+sum((C[2][j-l]*W(j,s,l,side)*red(l,h,side) for l in range(1,j+1) for side,h in enumerate((s+1,j-s)) if l>=h),K.zero) for s in rows]

def matrix(j,C):
 sides=[]
 for side in range(3):
  if len(C[side])<=j:C[side].append(K.zero);sides.append(side)
 rows=list(range(j));rhs=[-x for x in equations(j,rows,C)]
 M=[[W(j,s,j,z) if z<2 else w+j-1-2*s for z in sides] for s in rows]
 return M,rhs,sides

def det(M):
 n=len(M);M=[r[:] for r in M];d=K.one
 for k in range(n):
  if not M[k][k]:
   t=next((i for i in range(k+1,n) if M[i][k]),None)
   if t is None:return K.zero
   M[k],M[t]=M[t],M[k];d=-d
  p=M[k][k];d*=p;M[k]=[x/p for x in M[k]]
  for i in range(k+1,n):
   z=M[i][k];M[i]=[x-z*y for x,y in zip(M[i],M[k])]
 return d

def solve(j,C,piv=None):
 M,rhs,sides=matrix(j,C);n=len(sides);piv=list(range(n)) if piv is None else piv
 X=[M[i] for i in piv];d=det(X)
 for k,z in enumerate(sides):
  Y=[r[:] for r in X]
  for i,s in enumerate(piv):Y[i][k]=rhs[s]
  C[z][j]=det(Y)/d
 return M,rhs,sides,d

def sub(C,x):
 def ev(p):return sum((K(c)*b**i*w**j*x**k for (i,j,k),c in p.terms()),K.zero)
 return [[ev(y.numer)/ev(y.denom) for y in cs] for cs in C]

def aug(M,rhs,idx):return det([M[i]+[rhs[i]] for i in idx])

def rank():
 B,V,J=sp.symbols('b w j');A=B+V
 M=Matrix([[V+2*J-1,V-1,V+J-1],[(V+2*J-3)*(A+J-1)*(B+1),(V-3)*(B-J+1)*(A-1),(V+J-3)*(A-1)*(B+1)],[(V+2*J-5)*(A+J-1)*(A+J-2)*(B+1)*(B+2),(V-5)*(B-J+1)*(B-J+2)*(A-1)*(A-2),(V+J-5)*(A-1)*(A-2)*(B+1)*(B+2)]])
 f=6*B+2*J*V-8*J+V*V-3*V+8
 expected=J**2*(B+1)*(J+1)*(A-1)*(2*B+V-1)*(J+V-3)*f
 assert sp.expand(M.det()-expected)==0
 T=sp.Symbol('t')
 assert sp.expand(f.subs({B:B+T,V:V-2*T},simultaneous=True)-f-4*T*(3-J-V+T))==0
 E=2*b+w*w-2*w-1
 d2=det([[W(2,s,2,1),w+1-2*s] for s in range(2)])
 assert d2==2*(a+b-3)*(a+b-2)*E/(b*(b-1)*(b+1))
 print('PASS universal consecutive-row determinant and weight-two rank',flush=True)

def generic():
 E=2*b+w*w-2*w-1;F=6*b+w*w+3*w-16;G=2*b+w*w+w-8;n=a+b
 C=[[K.zero,K.zero,a*(a*a-1)/6+u],[K.zero,b*w],[K.one]]
 for j in (1,2,3):
  solve(j,C);assert all(x==0 for x in equations(j,list(range(j)),C))
 M,rhs,sides,d=solve(4,C)
 H=3*F*G*u-2*a*(w-1)*(w+1)*(a-1)*(a+1)*E
 mult=11520*w*n*(w-1)*(w+1)*offsets(n,range(-5,-1))**3*(n-1)**2/(b*offsets(b,[-3,-2,-1,1,2,3])*a**3*(a-3)*(a-2)*(a-1)**3*(a+1)**3*(a+2)*(a+3)*E**2*F)
 assert aug(M,rhs,[0,1,2,3])==mult*u*H
 spur=2*a*(w-1)*(w+1)*(a-1)*(a+1)*E/(3*F*G)
 C=sub(C,spur)
 assert all(K(C[k][4].denom)==360*G**2*F**2 for k in range(3))
 assert all(x==0 for x in equations(4,list(range(4)),C))
 M,rhs,sides=matrix(5,C)
 L=-2*b*w-22*b+w**3-6*w**2-31*w+84
 N=-2*b*w+22*b+w**3+4*w**2-9*w-84
 common=57600*w*n*(w-2)*(w-1)**2*(w+1)**2*(w+2)*offsets(n,range(-6,-1))**3*(n-1)**2/(b*a*G**2*F**3)
 first=common*(w+1)/(offsets(b,[-4,-3,-2,-1,1,2,3])*offsets(a,[-3,-2,-1,1,2,3,4]))
 last=common*(w-1)/(offsets(b,[-3,-2,-1,1,2,3,4])*offsets(a,[-4,-3,-2,-1,1,2,3]))
 assert aug(M,rhs,[0,1,2,3])==first*L
 assert aug(M,rhs,[1,2,3,4])==last*N
 assert L+N==2*w*(-2*b+w*w-w-20)
 B,V=sp.symbols('b w')
 assert sp.expand(resultant(L.as_expr(),N.as_expr(),B)+64*V*(V*V-19))==0
 print('PASS nonzero-centroid generic branch, both shifted compatibility determinants',flush=True)

def zero_large():
 global b,a
 oldb,olda=b,a
 b=(8-w*w-w)/2;a=b+w
 C=[[K.zero,K.zero,u],[K.zero,K.zero],[K.one]]
 for j in range(1,5):
  solve(j,C);assert all(x==0 for x in equations(j,list(range(j)),C))
 for k in range(3):C[k].append(K.zero)
 assert all(x==0 for x in equations(5,list(range(5)),C))
 M,rhs,sides=matrix(6,C)
 num=-58445914963968*u**3*(w-2)*(w-1)**2*(w+1)**2*(w*w-8)*(w*w-7)**2*prod(w*w-k for k in [6,5,3,2])**3
 den=w*(w-3)**4*(w+2)**2*(w+3)*(3*w-7)**3*(w*w-w-16)*(w*w-w-14)*(w*w-w-10)**4*(w*w-w-8)**4*(w*w-w-4)*(w*w+w-16)*(w*w+w-14)*(w*w+w-10)*(w*w+w-8)*(w*w+w-4)
 assert aug(M,rhs,[1,2,3,4])==num/den
 assert factorint(58445914963968)=={2:35,3:5,7:1}
 b,a=oldb,olda
 print('PASS zero-centroid G=0 b>=6 compatibility',flush=True)

def zero_five():
 V,U=sp.symbols('w u');A=5+V;B=5;Q=V*V+V+2
 def mod(x):
  n,d=sp.fraction(sp.cancel(x));return sp.factor(sp.rem(sp.expand(sp.rem(n,Q,V)*sp.invert(sp.rem(d,Q,V),Q,V)),Q,V))
 def weight(j,t,l,side):
  N=A+B-1-j;i=A-1-t;y=B-j+t
  return mod(sp.rf(N,l)*(i-y+(l if side==0 else -l))/sp.rf((i if side==0 else y)+1,l))
 def eqs(j,C):
  @lru_cache(None)
  def R(l,h,k):
   if l==0:return 1
   if l<h:return 0
   return mod(sum(x*R(l-r,h,k) for r,x in enumerate(C[k]) if 0<r<=l))
  return [mod((V+j-1-2*t)*C[2][j]+sum(C[2][j-l]*weight(j,t,l,k)*R(l,h,k) for l in range(1,j+1) for k,h in enumerate((t+1,j-t)) if l>=h)) for t in range(max(0,j-B),j)]
 C=[[0,0,U],[0,0],[1]]
 for j in range(1,7):
  sides=[];xs=[]
  for k in range(3):
   if j>5 and k==1:continue
   if len(C[k])<=j:
    x=sp.Symbol(f'x{k}{j}');C[k].append(x);xs.append(x);sides.append(k)
  M,rhs=sp.linear_eq_to_matrix(eqs(j,C),xs);M=M.applyfunc(mod);rhs=rhs.applyfunc(mod);n=len(xs)
  d=mod(M[:n,:].det())
  for i,k in enumerate(sides):
   X=M[:n,:].copy();X[:,i]=rhs[:n,:];C[k][j]=mod(X.det()/d)
  if j<=5:assert not any(eqs(j,C))
 L=[3146523*V+2564857,35570893*V+45910687,14074351*V+71014869]
 expect=[0,0,-27*U**3*L[0]/18037712,-9*U**3*L[1]/18037712,-9*U**3*L[2]/9018856]
 assert all(mod(x-y)==0 for x,y in zip(eqs(6,C),expect))
 for cs in C:
  for x in cs:
   for c in sp.Poly(x,V,U).coeffs():assert set(factorint(int(sp.denom(c))))<={2,3,5,7,11}
 norms=[int(resultant(Q,x,V)) for x in L]
 assert norms==[18309323867296,3005283903613376,4439798138704544]
 assert set(factorint(gcd(gcd(*norms[:2]),norms[2])))=={2,7,11,29,37}
 for p,expected in [(29,[7]),(37,[8])]:
  ws=[x for x in range(3,p-10) if (x*x+x+2)%p==0];assert ws==expected
  assert all(any(int(l.subs(V,x))%p!=0 for l in L) for x in ws)
 print('PASS zero-centroid G=0 b=5 residual norms and finite checks',flush=True)

if __name__=='__main__':
 rank();generic();zero_large();zero_five();print('PASS complete nonsingular all-size certificate')
