#!/usr/bin/env python3
"""Complete arbitrary-triple small-good gates, Agent 1, 2026-12-14.

Standalone exact rational and exceptional-prime replay for cases 3--7.
The common-pool engine below is adapted from Agent1's multi-missing solver,
ultimately A113's affine Walsh branch method.

Exact RREF/Walsh/branch routines adapted from the standalone Agent 1
mass-one purity checker, ultimately A113's AlignedPoolBranch113.py.
Groups use ACTUAL binary types, including 0 for whole-pair blocks.
Variant.target=C means forbidden raw scalar totals 2,4,...,2(C-1).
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


_modular_dependency=dependency
def integer_dependency(mat,inds):
 n=len(mat[0]);basis={}
 for i in inds:
  v=list(mat[i])+[int(i==0)];c={i:1}
  for j in range(n):
   x=v[j]
   if not x:continue
   if j not in basis:
    if x<0:v=[-z for z in v];c={k:-a for k,a in c.items()}
    basis[j]=(v,c);break
   b,bc=basis[j];y=b[j];g=gcd(x,y);left=y//g;right=x//g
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
    C=tuple(sorted(c.items()));rhs=sum(a for k,a in C if k==0)
    assert rhs==v[-1] and rhs!=0
    return C,rhs
 return None

@lru_cache(None)
def cached(mat,inds,p):
 return _modular_dependency(mat,inds,p) if p else integer_dependency(mat,inds)

def dependency(mat,inds,p=0):return cached(mat,tuple(inds),p)


# All binary group labels below are ACTUAL types, not positions in E.
E=(4,5,8,12)
def model(job):
 if job==6:
  one=const(2,1);a,b=var(2,0),var(2,1)
  c=add(scale(one,-1),scale(a,-1),scale(b,-1))
  base=[(4,1,a),(4,1,b),(4,1,c),(5,1,one),(8,1,one),(12,1,one)]
  return tuple(V(E,base+[(g,2,one)],2) for g in (8,12)),(add(a,b),add(a,c),add(b,c))
 if job==5:
  one=const(4,1);a,b,u,v=[var(4,i) for i in range(4)]
  c=add(const(4,3),scale(a,-1),scale(b,-1),scale(u,-3),scale(v,-1))
  groups=[(12,1,a),(12,1,b),(12,1,c),(5,1,one),(4,3,u),(8,1,v)]
  return tuple(V(E,groups+([(5,2,one)] if split else []),2+split) for split in (0,1)),(u,v,add(a,b),add(a,c),add(b,c))
 one=const(3,1);a,b,u=[var(3,i) for i in range(3)]
 if job==3:
  c=scale(add(a,b,u),-1)
  groups=[(8,1,a),(8,1,b),(8,1,c),(4,1,u),(12,3,one),(5,1,one)]
  variants=[V(E,groups,2),V(E,groups+[(5,2,one)],3)]
 elif job==7:
  c=add(const(3,2),scale(a,-1),scale(b,-1),scale(u,-3))
  groups=[(8,1,a),(8,1,b),(8,1,c),(4,3,u),(12,1,one),(5,1,one)]
  variants=[V(E,groups,2),V(E,groups+[(5,2,one)],3),V(E,groups+[(12,2,one)],3)]
 else:raise ValueError(job)
 return tuple(variants),(u,add(a,b),add(a,c),add(b,c))

def type4_zero_model(mixed=False):
 one=const(3,1);a,b,u=[var(3,i) for i in range(3)]
 c=scale(add(a,b,u),-1)
 groups=[(4,1,a),(4,1,b),(4,1,c),(8,1,u),(5,1,one),(12,1,one)]
 if mixed:
  variants=[V(E,groups+([(5,2,one)] if s5 else [])+([(12,2,one)] if s12 else []),1+s5+s12)
            for s5 in (0,1) for s12 in (0,1)]
 else:variants=[V(E,groups,1),V(E,groups+[(12,2,one)],2)]
 return tuple(variants),(u,add(a,b),add(a,c),add(b,c))

def serialize(value):
 if isinstance(value,F):return [value.numerator,value.denominator]
 if isinstance(value,(tuple,list)):return [serialize(v) for v in value]
 if isinstance(value,dict):return {str(k):serialize(v) for k,v in value.items()}
 return value

def summarize(s):
 import hashlib,json
 raw=json.dumps(serialize(s.certdata),separators=(',',':'))
 return {'nodes':s.nodes,'duals':len(s.certdata),'leaves':len(s.leaves),
         'exceptions':sorted(s.exceptions),'certificate_sha256':hashlib.sha256(raw.encode()).hexdigest()}

def solve_model(variants,forbidden,p=0,forms=()):
 for v in variants:
  total=tuple(sum(n*a[j] for _,n,a in v.groups) for j in range(len(v.groups[0][2])))
  assert total==const(len(total)-1,2*v.target)
  if p:assert 1<=p-v.target<p and max(n for _,n,a in v.groups)<p
 s=Solver(variants,forbidden,p,20000);ok=s.solve(forms)
 return ok,s

EXPECTED={3:(45,34,(2,3,5,7,11)),5:(315,250,(2,3,5,7,11,13)),
          6:(21,16,(2,3,5,7)),7:(53,46,(2,3,5,7,11,13))}
def ordinary_case(job):
 variants,forbidden=model(job);ok,s=solve_model(variants,forbidden)
 assert ok and not s.leaves
 assert (s.nodes,len(s.certdata),tuple(sorted(s.exceptions)))==EXPECTED[job]
 report={'case':job,'rational':summarize(s),'finite':[]}
 for p in sorted(p for p in s.exceptions if p>=7):
  ok,z=solve_model(variants,forbidden,p);assert ok and not z.leaves
  report['finite'].append({'p':p,**summarize(z)})
 return report

def point_values(R):
 assert len(R)==3
 values=[]
 for i in range(3):
  row=next(row for row in R if row[i+1]==1 and all(row[j+1]==0 for j in range(3) if j!=i))
  values.append(-row[0])
 return tuple(values)

def type4_zero_case():
 variants,forbidden=type4_zero_model();ok,s=solve_model(variants,forbidden)
 assert not ok and (s.nodes,len(s.certdata),len(s.leaves))==(45,24,10)
 assert s.exceptions=={2,3}
 nc=0;cc=0
 for R in s.leaves:
  a,b,u=point_values(R);c=-a-b-u
  if a==b==c:
   assert a in (F(1),F(-1),F(1,2),F(-1,2)) and u==-3*a;cc+=1
  else:
   assert u in (F(1,2),F(-1,2)) and sorted((a,b,c))==sorted((u,u,-3*u));nc+=1
 assert (nc,cc)==(6,4)
 # Within-type permutations of the exceptional triple preserve all hypotheses.
 representatives=[(t,t,t) for t in (F(1,2),F(-1,2))]
 representatives += [(t,t,-3*t) for t in (F(1),F(-1),F(1,2),F(-1,2))]
 variants,forbidden=type4_zero_model(True);point_reports=[]
 for values in representatives:
  forms=tuple((-v.numerator,)+tuple(v.denominator*int(i==j) for i in range(3)) for j,v in enumerate(values))
  ok,z=solve_model(variants,forbidden,forms=forms);assert ok and not z.leaves
  assert (z.nodes,len(z.certdata))==(1,1)
  report={'a_b_u':[str(v) for v in values],'rational':summarize(z),'finite':[]}
  for p in sorted(p for p in z.exceptions if p>=7):
   ok,zp=solve_model(variants,forbidden,p,forms);assert ok and not zp.leaves
   report['finite'].append({'p':p,**summarize(zp)})
  point_reports.append(report)
 return {'case':4,'rational_reduction':summarize(s),'nonconstant_leaves':nc,
         'constant_leaves':cc,'point_closures':point_reports,'remaining_leaves':0}

def main():
 import argparse,hashlib,json
 from pathlib import Path
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--case',type=int,choices=(3,4,5,6,7));parser.add_argument('--report',type=Path)
 args=parser.parse_args();started=time.monotonic();reports=[]
 for job in ([args.case] if args.case is not None else (3,4,5,6,7)):
  report=type4_zero_case() if job==4 else ordinary_case(job)
  reports.append(report);print('PASS',json.dumps(report,separators=(',',':')),flush=True)
 result={'date_utc':'2026-12-14','result':'all selected arbitrary-triple small-good gates closed for every prime p>=7',
         'cases':reports,'seconds':round(time.monotonic()-started,3),
         'source_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'scope':'Conditional family-B necessary-condition proof; initial H-components arbitrary. Characteristic five is supplied by the existing all-four-type theorem. No original Davenport count change.'}
 if args.report:args.report.write_text(json.dumps(result,indent=2)+'\n')
 return result
if __name__=='__main__':main()
