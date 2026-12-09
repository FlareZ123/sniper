"""Exact certificate of the weight-sensitive Popoviciu tail theorem.
Run next to sharp-popoviciu-tail-agent7.py, Python 3 + SymPy 1.14.
All shared stationarity and sign routines are reused from that certificate.
"""
import importlib.util
import sys
from pathlib import Path
from functools import reduce
from itertools import combinations
from fractions import Fraction as F
from math import gcd
import sympy as sp
p=Path(__file__).with_name('sharp-popoviciu-tail-agent7.py')
if not p.exists(): p=Path(__file__).with_name('sharp_popoviciu_tail.py')
spec=importlib.util.spec_from_file_location('popoviciu_base',p)
m=importlib.util.module_from_spec(spec);sys.modules[spec.name]=m;spec.loader.exec_module(m)
Z,ONE,A,B=m.Z,m.ONE,m.A,m.B
add,sub,mul,scale,neg,psum=m.add,m.sub,m.mul,m.scale,m.neg,m.psum
det3,cp=m.det3,m.cp

def quadratic_check():
 x,y=m.x,m.y;w=[x,y,1-x-y];rho=2*x/(2-x-y);M=sp.zeros(2)
 for i,j,k in [(0,1,2),(1,0,2),(2,0,1)]:
  v=sp.Matrix([int(j==0)-int(k==0),int(j==1)-int(k==1)])
  M+=w[j]*w[k]*(w[i]/(1-w[i])-rho)*(v*v.T)
 for z in [M[0,0],M.det()]:
  n,d=sp.cancel(z).as_numer_denom()
  fs=lambda q:tuple(sorted((i,j,int(c)) for (i,j),c in sp.Poly(q,x,y).terms()))
  assert m.signfac(fs(n))==m.signfac(fs(d))==1
 print('quadratic strict positivity PASS',flush=True)

def setup():
 c=sub(sub(ONE,A),B);s=add(A,B);D=sub(scale(ONE,2),s);w=[A,B,c];u=[sub(ONE,v) for v in w]
 I=[tuple(int(i==j) for j in range(3)) for i in range(3)];S=(1,1,1);pairs=[tuple(1-v for v in x) for x in I]
 L=reduce(mul,w+u+[D]);terms=[]
 def add_terms(v,t,d):
  for sign in [1,-1]:terms.append((tuple(sign*x for x in v),neg(t),d))
 for i,v in enumerate(I):add_terms(v,mul(w[i],s),reduce(mul,w[:i]+w[i+1:]+u+[D]))
 add_terms(S,s,L)
 for i,v in enumerate(pairs):add_terms(v,mul(u[i],s),neg(reduce(mul,w+u[:i]+u[i+1:]+[D])))
 for i,v in enumerate(I):add_terms(v,mul(w[i],D),neg(reduce(mul,[scale(A,2)]+w[:i]+w[i+1:]+u)))
 add_terms(S,D,reduce(mul,[scale(A,2)]+w+u))
 cons=[(S,Z)]
 planes=list(dict.fromkeys([(v,t) for v,t,d in terms]+cons))
 rays=set()
 for (a,A0),(b,B0),(c,C0) in combinations(planes,3):
  d=det3(a,b,c)
  if not d:continue
  cols=[cp(b,c),cp(c,a),cp(a,b)]
  z=tuple(scale(psum(scale(t,v[i]) for t,v in zip((A0,B0,C0),cols)),-m.sign(d)) for i in range(3))
  r=abs(d)
  g=reduce(gcd,[r]+[x for p in z for i,j,x in p]);z=tuple(tuple((i,j,x//g) for i,j,x in p) for p in z);r//=g
  rays.add(z+(((0,0,r),),))
 normals=list(dict.fromkeys(v for v,t in planes))
 for a,b in combinations(normals,2):
  p=cp(a,b);g=reduce(gcd,p)
  if g:
   for sign in [1,-1]:rays.add(tuple(((0,0,sign*x//g),) if x else Z for x in p)+(Z,))
 rays=sorted(rays)
 def evalray(r,v,t):return add(psum(scale(r[i],v[i]) for i in range(3)),mul(r[3],t))
 vals=[[evalray(r,v,t) for v,t,d in terms] for r in rays]
 cvs=[[evalray(r,v,t) for v,t in cons] for r in rays]
 return rays,vals,cvs,[d for v,t,d in terms],terms

def project(factors0):
 x,y=m.x,m.y
 fs=[m.poly(f).as_expr() for f in factors0]+[y-x,2*y+x-1]
 ps=[];proj=[]
 for f in fs:
  pp=sp.Poly(f,y)
  if pp.degree()==0:proj.append(f);continue
  proj.append(pp.LC());proj.append(sp.resultant(f,sp.diff(f,y),y));ps.append(f)
 for f,g in combinations(ps,2):proj.append(sp.resultant(f,g,y))
 aps=m.sample_intervals(proj,x,F(0),F(1,3));print('vertical intervals',len(aps),flush=True)
 cells=[]
 for a in aps:
  ar=sp.Rational(a.numerator,a.denominator);lo=a;hi=(1-a)/2
  bps=m.sample_intervals([f.subs(x,ar) for f in ps],y,lo,hi)
  for b in bps:cells.append((a,b))
 return cells

if __name__=='__main__':
 quadratic_check();m.setup=setup;m.project=project;m.main()
