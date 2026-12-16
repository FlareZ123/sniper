"""Exact polynomial relation certificate over Z[c]/minimal polynomial."""
from functools import lru_cache
from math import gcd
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

class Field:
 def __init__(self,p):
  # c precedes x for efficient reduction by the monic minimal polynomial.
  self.R,self.c,self.x=ring('c,x',ZZ);R,c,x=self.R,self.c,self.x
  self.p=p;self.Cs=[R(2),c];self.Ss=[R.zero,R.one]
  for k in range(2,(p-1)//2+1):self.Cs.append(c*self.Cs[-1]-self.Cs[-2])
  m=(p-1)//2;self.f=R((-1)**m)+sum(((-1)**(m+k)*self.Cs[k] for k in range(1,m+1)),R.zero)
  for k in range(m+1,2*p+1):self.Cs.append(self.red(c*self.Cs[-1]-self.Cs[-2]))
  for k in range(2,2*p+1):self.Ss.append(self.red(c*self.Ss[-1]-self.Ss[-2]))
 def red(self,a):return a.rem(self.f)
 def C(self,k):return self.Cs[k%(2*self.p)]
 def S(self,k):return self.Ss[k%(2*self.p)]
 def mul(self,a,b):return self.red(a*b)
 def stripcontent(self,P):
  if not P:return P
  g=gcd(*P.values());return P.quo_ground(g) if g>1 else P
 def divide_linear(self,P,A,B):
  # Pseudodivision by B*x-A (with A,B in Z[c]/f). Return quotient
  # times a nonzero power of B iff the remainder vanishes exactly.
  d=P.degree(self.x)
  if d<=0:return None
  coeff=[self.R.zero for _ in range(d+1)]
  for (i,j),a in P.items():coeff[j][(i,0)]=a
  Q=self.R.zero;s=coeff[d];power=self.R.one
  for j in range(d-1,-1,-1):
   power=self.mul(power,B);Q=self.red(Q*B+s*self.x**j)
   s=self.red(s*A+coeff[j]*power)
  if s:return None
  return self.stripcontent(Q)

class Triangle:
 def __init__(self,F,a,b):
  self.F=F;C=F.C;x=F.x;R=F.R;self.u=C(a+b);self.v=C(a-b)
  self.D=F.red((x-self.u)*(self.v-x))
  self.fac=(2*C(b)-C(a)*x,2*x-F.mul(C(a),C(b)),2*C(a)-C(b)*x)
 def mul(self,P,Q):
  A,B=P;C,D=Q;f=self.F
  return f.red(A*C-self.D*B*D),f.red(A*D+B*C)
 @lru_cache(None)
 def power(self,i,n):
  R=self.F.R
  if n==0:return R.one,R.zero
  a,b=self.power(i,abs(n)-1);p=self.mul((a,b),(self.fac[i],R(2)))
  return p if n>0 else (p[0],-p[1])
 @lru_cache(None)
 def prod(self,h0,h1,h2):return self.mul(self.mul(self.power(0,h0),self.power(1,h1)),self.power(2,h2))

class Quad:
 def __init__(self,p,aa):
  F=self.F=Field(p);a,b,c,d=[p-aa[(j+1)%4] for j in range(4)]
  self.T=Triangle(F,a,b);self.U=Triangle(F,d,c)
  C,S=F.C,F.S;R=F.R;red=F.red
  self.constraints=[(red(2*(C(b)*S(d)+C(c)*S(a))),red(C(a)*S(d)+C(d)*S(a))),(red(2*(C(a)*S(c)+C(d)*S(b))),red(C(b)*S(c)+C(c)*S(b)))]
  self.roots=[(z,R.one) for z in [R(2),R(-2),self.T.u,self.T.v,self.U.u,self.U.v]]+[(A,B) for A,B in self.constraints if B]
 def poly(self,h):
  T,U=self.T,self.U;F=self.F;A,B=T.prod(h[0],h[1],h[2]);C,D=U.prod(h[0],h[3],h[2]);X=F.mul(B,C);Y=F.mul(A,D)
  return F.stripcontent(F.red(T.D*X*X-U.D*Y*Y))
 def reduced(self,h):
  F=self.F;x=F.x;P=self.poly(h)
  if not P:return P
  for A,B in self.roots:
   while P.degree(x)>0:
    Q=F.divide_linear(P,A,B)
    if Q is None:break
    P=Q
  return P

