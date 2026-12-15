#!/usr/bin/env python3
"""Mass p+1, one common-dominated active fiber. Exact parity-aware pool duals."""
from itertools import product,combinations,permutations
from functools import lru_cache
from fractions import Fraction as F
from math import comb,gcd,lcm
from collections import Counter
import argparse,sys,time
try:
 import numpy as np
except ImportError:
 np=None
SHAPES=((4,5,6,8),(4,5,8,10),(4,5,8,12),(4,5,8,14))
def bit(w,t):return (w&t).bit_count()%2
@lru_cache(None)
def kraw(n,j,x):return sum((-1)**a*comb(x,a)*comb(n-x,j-a) for a in range(max(0,j-n+x),min(x,j)+1))
def qs(E):
 for r in (3,2,1,0):
  for Q in combinations(sorted(set(range(4,16))-set(E)),r):
   G=tuple(sum(bit(w,u)*(1-2*(u in Q)) for u in set(range(4,16))-set(E)) for w in range(16))
   if min(G)>=0:yield Q,G

def make_systems(E,g,groups,c):
 # groups list (type, group length, fixed scalar or variable index);
 # here all residual scalars represented by coordinates in T.
 ns=tuple(n for i,n in groups)
 ts=tuple(i for i,n in groups)
 xs=tuple(x for x in product(*(range(n+1) for n in ns)) if x<tuple(n-a for n,a in zip(ns,x)))
 assert xs[0]==(0,)*len(ns)
 rows=tuple((x,e) for x in xs for e in (0,1))
 freq=list(product(*(range(n+1) for n in ns)))
 systems=[];seen=set()
 for Q,G in qs(E):
  cols=[]
  for d in (0,1):
   for j in freq:
    if sum(j)%2!=(len(Q)+1+c*d)%2:continue
    if any(bit(w,g)==d and G[w]+sum(abs(k-n*bit(w,t)) for k,n,t in zip(j,ns,ts))<=5-len(Q) for w in range(16)):
     cols.append((d,j))
  cols=tuple(cols)
  if cols in seen:continue
  seen.add(cols)
  M=[]
  for x,e in rows:
   M.append(tuple(((-1)**(e*d))*prod(kraw(n,k,a) for n,k,a in zip(ns,j,x)) for d,j in cols))
  systems.append((Q,cols,tuple(M)))
 return rows,sorted(systems,key=lambda a:len(a[1]))
def prod(xs):
 z=1
 for x in xs:z*=x
 return z

def dual(M,order,p=0):
 """Returns a checked row dependence with nonzero RHS at row 0, or None."""
 if p and p<2**30 and np is not None:
  # Modular pivot guide; each returned dual is independently checked below.
  order=list(order);R=np.array([list(M[i])+[int(i==0)] for i in order],dtype=np.int64)%p
  V=np.eye(len(order),dtype=np.int64);r=0
  for j in range(len(M[0])):
   nz=np.flatnonzero(R[r:,j]);
   if not len(nz):continue
   k=r+int(nz[0]);R[[r,k]]=R[[k,r]];V[[r,k]]=V[[k,r]]
   z=pow(int(R[r,j]),-1,p);R[r]=R[r]*z%p;V[r]=V[r]*z%p
   a=R[r+1:,j].copy()
   if len(a):
    R[r+1:]=(R[r+1:]-a[:,None]*R[r])%p
    V[r+1:]=(V[r+1:]-a[:,None]*V[r])%p
   r+=1
   if r==len(order):break
  for k in range(r,len(order)):
   if R[k,-1]:
    w={i:int(v) for i,v in zip(order,V[k]) if v}
    assert w.get(0,0) and all(sum(x*M[i][j] for i,x in w.items())%p==0 for j in range(len(M[0])))
    return w
  return None
 basis={}
 for i in order:
  a=list(M[i])+[int(i==0)];a=[x%p for x in a] if p else list(map(F,a));u={i:1 if p else F(1)}
  for j in range(len(a)-1):
   if not a[j]:continue
   if j not in basis:
    z=pow(a[j],-1,p) if p else 1/a[j]
    basis[j]=([x*z%p if p else x*z for x in a],{k:v*z%p if p else v*z for k,v in u.items() if v});break
   b,v=basis[j];z=a[j];a=[(x-z*y)%p if p else x-z*y for x,y in zip(a,b)]
   for k,x in v.items():
    s=u.get(k,0)-z*x;s=s%p if p else s
    if s:u[k]=s
    else:u.pop(k,None)
  else:
   if a[-1]:
    assert u.get(0,0)
    if p:
     assert all(sum(x*M[i][j] for i,x in u.items())%p==0 for j in range(len(M[0])))
    else:
     den=lcm(*(x.denominator for x in u.values()));u={i:int(x*den) for i,x in u.items()};d=gcd(*u.values());u={i:x//d for i,x in u.items()}
     assert all(sum(x*M[i][j] for i,x in u.items())==0 for j in range(len(M[0])))
    return u
 return None

def primes(n):
 n=abs(int(n));out=set();d=2
 while d*d<=n:
  if n%d==0:
   out.add(d)
   while n%d==0:n//=d
  d+=1
 if n>1:out.add(n)
 return out
class Field:
 def __init__(self,p=0):self.p=p;self.bad=set()
 def num(self,x):return int(x)%self.p if self.p else F(x)
 def norm(self,x):
  if self.p:return x%self.p
  z=F(x);self.bad.add(z.denominator);return z
 def divide(self,x,y):
  assert y
  if self.p:return x*pow(y,-1,self.p)%self.p
  z=F(y);self.bad.add(abs(z.numerator));self.bad.add(z.denominator);return self.norm(F(x)/z)
 def exclude(self,x):
  assert x
  if not self.p:self.bad.add(abs(F(x).numerator));self.bad.add(F(x).denominator)
 def cond(self,T,forbid):
  for t,bad in zip(T,forbid):
   if not any(t[1:]) and t[0] in bad:return False
  return True
 def lin(self,weights,T):return tuple(self.norm(sum(a*t[j] for a,t in zip(weights,T))) for j in range(len(T[0])))
 def restrict(self,T,L):
  i=next((i for i in range(1,len(L)) if L[i]),None)
  if i is None:
   if L[0]:self.exclude(L[0]);return False
   return None # identically missing
  K=[j for j in range(len(L)) if j!=i]
  u=tuple(self.divide(-L[j],L[i]) for j in K)
  return tuple(tuple(self.norm(t[j]+t[i]*v) for j,v in zip(K,u)) for t in T)

def solve_case(E,g,groups,c,forbid,p=0,node_limit=5000,verbose=False):
 rows,systems=make_systems(E,g,groups,c); ns=tuple(n for i,n in groups)
 f=Field(p);l=len(ns)
 T=tuple(tuple(f.num(int(j==i+1)) for j in range(l+1)) for i in range(l))
 L=list(f.lin(ns,T));L[0]=f.norm(L[0]-c)
 T=f.restrict(T,L);assert T is not None and T is not False
 seen={};stats=Counter();unres=[]
 def visit(T):
  if not f.cond(T,forbid):return True
  if T in seen:return seen[T]
  if stats['nodes']>=node_limit:stats['budget']+=1;return False
  stats['nodes']+=1;stats[len(T[0])-1]+=1
  # Classify each row using the exact same affine hyperplane tests.
  # The missing pool parity is h%2 precisely at L=h=1,...,c-1.
  opts={};nchild={};row_bad={}
  for i,(x,e) in enumerate(rows):
   H=set();ff=Field(p);L=ff.lin(x,T);missing=False
   for h in range(1,c):
    if h%2!=e:continue
    U=ff.restrict(T,(ff.norm(L[0]-h),*L[1:]))
    if U is None:missing=True;break
    if U is not False and f.cond(U,forbid):H.add(U)
   if not missing:opts[i]=H;nchild[i]=len(H);row_bad[i]=ff.bad
  assert 0 in opts and not opts[0]
  order=sorted(opts,key=lambda i:(nchild[i],i!=0,i));best=None
  for Q,cols,M in systems:
   if p:w=dual(M,order,p)
   else:
    u=dual(M,order,65537)
    w=dual(M,[i for i in order if i in u]) if u else None
    if u and not w:w=dual(M,order)
   if not w:continue
   children=set().union(*(opts[i] for i in w))
   if best is None or len(children)<len(best[0]):best=(children,w,Q)
   if not children:break
  if best is None:
   stats['unresolved']+=1
   if len(unres)<20:unres.append(T)
   seen[T]=False;return False
  H,w,Q=best;f.exclude(w[0]);f.bad.update(*(row_bad[i] for i in w));stats['duals']+=1;stats['branches']+=len(H)
  good=True
  for U in sorted(H):
   assert len(U[0])<len(T[0]);good=visit(U) and good
  seen[T]=good
  return good
 ok=visit(T);bad=set().union(*(primes(x) for x in f.bad)) if f.bad else set()
 return ok,stats,bad,unres

def compositions(s):
 for a in range(s+1):
  for b in range(s-a+1):yield a,b,s-a-b

@lru_cache(None)
def symmetries(E):
 out=set()
 for a,b in permutations(range(1,4),2):
  for c,d in permutations(range(4,16),2):
   if c//4==d//4:continue
   image=(a,b,c,d)
   def f(x):
    z=0
    for k,i in enumerate(image):
     if x>>k&1:z^=i
    return z
   assert len(set(map(f,range(16))))==16
   if set(map(f,E))==set(E):out.add(tuple(E.index(f(t)) for t in E))
 return sorted(out)

def cases():
 for E in SHAPES:
  seen=set()
  for g in E:
   ts=tuple(t for t in E if t!=g)
   for s in (3,4):
    for ms in compositions(s):
     a=tuple(-1 if t==g else ms[ts.index(t)] for t in E)
     orbit=[]
     for perm in symmetries(E):
      z=[0]*4
      for i,j in enumerate(perm):z[j]=a[i]
      orbit.append(tuple(z))
     if min(orbit) in seen:continue
     seen.add(min(orbit))
     groups=tuple((t,2*m+1) for t,m in zip(ts,ms));forbid=tuple((0,1) if m else () for m in ms)
     yield E,g,ms,groups,2*s-3,forbid

def check_survivor(E,g,groups,c,p=0):
 """The unique remaining point is consistent with every relaxed parity system."""
 ns=tuple(n for i,n in groups);vals=(F(1,4),F(1,4),F(1,2))
 if p:vals=tuple(v.numerator*pow(v.denominator,-1,p)%p for v in vals)
 rows,systems=make_systems(E,g,groups,c)
 known=[]
 for i,(x,e) in enumerate(rows):
  L=sum(a*b for a,b in zip(x,vals));L=L%p if p else L
  if L not in tuple(h for h in range(1,c) if h%2==e):known.append(i)
 for Q,cols,M in systems:assert dual(M,known,p) is None,(Q,p)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=122);ap.add_argument('--limit',type=int,default=5000);ap.add_argument('--prime',type=int,default=0);ap.add_argument('--replay',action='store_true');args=ap.parse_args()
 A=list(cases());assert len(A)==122
 passed=0;bad=Counter();total=Counter();unresolved=[]
 for k,(E,g,ms,groups,c,forbid) in enumerate(A):
  if k<args.start or k>=args.stop:continue
  t=time.monotonic();ok,st,exc,unres=solve_case(E,g,groups,c,forbid,args.prime,args.limit)
  total.update(st);bad.update(exc)
  def validate(p,ok,st,unres):
   assert not st['budget'],(k,p,'budget')
   if k==4:
    vals=(F(1,4),F(1,4),F(1,2))
    if p:vals=tuple(v.numerator*pow(v.denominator,-1,p)%p for v in vals)
    assert not ok and st['unresolved']==1 and unres==[tuple((v,) for v in vals)],(k,p,unres)
    check_survivor(E,g,groups,c,p)
   else:assert ok and not unres,(k,p,unres)
  if args.replay:validate(args.prime,ok,st,unres)
  if args.replay and not args.prime:
   for p in sorted(x for x in exc if x>=11):
    ok2,st2,_,u=solve_case(E,g,groups,c,forbid,p,args.limit)
    validate(p,ok2,st2,u)
  print(k,E,g,ms,ok,dict(st),sorted(exc),round(time.monotonic()-t,2),flush=True)
  passed+=ok
  if not ok:unresolved.append(k);print('UNRES',unres[:3],flush=True)
 print('SUMMARY',passed,dict(total),sorted(bad),unresolved,flush=True)
if __name__=='__main__':main()
