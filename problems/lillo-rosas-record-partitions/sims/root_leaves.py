#!/usr/bin/env python3
"""Exact root-leaf extension inversion of mean profile and record PGF.
Small actual trees are tested independently; huge L tested through the
closed polynomial formulas, not by constructing huge trees.
"""
from collections import Counter
from fractions import Fraction as F
from math import factorial, prod, comb
from check import size, trees, clusters, profile, record_poly
from factors import counts, mul

def poly_add(a,b):
 c=Counter(a);c.update(b);return {p:x for p,x in c.items() if x}

def poly_scale(a,k):return {p:x*k for p,x in a.items() if x*k}

def pmul(a,b):
 c=Counter()
 for (i,j),x in a.items():
  for (k,l),y in b.items():c[i+k,j+l]+=x*y
 return {p:x for p,x in c.items() if x}

def evaluate(a,x,y):return sum(c*x**i*y**j for (i,j),c in a.items())

def spec(a,x):
 c=Counter()
 for (i,j),v in a.items():c[j]+=v*x**i
 return {j:v for j,v in c.items() if v}

def univar(a,y):return sum(x*y**j for j,x in a.items())

def add_leaves(t,L):return tuple(sorted(t+((),)*L))

def extend_product(n,a,b):
 # L first variable, m second. One cluster-size/boundary contribution.
 c={(0,0):1}
 for i in range(a+b+1,n+1):c=pmul(c,{(1,0):1,(0,0):i})
 for i in range(1,a):c=pmul(c,{(0,1):1,(0,0):-i})
 for i in range(1,b+1):c=pmul(c,{(1,0):1,(0,1):-1,(0,0):a+i})
 return c

def mean_poly(t):
 n=size(t);p={}
 for (a,b),c in clusters(t):p=poly_add(p,poly_scale(extend_product(n,a,b),c))
 return p

def interp(xs,ys):
 # Ordinary integer/rational coefficients from distinct points.
 p=[F(0)]*len(xs)
 for i,x in enumerate(xs):
  q=[1];den=1
  for j,z in enumerate(xs):
   if i!=j:q=mul(q,[-z,1]);den*=x-z
  for j,c in enumerate(q):p[j]+=F(c*ys[i],den)
 assert all(v.denominator==1 for v in p)
 return [int(v) for v in p]

def digits(a,L,d):
 q=[]
 for _ in range(d+1):
  a,r=divmod(a,L)
  if r>L//2:a+=1;r-=L
  q.append(r)
 assert not a
 return q

def decode_coeffs(coeff,L,degree):
 return {(i,j):v for j,c in enumerate(coeff) for i,v in enumerate(digits(c,L,degree)) if v}

def decode_clusters(p,n):
 c={};r=p.copy()
 for d in range(n,0,-1):
  for a in range(1,d+1):
   b=d-a
   # lower d contributions vanish when L=-d; higher d already removed.
   # divide only evaluated factors from i=d+1..n.
   val=evaluate(r,-d,a)
   den=factorial(n-d)*factorial(a-1)*(-1)**b*prod(range(a,a+b))
   v=F(val,den);assert v.denominator==1 and v>=0
   if v:c[a,b]=int(v);r=poly_add(r,poly_scale(extend_product(n,a,b),-v))
 assert not r
 return c

def conditional_children(t):
 a={(0,0):F(1)}
 for ch in t:a=pmul(a,dict(record_poly(ch)))
 return a

def transformed_children(t):
 # N! (1-t)^N G((y-t)/(1-t),t); variables y,t.
 N=size(t)-1;d={}
 for (a,r),c in conditional_children(t).items():
  term={(0,r):c*factorial(N)}
  for _ in range(a):term=pmul(term,{(1,0):1,(0,1):-1})
  for _ in range(N-a):term=pmul(term,{(0,0):1,(0,1):-1})
  d=poly_add(d,term)
 assert all(v.denominator==1 for v in d.values()) and max((j for i,j in d),default=0)<=N
 return {p:int(v) for p,v in d.items()}

def record_num(d,N):
 p={}
 for (j,t),v in d.items():
  a={(0,t):v}
  for i in range(N+1):
   if i!=j:a=pmul(a,{(1,0):1,(0,0):i+1})
  p=poly_add(p,a)
 return p

def recover_d(p,N):
 ans={}
 for j in range(N+1):
  den=prod(i-j for i in range(N+1) if i!=j)
  for r,v in spec(p,-j-1).items():
   q=F(v,den);assert q.denominator==1
   if q:ans[j,r]=int(q)
 return ans

def check(t):
 n=size(t);N=n-1
 # independent actual beta profiles at modest L.
 L=max(2*n-1,2)
 pp=mean_poly(t);a=profile(add_leaves(t,L));fac=prod(range(L+1,L+n+1))
 if n>=2:
  for m in range(n,L+1):assert a[m]*fac==evaluate(pp,L,m)
 # huge L mean decoder, exact formula input.
 B=(2*(n+2))**(n-1);L=2*B+2*n+1
 vals=[evaluate(pp,L,m) for m in range(n,2*n)]
 p=decode_coeffs(interp(list(range(n,2*n)),vals),L,n-1)
 assert p==pp and decode_clusters(p,n)==dict(clusters(t))
 # record PGF from actual integer peeling for modest L; low block formula.
 d=transformed_children(t);q=record_num(d,N);L=max(N,1)
 if n<=7:
  a=[F(v,factorial(n+L)) for v in counts(add_leaves(t,L))][1:]
  b=mul(a,[(-1)**j*comb(n,j) for j in range(n+1)])
  den=factorial(N)*prod(range(L+1,L+N+2))
  assert all(b[r]*den==spec(q,L).get(r,0) for r in range(N+1))
 # huge L record decoder.
 B=factorial(N)*4**N*factorial(N+2);L=2*B+N+1
 c=spec(q,L);p=decode_coeffs([c.get(j,0) for j in range(N+1)],L,N)
 assert p==q and recover_d(p,N)==d
 return tuple(sorted(pp.items())),tuple(sorted(d.items()))

def main():
 import argparse
 pa=argparse.ArgumentParser();pa.add_argument('--n',type=int,default=8);a=pa.parse_args()
 tested=0
 for n in range(1,a.n+1):
  v=set();w=set()
  for t in trees(n):
   p,q=check(t);assert p not in v and q not in w;v.add(p);w.add(q);tested+=1
  print('through',n,'decoded',tested,flush=True)
 print('PASS: independent root-leaf extension identities and huge-L decoders',tested)
if __name__=='__main__':main()
