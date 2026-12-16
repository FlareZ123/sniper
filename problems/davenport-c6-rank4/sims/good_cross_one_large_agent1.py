#!/usr/bin/env python3
"""Agent1: pure good-cross configurations with one large good mass.

Standalone Python 3.10+ standard-library exact certificate generator/checker.
The Walsh/Krawtchouk necessary system is due to Agent94.  Affine branching,
exact RREF and primitive dual extraction follow Agent113's published kernel.
All rows, duals, branch coverage and exceptional fields are checked exactly.
See pure-one-large-proof-agent1.md for the analytic bridge and exact scope.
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


def cases(L,S,T,s,t,major,c,p=0,equal=False):
 E=(4,5,8,12);H=s+t;ns=2*s+1;nt=2*t+1
 if equal:
  a=var(1,0);d=lambda x:const(1,x)
  b=add(d(2*H-2),scale(a,-ns))
  gs=((L,3,d(nt)),(5,1,d(nt)),(S,ns,scale(a,nt)),(T,nt,b))
  assert add(*(scale(f,n) for _,n,f in gs))==d(2*nt*(H+1))
  return [BP(E,gs,tuple(2*nt*h for h in range(1,H+1)))],(a,b)
 active=(L,5);M=active[major];B=active[1-major]
 q,a=var(2,0),var(2,1);d=lambda x:const(2,x)
 b=add(d(2*H+2*c-1),scale(q,-2*c-1),scale(a,-ns))
 vs=[]
 if c:
  gs=((0,c-1,scale(q,2*nt)),(B,3,scale(q,nt)),(M,1,d(nt)),(S,ns,scale(a,nt)),(T,nt,b))
  assert add(*(scale(f,n) for _,n,f in gs))==d(2*nt*(H+c))
  vs.append(BP(E,gs,tuple(2*nt*h for h in range(1,H+c))))
 gs=((0,c,scale(q,2*nt)),(M,3,d(nt)),(B,1,scale(q,nt)),(S,ns,scale(a,nt)),(T,nt,b))
 assert add(*(scale(f,n) for _,n,f in gs))==d(2*nt*(H+c+1))
 vs.append(BP(E,gs,tuple(2*nt*h for h in range(1,H+c+1))))
 return vs,(q,add(q,d(-1)),a,b)

shapes=[(4,8,12,0,1),(12,4,8,0,1),(12,4,8,1,0),(4,8,12,1,1),(12,4,8,1,1)]
def scalar_gate(shape,major,c):
 L,S,T,s,t=shape;H=s+t;ns=2*s+1;nt=2*t+1
 # (nt-ns)*a + (2H+2c-1) - (2c+1)*q = nt*(1 or q).
 return (2*H+2*c-1-(nt if major==0 else 0),-2*c-1-(nt if major==1 else 0),nt-ns)

def run_cond(name,vs,fs,eq,p=0):
 st=time.time();ss=PSolver(tuple(vs),tuple(fs),p,5000)
 ok=ss.solve((eq,))
 print(name,'p',p,'OK',ok,'nodes',ss.nodes,'certs',len(ss.certdata),'leaves',len(ss.leaves),'exceptions',sorted(ss.exceptions),'sec',round(time.time()-st,3),flush=True)
 if ss.leaves:print('LEAVES',ss.leaves,flush=True)
 ss.ok=ok
 return ss

@dataclass(frozen=True)
class AP:
 E:tuple
 pool:int
 groups:tuple
 targets:tuple
 @property
 def rows(self):return arows(self)
@lru_cache(None)
def arows(v):
 ns=[n for t,n,f in v.groups];out=[]
 for k in product(*(range(n+1) for n in ns)):
  f=add(*(scale(a,j) for j,(_,_,a) in zip(k,v.groups)))
  out.append((k,tuple(add(f,const(len(f)-1,-h)) for h in v.targets)))
 return tuple(out)
@lru_cache(None)
def aprofs(v):
 U=tuple(g for g in range(4,16) if g not in v.E);ts=tuple(t for t,n,f in v.groups);ns=tuple(n for t,n,f in v.groups);out=[];seen=set()
 for Q in combinations(U,2):
  G=tuple(sum((1-2*(g in Q))*hit(w,g) for g in U) for w in range(16))
  if min(G)<0:continue
  cols=[]
  for w in range(16):
   for j in product(*(range(n+1) for n in ns)):
    if sum(j)>2-G[w]:continue
    C=tuple((-1)**sum(hit(w,t)*ki for t,ki in zip(ts,k))*mul(comb(ki,ji) for ki,ji in zip(k,j))+(-1)**(hit(w,v.pool)+sum(hit(w,t)*(n-ki) for t,n,ki in zip(ts,ns,k)))*mul(comb(n-ki,ji) for n,ki,ji in zip(ns,k,j)) for k,_ in v.rows)
    if any(C) and C not in cols:cols.append(C)
  M=tuple(tuple(C[i] for C in cols) for i in range(len(v.rows)))
  if M in seen:continue
  seen.add(M);out.append((Q,M))
 return tuple(sorted(out,key=lambda a:len(a[1][0])))
pprofs=lambda v: aprofs(v) if isinstance(v,AP) else bprofs(v)

def equal_h2_case(L,S,T,zero,p=0):
 a=var(1,0);d=lambda x:const(1,x);b=add(d(2),scale(a,-1));E=(4,5,8,12)
 if zero:
  gs=((5,1,d(3)),(S,3,a),(T,3,b))
  return [AP(E,L,gs,(6,))],(a,b)
 # m5>=1, mL>=2: split two good pairs and one type5 pair.
 gs=((L,5,d(3)),(5,3,d(3)),(S,3,a),(T,3,b))
 return [BP(E,gs,tuple(6*h for h in range(1,5)))],(a,b)

def eqcase(shape,zero=False):
 L,S,T,s,t=shape;H=s+t;ns=2*s+1;nt=2*t+1
 if H==2:return equal_h2_case(L,S,T,zero)
 a=var(1,0);d=lambda x:const(1,x);b=scale(a,-ns)
 gs=((L,5,d(nt)),(5,3,d(nt)),(S,ns,scale(a,nt)),(T,nt,b))
 return [BP((4,5,8,12),gs,tuple(2*nt*h for h in range(1,4)))],(a,b)

def encode(x):
 if isinstance(x,F):return int(x) if x.denominator==1 else [x.numerator,x.denominator]
 if isinstance(x,(tuple,list)):return [encode(a) for a in x]
 if isinstance(x,dict):return {k:encode(v) for k,v in x.items()}
 if isinstance(x,set):return sorted(x)
 return x


def check_scalar_gates():
 from collections import defaultdict
 E=(4,5,8,12);U=tuple(g for g in range(4,16) if g not in E)
 records=(((6, 7), ((4, (-2, 1, 0, 1), 1, (0, 0, 0)), (4, (-1, 0, 0, 1), -1, (1, 0, 0)), (4, (-1, 1, 0, 0), -1, (0, 0, 1)), (4, (0, 0, 0, 0), 1, (1, 0, 1)), (12, (-1, 1, 0, 0), -1, (0, 1, 0)), (12, (0, 0, 0, 0), 1, (1, 1, 0))), {(0, 0, 0): 1, (1, 1, 0): 1, (1, 0, 1): 1, (1, 0, 0): -1, (0, 1, 0): -1, (0, 0, 1): -1}), ((6, 10), ((5, (0, 0, 0, -1), -1, (0, 1, 1)), (5, (0, 0, 1, -2), 1, (0, 0, 2)), (6, (0, 0, 0, 0), 1, (1, 1, 0)), (6, (0, 0, 1, -1), -1, (1, 0, 1)), (9, (0, 0, 0, 0), 1, (1, 0, 0)), (9, (0, 1, 0, -1), -1, (0, 0, 1))), {(1, 1, 0): 1, (1, 0, 1): -1, (1, 0, 0): 1, (0, 1, 1): -1, (0, 0, 2): 1, (0, 0, 1): -1}))
 for cap,(Q0,rows,want) in zip(((2,0,0,0),(0,0,0,2)),records):
  L=defaultdict(int);R=defaultdict(int)
  for v,d,a,e in rows:
   assert all(-c<=t<=c+1 for t,c in zip(d,cap))
   Q=set(Q0)^set(g for g in U if hit(v,g))
   assert sum(d)+len(Q)==3
   gaps=[sum(hit(w,g)*(1-2*int(g in Q)) for g in U)+sum(hit(w,g)*(1-2*t) for g,t in zip(E,d)) for w in range(16)]
   assert min(gaps)==0
   R[e]+=a
   for w,G in enumerate(gaps):
    if G:continue
    z=tuple(1-t if hit(w,g) else t for g,t in zip(E,d));s=sum(z)
    assert s<=0
    if s<-1:continue
    ex=tuple(b+t for b,t in zip(e,z[1:]))
    if s==-1:L[v^w,0,ex]+=a
    else:
     L[v^w,1,ex]+=a
     for j in range(3):L[v^w,2+j,ex]+=a*z[j]
  assert not any(L.values())
  assert {k:v for k,v in R.items() if v}==want
 print('PASS: A10 R2 and R3 at the exact one-large capacities',flush=True)

def main():
 check_scalar_gates();out=[];seen=set();fails=[]
 for H in (1,2):
  rational=[]
  for shape in shapes:
   if sum(shape[3:])!=H:continue
   for major,c in product(range(2),range(1 if H==1 else 0,5 if H==1 else 6)):
    if c<2 and major==1:continue
    vs,fs=cases(*shape,major,c);eq=scalar_gate(shape,major,c)
    ss=run_cond(f'RATIONAL {shape} majority{major} c{c}',vs,fs,eq)
    assert ss.ok and not ss.leaves
    row=dict(shape=shape,major=major,c=c,p=0,equal=False,equation=eq,certificates=ss.certdata,exceptions=ss.exceptions)
    rational.append(row);out.append(row)
  for row in rational:
   shape=row['shape'];major=row['major'];c=row['c']
   for p in sorted(row['exceptions']):
    if p<7 or 2*c>p-H:continue
    key=(shape,major,c,p)
    if key in seen:continue
    seen.add(key);vs,fs=cases(*shape,major,c,p);eq=scalar_gate(shape,major,c)
    ss=run_cond(f'MODULAR {shape} majority{major} c{c}',vs,fs,eq,p)
    if not ss.ok:fails.append(key)
    out.append(dict(shape=shape,major=major,c=c,p=p,equal=False,equation=eq,certificates=ss.certdata))
  for shape in shapes:
   if sum(shape[3:])!=H:continue
   for p in ((7,11,13) if H==1 else (7,11,13,17)):
    for major,c in product(range(2),range(1 if H==1 else 0,(p-H)//2+1)):
     if c<2 and major==1:continue
     key=(shape,major,c,p)
     if key in seen:continue
     seen.add(key);vs,fs=cases(*shape,major,c,p);eq=scalar_gate(shape,major,c)
     ss=run_cond(f'SMALL {shape} majority{major} c{c}',vs,fs,eq,p)
     if not ss.ok:fails.append(key)
     out.append(dict(shape=shape,major=major,c=c,p=p,equal=False,equation=eq,certificates=ss.certdata))
 for shape in shapes:
  H=sum(shape[3:])
  for zero in ((False,) if H==1 else (False,True)):
   vs,fs=eqcase(shape,zero)
   ss=run(f'EQUAL {shape} m5zero{zero}',vs,fs)
   assert ss.memo.get(()) and not ss.leaves
   out.append(dict(shape=shape,equal=True,zero=zero,p=0,certificates=ss.certdata,exceptions=ss.exceptions))
   for p in sorted(ss.exceptions):
    if p<7:continue
    vs,fs=eqcase(shape,zero)
    zz=run(f'EQUAL {shape} m5zero{zero}',vs,fs,p)
    if not zz.memo.get(()) or zz.leaves:fails.append((shape,'equal',zero,p))
    out.append(dict(shape=shape,equal=True,zero=zero,p=p,certificates=zz.certdata))
 assert not fails,fails
 if '--write-certificates' in sys.argv:
  Path(__file__).with_name('good_cross_one_large_agent1_certificates.json').write_text(json.dumps(encode(out),separators=(',',':'))+'\n')
 print('COMPLETE',len(out),'affine cases;',sum(len(x['certificates']) for x in out),'exact duals; failures',fails,flush=True)
if __name__=='__main__':main()
