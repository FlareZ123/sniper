#!/usr/bin/env python3
"""Uniform certificates for a nonconstant mass-one good fiber, Agent 1.

Exact RREF, Walsh, and branch routines adapted from AlignedPoolBranch113.py.
New placements: E=(4,5,8,12), exceptional type 4, 8, or 12; three exceptional
scalars sum to -1, with no opposite pair; all other scalars are 1.
All rational certificates transfer except the explicitly tracked primes.
Run without python -O. Standard library only.
"""
from fractions import Fraction as F
from itertools import product,combinations
from functools import lru_cache
from math import comb,gcd,lcm
from collections import Counter
from dataclasses import dataclass
import sys,time

E0=(4,5,8,9)
def hit(w,g):return (w&g).bit_count()%2

def kraw(n,j,k):return sum((-1)**h*comb(k,h)*comb(n-k,j-h) for h in range(max(0,j-(n-k)),min(j,k)+1))
def mul(xs):
 r=1
 for x in xs:r*=x
 return r
@dataclass(frozen=True)
class Variant:
 E:tuple
 groups:tuple # (type index,n, linear form with constant first)
 target:int=2
 @property
 def rows(self):return rowdata(self)
@lru_cache(None)
def rowdata(var):
 ns=[n for i,n,a in var.groups]; n=len(ns)
 rows=[]
 for k in product(*(range(v+1) for v in ns)):
  if k>tuple(v-x for v,x in zip(ns,k)):continue
  w=[sum(ki*a[j] for ki,(_,_,a) in zip(k,var.groups)) for j in range(len(var.groups[0][2]))];w[0]-=var.target
  rows.append((k,tuple(w)))
 return tuple(rows)
@lru_cache(None)
def profs(var):
 E=var.E; U=tuple(g for g in range(4,16) if g not in E);gs=var.groups
 rows=var.rows;ns=[n for i,n,a in gs];types=[i for i,n,a in gs]
 seen=set();out=[]
 for r in (3,2,1,0):
  for Q in combinations(U,r):
   G=[sum(hit(w,g) for g in U)-2*sum(hit(w,g) for g in Q) for w in range(16)]
   if min(G)<0:continue
   modes=tuple(j for j in product(*(range(n+1) for n in ns)) if sum(j)%2==r%2 and any(G[w]+sum(n-v if hit(w,E[i]) else v for n,v,i in zip(ns,j,types))<=4-r for w in range(16)))
   if (r%2,modes) in seen:continue
   seen.add((r%2,modes));mat=tuple(tuple(mul(kraw(n,jj,kk) for n,jj,kk in zip(ns,j,k)) for j in modes) for k,_ in rows)
   out.append((Q,mat))
 return tuple(sorted(out,key=lambda a:len(a[1][0])))

def prime_factors(n):
 n=abs(n);r=set();i=2
 while i*i<=n:
  if n%i==0:
   r.add(i)
   while n%i==0:n//=i
  i+=1
 if n>1:r.add(n)
 return r

# RREF on affine forms, variable columns first, constant last. Record primes
# where a pivot division could fail; proof tree covers all other primes.
def rref(forms, p=0):
 if not forms:return (),set()
 ex=set();bas={};d=len(forms[0]);order=list(range(1,d))+[0]
 for form in forms:
  v=[F(x) for x in form] if not p else [x%p for x in form]
  for j in order:
   if not v[j]:continue
   if j in bas:
    a=v[j];w=bas[j];v=[x-a*y for x,y in zip(v,w)] if not p else [(x-a*y)%p for x,y in zip(v,w)]
   else:
    a=v[j]
    if not p:
     ex|=prime_factors(a.numerator)|prime_factors(a.denominator);v=[x/a for x in v]
    else:
     a=pow(a,-1,p);v=[x*a%p for x in v]
    for i,w in list(bas.items()):
     a=w[j]
     if a:bas[i]=[x-a*y for x,y in zip(w,v)] if not p else [(x-a*y)%p for x,y in zip(w,v)]
    bas[j]=v;break
 # output rows ordered by pivot
 return tuple(tuple(bas[j]) for j in order if j in bas),ex

def reduce_form(f,R,p=0):
 v=list(map(F,f)) if not p else [x%p for x in f]
 for r in R:
  j=next((j for j in list(range(1,len(r)))+[0] if r[j]),None)
  if j is None:continue
  a=v[j]
  if a:v=[x-a*y for x,y in zip(v,r)] if not p else [(x-a*y)%p for x,y in zip(v,r)]
 return tuple(v)
def impossible(R):return any(r[0] and not any(r[1:]) for r in R)

def dependency(mat, inds, p=0):
 # Return integer (or modular) row combination yielding nonzero endpoint value.
 n=len(mat[0]);bas={}
 for i in inds:
  v=list(mat[i])+[int(i==0)]
  if p:v=[x%p for x in v]
  else:v=list(map(F,v))
  c={i:1 if p else F(1)}
  for j in range(n):
   if not v[j]:continue
   if j in bas:
    w,b=bas[j];a=v[j]
    if p:
     v=[(x-a*y)%p for x,y in zip(v,w)]
     for k,t in b.items():c[k]=(c.get(k,0)-a*t)%p
    else:
     v=[x-a*y for x,y in zip(v,w)]
     for k,t in b.items():c[k]=c.get(k,0)-a*t
   else:
    a=v[j]
    if p:
     a=pow(a,-1,p);v=[x*a%p for x in v];c={k:t*a%p for k,t in c.items() if t%p}
    else:v=[x/a for x in v];c={k:t/a for k,t in c.items() if t}
    bas[j]=(v,c);break
  else:
   if v[-1]:
    if p:return tuple(sorted((k,t) for k,t in c.items() if t)),v[-1]
    D=lcm(*(x.denominator for x in c.values()));C=[(k,int(t*D)) for k,t in c.items() if t];g=gcd(*(a for k,a in C));C=tuple(sorted((k,a//g) for k,a in C));return C,sum(a for k,a in C if k==0)
 return None

def canonical_eq(f,p=0,exceptions=None):
 if p:
  a=next((x for x in f if x),0)
  return tuple(x*pow(a,-1,p)%p for x in f) if a else f
 D=lcm(*(x.denominator for x in f));v=[int(x*D) for x in f];g=gcd(*v);
 if exceptions is not None:exceptions.update(prime_factors(D)|prime_factors(g))
 v=[x//g for x in v];a=next(x for x in v if x)
 return tuple(x if a>0 else -x for x in v)

class Solver:
 def __init__(self,variants,forbidden,p=0,limit=50000):
  self.variants=variants;self.forbidden=forbidden;self.p=p;self.limit=limit;self.memo={};self.exceptions=set();self.leaves=[];self.nodes=0;self.certcount=Counter();self.maxbranch=0;self.certdata=[]
 def solve(self,forms=()):
  R,exc=rref(forms,self.p);self.exceptions|=exc
  if R in self.memo:return self.memo[R]
  self.nodes+=1
  if self.nodes>self.limit:raise RuntimeError('node limit')
  if impossible(R) or any(not any(reduce_form(f,R,self.p)) for f in self.forbidden):self.memo[R]=True;return True
  best=None
  for vi,var in enumerate(self.variants):
   eqs=[reduce_form(f,R,self.p) for k,f in var.rows];inds=[i for i,f in enumerate(eqs) if any(f)]
   assert 0 in inds
   for Q,M in profs(var):
    c=dependency(M,inds,self.p)
    if c:
     cert,rhs=c;branches={canonical_eq(eqs[i],self.p,self.exceptions) for i,a in cert if any(eqs[i][1:])}
     # constant nonzero forms cannot vanish outside finitely many primes; track numerator
     if not self.p:
      const_ex=set()
      for i,a in cert:
       f=eqs[i]
       if not any(f[1:]):const_ex|=prime_factors(f[0].numerator)|prime_factors(f[0].denominator)
     else:const_ex=set()
     score=(len(branches),len(cert),len(M[0]))
     if best is None or score<best[0]:best=(score,vi,Q,cert,rhs,branches,const_ex)
     if not branches:break
   if best is not None and best[0][0]==0:break
  if best is None:
   self.leaves.append(R);self.memo[R]=False;return False
  sc,vi,Q,cert,rhs,branches,ce=best
  # Directly verify the annihilating row combination found by elimination.
  M=next(M for q,M in profs(self.variants[vi]) if q==Q)
  lhs=[sum(a*M[i][j] for i,a in cert) for j in range(len(M[0]))]
  endpoint=sum(a for i,a in cert if i==0)
  if self.p:
   assert all(x%self.p==0 for x in lhs) and endpoint%self.p==rhs%self.p!=0
  else:
   assert not any(lhs) and endpoint==rhs!=0
  self.exceptions|=ce|prime_factors(rhs);self.certcount[(vi,Q)]+=1;self.maxbranch=max(self.maxbranch,len(branches));self.certdata.append((R,vi,Q,cert,rhs,tuple(sorted(branches))))
  ok=True
  for f in sorted(branches):
   # R may be rational. Pass the original rows in normalized integer form.
   rr=[canonical_eq(r,self.p,self.exceptions) for r in R]
   if not self.solve(tuple(rr)+(f,)):ok=False
  self.memo[R]=ok;return ok

# Utility for easy linear-form construction.
def add(*v):return tuple(map(sum,zip(*v)))
def scale(v,s):return tuple(s*x for x in v)
def const(d,x):return (x,)+(0,)*d
def var(d,j):return (0,)+tuple(int(i==j) for i in range(d))
def V(E,groups,target=2):return Variant(tuple(E),tuple((i,n,tuple(a)) for i,n,a in groups),target)

def run_one(exceptional,p=0):
 one=const(2,1);a=var(2,0);b=var(2,1)
 c=add(scale(one,-1),scale(a,-1),scale(b,-1))
 forbidden=(add(a,b),add(a,c),add(b,c))
 E=(4,5,8,12);idx=E.index(exceptional); variants=[]
 for split in (i for i in (0,2,3) if i!=idx):
  groups=[(idx,1,a),(idx,1,b),(idx,1,c)]
  groups.extend((i,3 if i==split else 1,one) for i in range(4) if i!=idx)
  variants.append(V(E,groups,target=2))
 sol=Solver(tuple(variants),forbidden,p,5000)
 assert sol.solve(), ('unclosed branch',exceptional,p,sol.leaves)
 assert not sol.leaves
 return sol

def main():
 import json
 result=[]
 for exceptional in (4,8,12):
  sol=run_one(exceptional)
  record={'type':exceptional,'rational_nodes':sol.nodes,
   'rational_certificates':len(sol.certdata),'exceptional_primes':sorted(sol.exceptions),'finite':[]}
  print('PASS: type',exceptional,'Q; nodes',sol.nodes,'integer duals',len(sol.certdata),'exceptions',sorted(sol.exceptions),flush=True)
  for p in sorted(p for p in sol.exceptions if p>=7):
   finite=run_one(exceptional,p)
   record['finite'].append({'p':p,'nodes':finite.nodes,'certificates':len(finite.certdata)})
   print('  PASS: F_'+str(p),'nodes',finite.nodes,'modular duals',len(finite.certdata),flush=True)
  result.append(record)
 if len(sys.argv)>1:
  with open(sys.argv[1],'w') as f:json.dump(result,f,indent=2)
 return result
if __name__=='__main__':main()
