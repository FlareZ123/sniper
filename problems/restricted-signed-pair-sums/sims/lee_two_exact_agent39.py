#!/usr/bin/env python3
"""Exact profile certificate for the 6t and 7t cardinalities in C_(5t) x C5.
Generate with --generate, verify with --verify; only generation needs scipy.
"""
import argparse,json,math
from fractions import Fraction
from functools import reduce

def beta(i,j):return min(25,i+j-1,5*((i+4)//5+(j+4)//5-1))
def delta(a):return min(25,5*(2*((a+4)//5)-1))
def add(A,b,terms,rhs):
 row=[0]*len(A[0])
 for i,v in terms:row[i]+=v
 return A+[row],b+[rhs]

def constraints(q,a,k0,r):
 d=delta(a); nv=1+a+d-k0;A=[];b=[]
 def put(terms,rhs):
  row=[0]*nv
  for i,v in terms:row[i]+=v
  A.append(row);b.append(rhs)
 def s(j):return a+j-k0
 h0=(r-1)//2
 put([(0,-1)],-int(r==1));put([(1,1),(0,-50)],r);put([(a,-1)],-1)
 for i in range(1,a):put([(i+1,1),(i,-1)],0)
 put([(0,-50*q)]+[(i,1) for i in range(1,a+1)],q*r)
 put([(0,50*q)]+[(i,-1) for i in range(1,a+1)],-q*r)
 if a<25:put([(6,1),(0,-50)],r-1) # at least one fiber has <6
 put([(s(k0+1),1),(0,-25)],h0);put([(s(d),-1)],-1)
 for j in range(k0+1,d):put([(s(j+1),1),(s(j),-1)],0)
 for j in range(k0+1,d+1):
  for i in range(1,a+1):
   for v in range(1,i+1):
    if beta(i,v)<j or (i>1 and beta(i-1,v)>=j) or (v>1 and beta(i,v-1)>=j):continue
    put([(i,1),(v,1),(s(j),-2)],0)
 put([(0,50*k0-100*q)]+[(s(j),2) for j in range(k0+1,d+1)],(2*q-k0)*r+1+d-k0)
 # Change integer coordinates to residuals around an explicit recession profile.
 if a==10 and k0>=10:
  shift=[0]+[50]*5+[10*(q-5)]*5+[10*(q-5)]*(d-k0)
 elif a==25:
  shift=[0]+[2*q]*(a+d-k0)
 else:
  shift=[0]*nv
 for row in A:row[0]+=sum(row[i]*shift[i] for i in range(1,nv))
 return A,b

def cases():
 for q in (6,7):
  for a in range(q,26):
   for k0 in range(2*q+1):
    for r in range(1,50,2):
     if q*r%5!=1 or ((q*r-1)//5)%5>2:continue
     A,b=constraints(q,a,k0,r)
     yield [q,a,k0,r,'all'],A,b

def check_leaf(A,b,weights):
 if not weights:raise ValueError('empty Farkas certificate')
 z=[0]*len(A[0]);total=0
 for i,w in weights:
  if type(i) is not int or type(w) is not int or not 0<=i<len(A) or w<0:raise ValueError('invalid Farkas weight')
  total+=w*b[i]
  for j,v in enumerate(A[i]):z[j]+=w*v
 if any(z) or total>=0:raise ValueError('invalid Farkas identity')

def check_tree(A,b,tree,depth=0):
 if tree[0]=='F' and len(tree)==2:check_leaf(A,b,tree[1]);return 1,1,depth
 if tree[0]!='B' or len(tree)!=5:raise ValueError('invalid node')
 _,i,q,left,right=tree
 if type(i) is not int or type(q) is not int or not 0<=i<len(A[0]):raise ValueError('invalid split')
 X,y=add(A,b,[(i,1)],q);p=check_tree(X,y,left,depth+1)
 X,y=add(A,b,[(i,-1)],-q-1);r=check_tree(X,y,right,depth+1)
 return 1+p[0]+r[0],p[1]+r[1],max(p[2],r[2])

def verify(cert):
 roots=list(cases())
 if len(cert)!=len(roots):raise ValueError('root coverage')
 nodes=leaves=depth=0
 for (spec,tree),(expected,A,b) in zip(cert,roots):
  if spec!=expected:raise ValueError('root mismatch')
  n,l,d=check_tree(A,b,tree);nodes+=n;leaves+=l;depth=max(depth,d)
 print(f'PASS roots={len(roots)} nodes={nodes} Farkas_leaves={leaves} max_depth={depth}',flush=True)

def generate():
 import numpy as np
 from scipy.optimize import linprog
 def farkas(A,b):
  M=np.vstack([np.asarray(A,dtype=np.int64).T,b]);target=np.r_[np.zeros(len(A[0])),-1]
  res=linprog(np.ones(len(b)),A_eq=M,b_eq=target,bounds=(0,None),method='highs')
  if res.status!=0:raise RuntimeError(('dual failure',res.status))
  idx=[i for i,y in enumerate(res.x) if y>1e-10]
  def exact(rat):
   den=math.lcm(*(x.denominator for x in rat));ws=[int(x*den) for x in rat];g=reduce(math.gcd,ws,0)
   if not g:return None
   out=[[i,w//g] for i,w in zip(idx,ws) if w]
   try:check_leaf(A,b,out)
   except ValueError:return None
   return out
  out=exact([Fraction(float(res.x[i])).limit_denominator(10**7) for i in idx])
  if out is not None:return out
  import sympy as sp
  sol=sp.Matrix(M[:,idx]).gauss_jordan_solve(sp.Matrix(target.astype(int)))[0]
  out=exact([Fraction(int(x.p),int(x.q)) for x in sol])
  if out is None:raise RuntimeError('exact dual failure')
  return out
 def solve(A,b,depth=0):
  if depth>500:raise RuntimeError('depth')
  n=len(A[0]);res=linprog(np.zeros(n),A_ub=A,b_ub=b,bounds=[(None,None)]*n,method='highs')
  if res.status==2:return ['F',farkas(A,b)]
  if res.status!=0:raise RuntimeError(('primal status',res.status))
  fr=[(min(v-math.floor(v),math.ceil(v)-v),i) for i,v in enumerate(res.x)]
  if max(fr)[0]<1e-6:raise RuntimeError(('possible integer witness',res.x.tolist()))
  i=max(fr[1:],key=lambda z:(z[0],-z[1]))[1] if max(fr[1:])[0]>1e-6 else 0;q=math.floor(res.x[i]);X,y=add(A,b,[(i,1)],q);U,v=add(A,b,[(i,-1)],-q-1)
  return ['B',i,q,solve(X,y,depth+1),solve(U,v,depth+1)]
 cert=[]
 for spec,A,b in cases():
  try:tree=solve(A,b);check_tree(A,b,tree)
  except Exception as e:raise RuntimeError((spec,str(e))) from e
  cert.append([spec,tree])
 verify(cert);return cert

if __name__=='__main__':
 p=argparse.ArgumentParser();g=p.add_mutually_exclusive_group(required=True);g.add_argument('--generate');g.add_argument('--verify');args=p.parse_args()
 if args.generate:
  cert=generate()
  with open(args.generate,'w',encoding='utf-8') as f:json.dump(cert,f,separators=(',',':'))
 else:
  with open(args.verify,encoding='utf-8') as f:verify(json.load(f))
