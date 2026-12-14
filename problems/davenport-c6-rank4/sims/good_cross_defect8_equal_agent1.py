#!/usr/bin/env python3
"""Agent1: two equal-active exceptional-type8 good-cross pool gates.
Standalone Python standard-library exact finite affine checker.
Walsh/coset kernels follow A94 and A113; primitive integer elimination
is the Agent1 Davenport subtask improvement. Analytic scope and actual
slot feasibility are in defect8-equal-pool-proof-agent1.md.
"""
import json
from pathlib import Path
from fractions import Fraction as F
from itertools import product,combinations
from functools import lru_cache
from math import comb,gcd,lcm
from collections import Counter
from dataclasses import dataclass
import sys,time

E0=(4,5,8,9)
def hit(w,g):return (w&g).bit_count()%2

@lru_cache(None)
def kraw(n,j,k):return sum((-1)**h*comb(k,h)*comb(n-k,j-h) for h in range(max(0,j-(n-k)),min(j,k)+1))
def mul(xs):
 r=1
 for x in xs:r*=x
 return r
@dataclass(frozen=True)
class Variant:
 E:tuple
 groups:tuple # (actual binary type,n, linear form with constant first)
 target:int=2
 @property
 def rows(self):return rowdata(self)
@lru_cache(None)
def rowdata(var):
 ns=[n for i,n,a in var.groups]; n=len(ns)
 rows=[]
 for k in product(*(range(v+1) for v in ns)):
  if k>tuple(v-x for v,x in zip(ns,k)):continue
  w=tuple(sum(ki*a[j] for ki,(_,_,a) in zip(k,var.groups)) for j in range(len(var.groups[0][2])))
  missing=tuple((w[0]-2*h,)+w[1:] for h in range(1,var.target))
  rows.append((k,missing))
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
   modes=tuple(j for j in product(*(range(n+1) for n in ns)) if sum(j)%2==r%2 and any(G[w]+sum(n-v if hit(w,i) else v for n,v,i in zip(ns,j,types))<=4-r for w in range(16)))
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

def _fraction_or_modular_dependency(mat, inds, p=0):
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

def integer_dependency(mat,inds):
 # Primitive integer elimination from the Agent 1 Davenport subtask.
 # The resulting annihilator is rechecked directly by Solver below.
 n=len(mat[0]);basis={}
 for i in inds:
  v=list(mat[i])+[int(i==0)];c={i:1}
  for j in range(n):
   x=v[j]
   if not x:continue
   if j not in basis:
    if x<0:v=[-z for z in v];c={k:-a for k,a in c.items()}
    basis[j]=(v,c);break
   b,bc=basis[j];y=b[j];common=gcd(x,y);left=y//common;right=x//common
   v=[left*z-right*w for z,w in zip(v,b)]
   c={k:left*a for k,a in c.items()}
   for k,a in bc.items():c[k]=c.get(k,0)-right*a
   c={k:a for k,a in c.items() if a}
   common=gcd(*c.values())
   if common>1:
    assert all(z%common==0 for z in v)
    v=[z//common for z in v];c={k:a//common for k,a in c.items()}
  else:
   if v[-1]:
    cert=tuple(sorted(c.items()));rhs=sum(a for k,a in cert if k==0)
    assert rhs==v[-1] and rhs!=0
    return cert,rhs
 return None

@lru_cache(maxsize=512)
def _cached_dependency(mat,inds,p):
 return _fraction_or_modular_dependency(mat,inds,p) if p else integer_dependency(mat,inds)

def dependency(mat,inds,p=0):
 return _cached_dependency(mat,tuple(inds),p)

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
   eqs=[tuple(reduce_form(f,R,self.p) for f in fs) for k,fs in var.rows]
   inds=[i for i,fs in enumerate(eqs) if all(any(f) for f in fs)]
   assert 0 in inds
   for Q,M in profs(var):
    c=dependency(M,inds,self.p)
    if c:
     cert,rhs=c;branches={canonical_eq(f,self.p,self.exceptions) for i,a in cert for f in eqs[i] if any(f[1:])}
     # constant nonzero forms cannot vanish outside finitely many primes; track numerator
     if not self.p:
      const_ex=set()
      for i,a in cert:
       for f in eqs[i]:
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

E=(4,5,8,12)
def x_equal():
 d=3;one=const(d,1);a,b,c=[var(d,i) for i in range(d)];z=scale(add(a,b,c),-1)
 vs=[]
 for u,v in ((0,0),(1,0),(0,1),(1,1),(2,0),(2,1)):
  gs=((8,1,a),(8,1,b),(8,1,c),(12,1,z),(4,2*u+1,one),(5,2*v+1,one))
  vs.append(V(E,gs,1+u+v))
 return vs,(z,add(a,b),add(a,c),add(b,c))
def neighbor():
 d=3;one=const(d,1);a,b,u=[var(d,i) for i in range(d)];c=add(const(d,2),scale(a,-1),scale(b,-1),scale(u,-3))
 vs=[]
 for split in (0,1,2):
  gs=((8,1,a),(8,1,b),(8,1,c),(4,3,u),(5,1,one),(12,2*split+1,one))
  vs.append(V(E,gs,2+split))
 return vs,(u,add(a,b),add(a,c),add(b,c))

def encode(x):
 if isinstance(x,F):return int(x) if x.denominator==1 else [x.numerator,x.denominator]
 if isinstance(x,(tuple,list)):return [encode(a) for a in x]
 if isinstance(x,dict):return {k:encode(v) for k,v in x.items()}
 if isinstance(x,set):return sorted(x)
 return x

def run(name,p=0):
 vs,fs=(x_equal if name=='equal' else neighbor)()
 for v in vs:
  assert add(*(scale(a,n) for _,n,a in v.groups))==const(3,2*v.target)
  assert max(n for _,n,_ in v.groups)<=5
  if p:assert 0<=p-v.target<p
 ss=Solver(tuple(vs),tuple(fs),p,20000);ok=ss.solve()
 assert ok and not ss.leaves
 row=dict(name=name,p=p,nodes=ss.nodes,duals=len(ss.certdata),exceptions=sorted(ss.exceptions),certificates=ss.certdata)
 print(name,'p',p,'nodes',ss.nodes,'duals',len(ss.certdata),'exceptions',sorted(ss.exceptions),'PASS',flush=True)
 return row,ss

def main():
 out=[]
 for name in ('equal','neighbor'):
  row,ss=run(name);out.append(row)
  for p in sorted(ss.exceptions):
   if p<7:continue
   row,_=run(name,p);out.append(row)
 total=sum(row['duals'] for row in out)
 assert len(out)==6 and total==234,(len(out),total)
 if '--write-certificates' in sys.argv:
  Path(__file__).with_name('good_cross_defect8_equal_agent1_certificates.json').write_text(json.dumps(encode(out),separators=(',',':'))+'\n')
 print('COMPLETE',len(out),'affine cases;',total,'exact duals; failures []',flush=True)
if __name__=='__main__':main()
