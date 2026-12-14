#!/usr/bin/env python3
"""Agent1: pure good-cross mass-p configurations with two zero good masses.

Standalone Python 3.10+ standard-library exact certificate generator/checker.
The Walsh/Krawtchouk necessary system is due to Agent94.  Affine branching,
exact RREF and primitive dual extraction follow Agent113's published kernel.
All rows, duals, branch coverage and exceptional fields are checked exactly.
See pure-two-zero-proof-agent1.md for the analytic bridge and exact scope.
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

@lru_cache(maxsize=200000)
def fastdep(mat,inds,p):
 if p:return dependency(mat,inds,p)
 n=len(mat[0]);bas={}
 for i in inds:
  v=list(mat[i])+[int(i==0)];c={i:1}
  for j in range(n):
   if not v[j]:continue
   if j not in bas:
    bas[j]=(v,c);break
   w,b=bas[j];a=v[j];d=w[j];g=gcd(a,d);aa=d//g;bb=a//g
   v=[aa*x-bb*y for x,y in zip(v,w)];c={k:aa*t for k,t in c.items()}
   for k,t in b.items():c[k]=c.get(k,0)-bb*t
   c={k:t for k,t in c.items() if t}
   gg=gcd(*v,*c.values())
   if gg>1:v=[x//gg for x in v];c={k:t//gg for k,t in c.items()}
  else:
   if v[-1]:return tuple(sorted(c.items())),v[-1]
 return None

class PSolver(Solver):
 def solve(self,forms=()):
  R,exc=rref(forms,self.p);self.exceptions|=exc
  if R in self.memo:return self.memo[R]
  self.nodes+=1
  if self.nodes>self.limit:raise RuntimeError('node limit')
  if impossible(R) or any(not any(reduce_form(f,R,self.p)) for f in self.forbidden):self.memo[R]=True;return True
  best=None
  for vi,var in enumerate(self.variants):
   eqs=[tuple(reduce_form(f,R,self.p) for f in ff) for k,ff in var.rows];inds=[i for i,ff in enumerate(eqs) if all(any(f) for f in ff)]
   assert 0 in inds
   for Q,M in pprofs(var):
    c=fastdep(M,tuple(inds),self.p)
    if c:
     cert,rhs=c;branches={canonical_eq(f,self.p,self.exceptions) for i,a in cert for f in eqs[i] if any(f[1:])}
     ce=set()
     if not self.p:
      for i,a in cert:
       for f in eqs[i]:
        if not any(f[1:]):ce|=prime_factors(f[0].numerator)|prime_factors(f[0].denominator)
     score=(len(branches),len(cert),len(M[0]))
     if best is None or score<best[0]:best=(score,vi,Q,cert,rhs,branches,ce)
     if not branches:break
   if best is not None and best[0][0]==0:break
  if best is None:
   self.leaves.append(R);self.memo[R]=False;return False
  sc,vi,Q,cert,rhs,branches,ce=best
  M=next(M for q,M in pprofs(self.variants[vi]) if q==Q)
  lhs=[sum(a*M[i][j] for i,a in cert) for j in range(len(M[0]))];endpoint=sum(a for i,a in cert if i==0)
  if self.p:assert all(x%self.p==0 for x in lhs) and endpoint%self.p==rhs%self.p!=0
  else:assert not any(lhs) and endpoint==rhs!=0
  self.exceptions|=ce|prime_factors(rhs);self.certcount[(vi,Q)]+=1;self.maxbranch=max(self.maxbranch,len(branches));self.certdata.append((R,vi,Q,cert,rhs,tuple(sorted(branches))))
  ok=True
  for f in sorted(branches):
   rr=[canonical_eq(r,self.p,self.exceptions) for r in R]
   if not self.solve(tuple(rr)+(f,)):ok=False
  self.memo[R]=ok;return ok

def runp(name,variants,forbidden,p=0,limit=50000):
 st=time.time();s=PSolver(tuple(variants),tuple(forbidden),p,limit)
 try:ok=s.solve()
 except RuntimeError as e:print(name,'ABORT',e,flush=True);return s
 print(name,'p',p,'OK',ok,'nodes',s.nodes,'certs',len(s.certdata),'leaves',len(s.leaves),'exceptions',sorted(s.exceptions),'maxbranch',s.maxbranch,'sec',round(time.time()-st,3),flush=True)
 if s.leaves:print('LEAVES',s.leaves[:30],flush=True)
 return s


@lru_cache(None)
def colopts(E,types,sizes):
 U=tuple(g for g in range(4,16) if g not in E);seen=set();out=[]
 for Q in combinations(U,2):
  G=tuple(sum((1-2*(g in Q))*hit(w,g) for g in U) for w in range(16))
  if min(G)<0:continue
  degs=tuple(j for j in product(*(range(n+1) for n in sizes)) if sum(j)%2==0 and any(G[w]+sum(n-v if hit(w,t) else v for n,v,t in zip(sizes,j,types))<=2 for w in range(16)))
  if degs in seen:continue
  seen.add(degs);out.append((len(degs),Q,degs))
 return tuple(sorted(out))
@lru_cache(None)
def rowvec(ns,degs,k):return tuple(mul(kraw(n,jj,kk) for n,jj,kk in zip(ns,j,k)) for j in degs)

@dataclass(frozen=True)
class BP:
 E:tuple
 groups:tuple  # actual binary type, size, scalar affine form
 targets:tuple
 @property
 def rows(self):return brows(self)
@lru_cache(None)
def brows(v):
 ns=[n for t,n,f in v.groups]; out=[]
 for k in product(*(range(n+1) for n in ns)):
  if k>tuple(n-j for n,j in zip(ns,k)):continue
  f=add(*(scale(a,j) for j,(_,_,a) in zip(k,v.groups)))
  out.append((k,tuple(add(f,const(len(f)-1,-h)) for h in v.targets)))
 return tuple(out)
@lru_cache(None)
def bprofs(v):
 ts=tuple(t for t,n,f in v.groups);ns=tuple(n for t,n,f in v.groups)
 return tuple((Q,tuple(rowvec(ns,degs,k) for k,_ in v.rows)) for _,Q,degs in colopts(v.E,ts,ns))
pprofs=bprofs

def run(name,vs,fs,p=0):
 return runp(name,vs,fs,p,limit=5000)


def cases(active=(4,5),major=0,c=2,p=0):
 E=(4,5,8,12);M=active[major];B=active[1-major];inactive=tuple(t for t in E if t not in active)
 q,a=var(2,0),var(2,1);d=lambda x:const(2,x)
 b=add(d(2*c-1),scale(q,-2*c-1),scale(a,-1))
 gs=((0,c,scale(q,2)),(M,3,d(1)),(B,1,q),(inactive[0],1,a),(inactive[1],1,b))
 assert add(*(scale(f,n) for _,n,f in gs))==d(2*(c+1))
 return [BP(E,gs,tuple(2*h for h in range(1,c+1)))],(q,add(q,d(-1)),a,b)


def variants(active=(4,5),major=0,c=2,p=0):
 vs,fs=cases(active,major,c,p)
 old=vs[0];E=old.E;M=active[major];B=active[1-major];inactive=tuple(t for t in E if t not in active)
 q,a=var(2,0),var(2,1);d=lambda x:const(2,x);b=add(d(2*c-1),scale(q,-2*c-1),scale(a,-1))
 gs=((0,c-1,scale(q,2)),(B,3,q),(M,1,d(1)),(inactive[0],1,a),(inactive[1],1,b))
 assert add(*(scale(f,n) for _,n,f in gs))==d(2*c)
 vs.insert(0,BP(E,gs,tuple(2*h for h in range(1,c))))
 return vs,fs

def encode(x):
 if isinstance(x,F):return int(x) if x.denominator==1 else [x.numerator,x.denominator]
 if isinstance(x,(tuple,list)):return [encode(a) for a in x]
 if isinstance(x,dict):return {k:encode(v) for k,v in x.items()}
 if isinstance(x,set):return sorted(x)
 return x



def equal_case(active):
 a=var(1,0);d=lambda x:const(1,x);b=add(d(-2),scale(a,-1))
 good=next(t for t in active if t!=5)
 inactive=tuple(t for t in (4,5,8,12) if t not in active)
 gs=((good,5,d(1)),(5,1,d(1)),(inactive[0],1,a),(inactive[1],1,b))
 return [BP((4,5,8,12),gs,(2,))],(a,b)

def check_line_exception():
 # The h=0 line proof leaves only c=5,6 at p=13 to this finite check.
 for c in (5,6):
  for d in range(1,12):
   assert sum(1<=d*x%13<=13-c for x in range(1,c+1))>=3

def main():
 check_line_exception();out=[];ex=set();nodes=0
 for active in ((4,5),(5,12)):
  vs,fs=equal_case(active)
  s=run('equal '+str(active),vs,fs)
  assert s.memo.get(()) and not s.leaves
  assert s.exceptions <= {2,3}
  out.append(dict(active=active,equal=True,p=0,certificates=s.certdata))
  ex|=s.exceptions;nodes+=s.nodes
 for active,major,c in product(((4,5),(5,12)),range(2),range(2,5)):
  vs,fs=variants(active,major,c)
  s=run(f'{active} majority{major} c{c}',vs,fs)
  assert s.memo.get(()) and not s.leaves
  out.append(dict(active=active,equal=False,major=major,c=c,p=0,certificates=s.certdata))
  ex|=s.exceptions;nodes+=s.nodes
 print('EXCEPTIONAL PRIMES',sorted(ex),flush=True)
 for p in sorted(ex|{7,11,13}):
  if p<7:continue
  for active,major,c in product(((4,5),(5,12)),range(2),range(2,(p-1)//2+1) if p<13 else range(2,5)):
   assert 2<=p-c-1<p and 2<=c and c<p and 3<p
   vs,fs=variants(active,major,c,p)
   s=run(f'{active} majority{major} c{c}',vs,fs,p)
   assert s.memo.get(()) and not s.leaves
   out.append(dict(active=active,equal=False,major=major,c=c,p=p,certificates=s.certdata))
   nodes+=s.nodes
 total=sum(len(x['certificates']) for x in out)
 assert len(out)==182 and total==2181,(len(out),total)
 if '--write-certificates' in sys.argv:
  path=Path(__file__).with_name('good_cross_two_zero_agent1_certificates.json')
  path.write_text(json.dumps(encode(out),separators=(',',':'))+'\n')
 print('COMPLETE',len(out),'affine cases;',total,'exact duals;',nodes,'branch nodes; failures []',flush=True)
if __name__=='__main__':main()
