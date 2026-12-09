"""Exact finite and dyadic-tail data certificates for rectangular random MSTs.
Usage: python3 mst_rectangular_many.py {exact|data} first_m last_m
See ../im-results/rectangular-twelve-agent24.md. SymPy only.
"""
import sympy as s
from collections import Counter
from math import factorial, lcm, ceil
from fractions import Fraction as F
from functools import lru_cache
import sys
z=s.symbols('z')
@lru_cache(None)
def parts(n,k=1):
 if n==0:return ((),)
 return tuple((i,)+p for i in range(k,n+1) for p in parts(n-i,i))
def multiplicity(p):
 return factorial(sum(p))//s.prod(factorial(k) for k in p)//s.prod(factorial(v) for v in Counter(p).values())
@lru_cache(None)
def groups(m):
 out=[]
 for p in parts(m):
  if len(p)<2:continue
  nu=int(multiplicity(p)*(-1)**(len(p)-2)*factorial(len(p)-2))
  b=s.expand(sum(z**(m-k) for k in p)-(len(p)-1)*z**m)
  f=s.cancel((b*b-b.subs(z,z*z))/(z*s.diff(b,z)))
  q=s.cancel((s.diff(b,z)-b/z-s.diff(f,z))/s.diff(b,z))
  K=m*(m-1)-sum(k*k for k in p)
  qp=s.factor(s.diff(q,z));q1=q.subs(z,1)
  out.append((p,nu,b,q,qp,q1,K))
 assert sum(t[1] for t in out)==m-1
 return out
def coeff(p):
 return list(map(int,reversed(s.Poly(p,z).all_coeffs())))
def sparse(p):return [(i,x) for i,x in enumerate(coeff(p)) if x]
def mul(p,q):
 r=[0]*(len(p)+q[-1][0])
 for i,c in q:
  for j,d in enumerate(p):r[i+j]+=c*d
 return r
def nthreshold(m):return max(32,(m-1)**2+1)
def exact_range(m,n0):
 L=lcm(*range(1,m*n0+1));weights=[0]+[L//k for k in range(1,m*n0+1)]
 def integ(p):
  assert p[0]==0
  return sum(c*weights[i] for i,c in enumerate(p) if i)
 X=[0]*(n0+1);Y=X.copy();Z=X.copy()
 for p,nu,b,q,qp,q1,K in groups(m):
  B=sparse(b);B2=[(2*i,c) for i,c in B];old2=[1];old=mul(old2,B)
  for n in range(2,n0+1):
   new=mul(old,B)
   if n>=m:
    J=integ(new);J2=integ(mul(old2,B2));X[n]+=nu*J;Y[n]+=nu*(J-J2);Z[n]+=nu*K*J
   old2,old=old,new
 gaps=[]
 for n in range(m,n0+1):
  R=m+n-1;pp=F(R,m*n)**2
  A=2*(m-1)+F(-2*n*X[n]+2*n*(n-1)*Y[n],L)
  Wr=F(n*(n+2*m-3),m)+A;Wc=2*(m-1)+F(2*Z[n],L)
  gap1=m*n*(n-1)*pp-Wr;gap2=m*n*(m-1)*pp-Wc
  gap3=m*n*(m-1)*(n-1)*pp-R*(R-1)+Wr+Wc
  assert min(gap1,gap2,gap3)>0,(m,n,gap1,gap2,gap3)
  gaps.append(min(gap1,gap2,gap3))
 print('PASS exact',m,m,n0,'minimum wedge gap lower (milliths)',int(1000*min(gaps)),flush=True)
def data(m):
 G=groups(m);n0=nthreshold(m);A0=2*sum(nu*q1 for p,nu,b,q,qp,q1,K in G)
 tr=F((m-1)*((m-3)*n0-(m-1)),m*n0)
 td=F((m-1)*((m-1)**2-3*n0),m*n0)
 cap=min(tr-F(A0),F(A0)-td)/2;assert cap>0 and n0>(m-1)**2
 tail=F(0);out=[]
 def poly(p):
  c=coeff(p);return [len(c),*c]
 def rat(p):
  num,den=s.fraction(s.cancel(p));a=coeff(num);d=coeff(den)
  if d[0]<0:a=[-x for x in a];d=[-x for x in d]
  sc=max(abs(x).bit_length() for x in a+d)
  return [sc,len(a),*a,len(d),*d]
 for p,nu,b,q,qp,q1,K in G:
  D=s.cancel((1-b)/(1-z)**2);E=s.cancel(s.diff(b,z)/(1-z))
  num,den=s.fraction(s.cancel(qp));a=coeff(num);d=coeff(den)
  if d[0]<0:a=[-x for x in a];d=[-x for x in d]
  assert all(x>=0 for x in d) and d[0]>0
  tail+=abs(nu)*F(sum(map(abs,a)),d[0])
  out.append([nu,*poly(D),*poly(E),*rat(qp),*rat(s.diff(qp,z)),*rat(s.diff(qp,z,2))])
 S=10**9;tail*=F(7,16)**n0
 print(m,n0,len(G),int(cap*S),ceil(tail*S),flush=True)
 for row in out:print(*row,flush=True)
if __name__=='__main__':
 assert len(sys.argv)==4 and sys.argv[1] in ('exact','data')
 for m in range(int(sys.argv[2]),int(sys.argv[3])+1):
  if sys.argv[1]=='exact':exact_range(m,nthreshold(m))
  else:data(m)
