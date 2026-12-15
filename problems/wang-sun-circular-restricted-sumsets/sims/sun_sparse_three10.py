"""Sparse larger-list cycles: complete zero-profile search when one larger degree <=B."""
from sun_moment_criterion10 import trace,criterion,last_roots
from math import isqrt
from collections import Counter
from itertools import product

def roots(A,B,C):
 if A==0:
  if B==0:
   assert C!=0
   return []
  return [-C//B] if C%B==0 and -C//B>=2 else []
 D=B*B-4*A*C
 if D<0:return []
 k=isqrt(D)
 if k*k!=D:return []
 return sorted({x//(2*A) for x in (-B-k,-B+k) if x%(2*A)==0 and x//(2*A)>=2})

def profiles(cap):
 found=set()
 # a = smaller degree next to binary; a=2,3 handled analytically.
 # if a>=4, T(a-2)>0>T(a-1), T(c)<0<T(c+1) for c>=3a.
 for a in range(4,cap+1):
  for c in range(a,3*a):
   # T(1,a,b,c) as quadratic in b.
   A=a*c-a-c
   B=-a*a*c+a*a-a*c*c+3*a*c+c*c
   C=a*c*(a*c-2*a-2*c+3)
   for b in roots(A,B,C):
    ds=(1,a,b,c);assert trace(ds)==0;found.add(ds)
 # If opposite degree b<=cap, a<=2b+2 (by positive shift).
 for b in range(2,cap+1):
  for a in range(4,2*b+3):
   for c in last_roots((1,a,b)):
    if c>=a:
     ds=(1,a,b,c);assert trace(ds)==0;found.add(ds)
 return sorted(found)
if __name__=='__main__':
 import sys,time
 B=int(sys.argv[1]) if len(sys.argv)>1 else 1000
 st=time.time();P=profiles(B);print('cap',B,'orbits',len(P),'max degree',max(map(max,P),default=0),'enumeration seconds',time.time()-st,flush=True)
 C=Counter();ex={}
 for d in P:
  t=criterion(d);assert isinstance(t,str) and t not in ('top','small'),(d,t)
  C[t]+=1;ex.setdefault(t,d)
 print('criterion',C,'examples',ex,'seconds',time.time()-st,flush=True)

def symbolic_checks():
 import sympy as sp
 from functools import reduce
 a,b,c,u,v,w,k=sp.symbols('a b c u v w k')
 M=lambda d:sp.Matrix([[d,-1],[d*(d-1),-d]])
 def mat(ds):return reduce(lambda x,y:x*y,map(M,ds),sp.eye(2))
 def T(ds):return sp.expand(sp.trace(mat(ds)))
 def positive(p,vs,strict=True):
  p=sp.Poly(p,*vs)
  assert all(q>=0 for q in p.coeffs())
  if strict:assert p.TC()>0

 P=T((1,a,b,c));assert sp.expand(P-((a*c-a-c)*b*b+(-a*a*c+a*a-a*c*c+3*a*c+c*c)*b+a*c*(a*c-2*a-2*c+3)))==0
 # unbounded family and two root intervals
 assert sp.factor(P.subs(a,3))==(b-c)*(2*b*c-3*b-3*c+9)
 assert sp.expand(P.subs(a,2)-(b*b*(c-2)+b*(-c*c+2*c+4)-2*c))==0
 for q in (P.subs(b,c+1),P.subs(b,a-2),-P.subs(b,a-1)):
  positive(q.subs(c,3*a+v).subs(a,4+u),(u,v))
 assert sp.expand(P.subs(b,c)-a*c*(3-a))==0
 positive(P.subs({a:2*b+3+u,c:2*b+3+v}).subs(b,w+2),(u,v,w))
 d=(1,3,k,k)
 def shift(e,*js):
  e=list(e)
  for i,t in js:e[i]+=t
  return e
 A=sp.Matrix([[T(shift(d,(i,-1),(j,1))) for j in range(4)] for i in range(4)])
 assert sp.factor(A.det())==-384*k*(k-2)*(2*k-5)*(2*k+1)
 rows=[]
 for i,j in [(0,1),(0,2),(0,3),(1,1),(1,2)]:
  e=shift(d,(i,-1),(j,-1));rows.append([T(shift(e,(z,2)))/((e[z]+1)*(e[z]+2)) for z in range(4)]+[-T(e)])
 R=sp.Matrix(rows);h=2*k**4-12*k**3+15*k**2-11*k-12
 want=16*(k-1)*(k*k-5*k+7)*h/((k+1)**2*(k+2)**2)
 assert sp.cancel(R.det(method='domain-ge')-want)==0
 assert [h.subs(k,t) for t in (3,4)]==[-72,-72]
 positive(h.subs(k,u+5),(u,));positive((k*k-5*k+7).subs(k,u+3),(u,))
 # Six-factor bad cut classification via last diagonal.
 Q=mat((1,a,b,1,c,1));L=(b-1)*c*(c-2)-b*(c-1)
 assert sp.expand(Q[1,1]+a*((a-b)*L+c*(c-2)))==0
 assert Q[0,0].subs(a,b).subs(c,2)==2*b
 assert [Q[0,0].subs({a:x,b:y,c:3}) for x,y in [(5,2),(5,6)]]==[24,-36]
 # Alternating three larger lists: trace only zero at (3,3,3),(3,6,6).
 S=T((1,a,1,b,1,c));assert sp.expand(S-S.xreplace({a:b,b:a}))==0 and sp.expand(S-S.xreplace({b:c,c:b}))==0
 positive(-S.subs({a:u+4,b:v+4,c:w+4}),(u,v,w))
 assert sp.expand(S.subs({a:2,b:2})+4*(c-1))==0
 assert sp.expand(S.subs({a:2,b:3})-(3*c*c-13*c+6))==0
 positive(S.subs({a:2,b:v+4,c:w+4}),(v,w))
 assert sp.expand(S.subs({a:3,b:3})-3*c*(c-3))==0
 positive(S.subs({a:3,b:4,c:w+4}),(w,))
 assert sp.expand(S.subs({a:3,b:5})-(-3*c*c+29*c-30))==0
 N=sp.Poly(-S.subs({a:3,b:v+6,c:w+6}),v,w);assert N.TC()==0 and all(q>0 for q in N.coeffs()) and N.coeff_monomial(v)>0 and N.coeff_monomial(w)>0
 for d in [(1,3,1,3,1,3),(1,3,1,6,1,6),(1,2,2,3),(1,3,2,2)]:assert trace(d)==0 and isinstance(criterion(d),str)
 # Seven factors cannot be diagonal: last off-diagonal restricts to five triples.
 U=mat((1,a,1,b,1,c,1));F=u*w*(v*v+v-1)-(v+1)*(u+w)+1
 assert sp.expand(U[1,0].subs({a:u+2,b:v+2,c:w+2})+(u+2)*(w+2)*F)==0
 triples=[(2,2,3),(3,2,2),(5,3,7),(7,3,5),(3,4,3)]
 assert [U[0,1].subs(dict(zip((a,b,c),t))) for t in triples]==[4,4,-21,-21,-3]
 # Cone conjugation, also one size-three list among degrees >=4.
 H=sp.Matrix([[1,1],[1,2]]);Z=H.inv()*(-M(1)*M(a))*H
 target=sp.Matrix([[a*a-4*a+2,(a-4)*(a-1)],[a-1,a-2]])
 assert (Z-target).applyfunc(sp.expand)==sp.zeros(2)
 assert target.subs(a,2)==sp.Matrix([[-2,-2],[1,0]])
 print('symbolic sparse-cycle identities PASS',flush=True)

if __name__=='__main__':symbolic_checks()
