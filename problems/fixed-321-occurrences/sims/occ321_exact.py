"""Exact quadratic-field and factorial-polynomial conjecture certificates."""
import sys
from occ321 import *
from fractions import Fraction
import sympy as S
x,n=S.symbols('x n')
def pq(p,r):
 P,Q={},{}
 for e,c in p.items():
  for i in range(abs(e)+1):
   co=Fraction(2*c*comb(abs(e),i)*((-1)**i if e>=0 else 1),2**abs(e));h=i//2
   for j in range(h+1):
    E=2*r+1-max(e,0)+j
    D=Q if i%2 else P
    D[E]=D.get(E,0)+co*comb(h,j)*(-4)**j
 assert all(v.denominator==1 for d in (P,Q) for v in d.values())
 return {i:int(v) for i,v in P.items() if v},{i:int(v) for i,v in Q.items() if v}
def prodpoly(terms):
 f=S.Poly(1,n,domain='QQ')
 for t in terms:f*=S.Poly(t,n,domain='QQ')
 return f
def coeffrat(Q,r):
 # C_(n+k) / [(2n-r)! / ((n+2r+1)!(n-r)!)], summed exactly.
 A=S.Poly(0,n,domain='QQ');B=S.Poly(1,n,domain='QQ')
 for j,c in Q.items():
  k=2*r-j
  numer=[];denom=[]
  for a,b,v in [(2*k,-r,2),(2*r+1,k+1,1),(-r,k,1)]:
   if a>=b:numer.extend(v*n+i for i in range(b+1,a+1))
   else:denom.extend(v*n+i for i in range(a+1,b+1))
  u=prodpoly(numer);v=prodpoly(denom);g=S.gcd(u,v);u=u.exquo(g);v=v.exquo(g)
  A=A*v-c*u*B;B=B*v;g=S.gcd(A,B);A=A.exquo(g);B=B.exquo(g)
 return A,B
if __name__=='__main__':
 R=int(sys.argv[1]) if len(sys.argv)>1 else 12;L=polynomials(R)
 for r,p in enumerate(L):
  P,Q=pq(p,r);A,B=coeffrat(Q,r);gamma=sum(Fraction(c*d)*Fraction(2)**(d-1) for d,c in p.items())
  print('r',r,'deg',max(P),max(Q),'lead',P[max(P)],Q[max(Q)],'amplitude',gamma,'factorial denom',S.factor(B.as_expr()),flush=True)
  if r in (7,8):
   print('P',sorted(P.items()));print('Q',sorted(Q.items()));print('ratio numerator',A.as_expr());print('numer at 5,6',A.eval(5),A.eval(6));print('ratio denom',B.as_expr());print('Laurent',sorted(p.items()))
  if r==7:
   assert B.monic()==S.Poly((n-5)*(n-6),n,domain='QQ')
   assert A.eval(5) and A.eval(6)
  if r==8:
   assert (max(P),P[max(P)],max(Q),Q[max(Q)])==(21,4,20,-9)
