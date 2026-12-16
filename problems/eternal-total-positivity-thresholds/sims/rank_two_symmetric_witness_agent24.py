"""Exact symmetric 6x6 witness. Assumes rank_two_allrank_agent24 in same folder."""
from rank_two_allrank_agent24 import construct,minweight
import sympy as s
from math import factorial
from itertools import combinations,permutations

def witness(n=5):
 k=n-1;A,N,C,mu,nu,t0=construct(n)
 h=s.Rational(1,10**6);z,u,v,t=s.symbols('z u v t')
 nodes=[h*s.Rational(i,n) for i in range(n+1)]
 B=nu-mu;S=sum(s.Rational(i,n) for i in range(n));aa=mu-B*S
 f=sum(z**j/s.factorial(j) for j in range(2,k))+aa*z**k+B/h*z**(k+1)
 print('mu,nu,A,B,h',mu,nu,aa,B,h,flush=True)
 # exact uniform mixed jets for every lower order r<=n-1 on [0,h]^2
 fder=[s.expand(s.diff(f,z,j).subs(z,h*u)/s.factorial(j)) for j in range(1,k)]
 def coeffvec(i,j,r):
  p=s.Poly(z**i*sum(fder[l-1]*z**l for l in range(1,r))**j,z)
  return [s.expand(p.nth(m)) for m in range(1,r)]
 for r in range(2,n):
  H=s.zeros(r-1)
  for i in range(r):
   for j in range(r-i):
    if i+j==0:continue
    w=s.Matrix(coeffvec(i,j,r));q=w.subs(u,v)
    H+=w*q.T*t**(i+j)/factorial(i)/factorial(j)
  expr=0
  for pi in permutations(range(r-1)):
   a=(-1)**sum(pi[i]>pi[j] for i in range(r-1) for j in range(i+1,r-1))
   for i in range(r-1):a*=H[i,pi[i]]
   if a!=0:expr+=s.expand(a)
  P=s.Poly(expr,t,u,v);m=minweight(r);D=r*(r-1)//2
  cs={d:P.coeff_monomial(t**d) for d in range(m,D+1)}
  assert all(c>=0 for c in cs.values()) and cs[m]>0 and cs[D]>0
  E=sum(abs(c) for (a,b,c0),c in P.terms() if b+c0>0)
  assert all(a>=m for (a,b,c),co in P.terms())
  assert E<min(cs[m],cs[D])
  print('r',r,'uniform exact jet coeff error/min',float(E/min(cs[m],cs[D])),'PASS',flush=True)
 F=[f.subs(z,x) for x in nodes]
 d=0;remain=n;fixed=[]
 while remain>d+1:
  fixed += [(i,d-i) for i in range(d+1)];remain-=d+1;d+=1
 sets=[fixed+list(ss) for ss in combinations([(i,d-i) for i in range(d+1)],remain)]
 tuples=list(combinations(range(n+1),n));vects=[]
 for S in sets:
  dets=[s.Matrix([[nodes[idx]**i*F[idx]**j for i,j in S] for idx in I]).det(method='domain-ge') for I in tuples]
  w=s.Rational(1,s.prod(factorial(i)*factorial(j) for i,j in S));vects.append((w,dets))
 for i in range(n+1):
  for j in range(n+1):
   assert sum(w*ds[i]*ds[j] for w,ds in vects)>0
 print('all n-minor leading coeffs positive',len(tuples)**2,'PASS',flush=True)
 # exact Taylor truncation of cross minor first n vs last n nodes at t0
 logmat=[[nodes[i]*nodes[j]+F[i]*F[j] for j in range(1,n+1)] for i in range(n)]
 Z=[[t0*x for x in row] for row in logmat];zmax=max(abs(x) for row in Z for x in row);assert zmax<=1
 D=30
 def trunc(z):return sum(z**i/factorial(i) for i in range(D+1))
 M=s.Matrix([[trunc(z) for z in row] for row in Z]);delta=M.det(method='domain-ge');err=factorial(n)*n*3**(n-1)*3*zmax**(D+1)/factorial(D+1)
 assert delta+err<0
 print('exact negative target n-minor',float(delta),'error (exact bound, float may underflow)',float(err),'PASS',flush=True)
if __name__=='__main__':witness()
