"""Exact all-order four-step diagonal real-rootedness certificate.
Requires Python 3 and SymPy. No floating-point root finding or finite parent cutoff.
Run from the directory containing endpoint_symbolic112.py and endpoint_hermite112.py.
"""
from endpoint_hermite112 import P, coeffs, hermite, det, prod
from endpoint_symbolic112 import allfamilies, weakparts
from itertools import combinations
from collections import Counter
from math import factorial
import sympy as sp

q=sp.Symbol('q')
def power_form(p, X):
 return sp.expand(sum(c*sp.prod(sp.prod(X[t]-i for i in range(k))/sp.Integer(factorial(k)) for t,k in enumerate(K)) for K,c in p.c.items()))
def nn(p,X):
 return all(c>=0 for c in sp.Poly(p,*X).coeffs()) if X else p>=0

def physical_states(m):
 if not m:yield ();return
 for tail in physical_states(m-1):
  # enumerate ascending deficits independently of the chamber generator
  for v in range(tail[-1] if tail else 1,m+1):yield tail+(v,)

def to_high(H):
 m=len(H);return tuple(m+1-d+i for i,d in enumerate(reversed(H),1))
def to_def(S):
 m=len(S);return tuple(reversed([m+1-(p-i) for i,p in enumerate(S,1)]))
def literal(H,r):
 F={to_high(H):[1]}
 for j in range(1,r+1):
  G={}
  for S,p in F.items():
   for g in range(2*len(S)+1):
    z=sorted([u+2*(u>g) for u in S]+[g+1,g+2]);T=tuple(z[1:]);k=int(not S or g<S[0]);a=G.setdefault(T,[0]*(j+1))
    for i,c in enumerate(p):a[i+k]+=c
  F=G
 return {to_def(T):p for T,p in F.items()}
def small_cert():
 n=0
 for m in range(4):
  for H in physical_states(m):
   for T,p in literal(H,4).items():
    lo=next(i for i,v in enumerate(p) if v);hi=max(i for i,v in enumerate(p) if v);a=[P.const(v,0) for v in p[lo:hi+1]];d=len(a)-1
    if d>=2:
     h=hermite(a)
     for k in range(1,d+1):
      for S in combinations(range(d),k):assert det([[h[i][j] for j in S] for i in S]).at0()>=0,(H,T,p)
    n+=1
 return n

def certify():
 f,paths=allfamilies(4);status=Counter();constraint_shapes=Counter();small=small_cert()
 for sig,v in f.items():
  a,ae,at=coeffs(v);d=len(a)-1
  if d<2:status['trivial']+=1;continue
  assert a[0].at0()>0 and a[-1].at0()>0 and all(p.nn() for p in a)
  H=hermite(a); ps=[det([row[:k] for row in H[:k]]) for k in range(2,d+1)]
  if all(p.nn() and p.at0()>0 for p in ps[:-1]) and ps[-1].nn():status['Hermite',d]+=1;continue
  X=sp.symbols('x:'+str(a[0].n));p=sum(power_form(z,X)*q**j for j,z in enumerate(a));c,fs=sp.factor_list(p);assert sp.expand(c*sp.prod(z**e for z,e in fs)-p)==0
  if all(sp.degree(z,q)<=2 and (sp.degree(z,q)<2 or nn(sp.discriminant(z,q),X)) for z,e in fs):
   status['factor',d]+=1;continue
  # These four chambers depend on every gap variable and on x=extra cutoff multiplicity.
  orig,dh,dl,dx,dc=sig;ng=sum(len(g)+1 for g in dx);assert ae[0]==0 and at==list(range(ng)) and len(orig)==1
  base=4-len(orig)-sum(map(len,dx));U=sp.symbols('u:'+str(ng));V=sp.symbols('v:'+str(ng));Y=sp.symbols('y:'+str(len(ae)-1));vars=U+V+Y
  for bs in weakparts(base,ng):
   S={X[0]:sum(U)};S.update({X[j+1]:Y[j] for j in range(len(Y))});S.update({X[len(ae)+j]:bs[j]+U[j]+V[j] for j in range(ng)})
   for k,h in enumerate(ps):
    poly=sp.expand(power_form(h,X).subs(S,simultaneous=True))
    if nn(poly,vars) and (k==len(ps)-1 or poly.subs(dict.fromkeys(vars,0))>0):continue
    # Exceptional quadratic: after factoring (1+y)^2, its discriminant is
    # (u-5)^2 + 144 + 9*v^2 + 6*u*v + 114*v.
    assert d==2 and ng==1 and len(Y)==1 and bs==(3,) and k==0
    u,z,y=U[0],V[0],Y[0]
    assert sp.expand(poly-(1+y)**2*((u-5)**2+144+9*z*z+6*u*z+114*z))==0
   constraint_shapes[(d,ng)]+=1
  status['capacity',d]+=1
 print('paths',paths,'families',len(f),'small literal fibers',small)
 print('certificate classes',sorted(status.items(),key=str),'capacity covers',sorted(constraint_shapes.items()))
 assert paths==86400 and len(f)==8296 and sum(status.values())==8296
 assert status['trivial']==6360 and sum(v for k,v in status.items() if isinstance(k,tuple) and k[0]=='Hermite')==1905
 assert sum(v for k,v in status.items() if isinstance(k,tuple) and k[0]=='factor')==27
 assert sum(v for k,v in status.items() if isinstance(k,tuple) and k[0]=='capacity')==4
 print('PASS: every four-step endpoint polynomial is real-rooted')
 return f

if __name__=='__main__':certify()
