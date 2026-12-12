from fractions import Fraction as F
from itertools import product, permutations, combinations, combinations_with_replacement
from functools import lru_cache
from collections import Counter, defaultdict
import json, time
T=6

@lru_cache(None)
def H(r,s=3):return 1/(1-F(1,r)-F(1,s))
@lru_cache(None)
def ff(r,s):
 h=H(r,s);return h-h*h/H(s)/s

def degree_sequences(n,total,lo=1,prev=None):
 if n==0:
  if total==0:yield ()
  return
 if prev is None:prev=total
 for d in range(min(prev,total-(n-1)*lo),lo-1,-1):
  if total-d<lo*(n-1) or total-d>d*(n-1):continue
  for a in degree_sequences(n-1,total-d,lo,d):yield (d,)+a

def connected(A):
 reached={0}; stack=[0]
 while stack:
  i=stack.pop()
  for j,x in enumerate(A[i]):
   if x and j not in reached:reached.add(j);stack.append(j)
 return len(reached)==len(A)

def canon(A,degs):
 groups=[tuple(i for i,d in enumerate(degs) if d==r) for r in sorted(set(degs),reverse=True)]
 best=None
 for p in product(*(permutations(g) for g in groups)):
  p=sum(p,());key=tuple(A[p[i]][p[j]] for i in range(len(p)) for j in range(i+1,len(p)))
  if best is None or key<best:best=key
 return best

def rows(A,rs,i=0):
 n=len(rs)
 if i==n:
  yield A
  return
 if rs[i]==0:
  yield from rows(A,rs,i+1);return
 js=list(range(i+1,n))
 def assign(k,left):
  if k==len(js):
   if left==0:
    old=rs[i];rs[i]=0;yield from rows(A,rs,i+1);rs[i]=old
   return
  j=js[k]
  for x in range(min(left,rs[j])+1):
   if left-x>sum(rs[h] for h in js[k+1:]):continue
   A[i][j]=A[j][i]=x;rs[j]-=x
   yield from assign(k+1,left-x)
   rs[j]+=x;A[i][j]=A[j][i]=0
 yield from assign(0,rs[i])

@lru_cache(None)
def shapes(e):
 out=[]
 for n in range(2,e+2):
  keys=set()
  for ds in degree_sequences(n,2*e):
   if ds[0]>e:continue
   for A in rows([[0]*n for _ in range(n)],list(ds)):
    if not connected(A):continue
    key=canon(A,ds)
    if key in keys:continue
    keys.add(key)
    B=[[0]*n for _ in range(n)];k=0
    for i in range(n):
     for j in range(i+1,n):B[i][j]=B[j][i]=key[k];k+=1
    E=tuple((i,j) for i in range(n) for j in range(i+1,n) for _ in range(B[i][j]))
    out.append((ds,E))
 return tuple(out)

def bipart(ds,E):
 n=len(ds);c=[None]*n;c[0]=0;st=[0]
 while st:
  i=st.pop()
  for j,k in E:
   if k==i:j,k=k,j
   if i!=j:continue
   if c[k] is None:c[k]=1-c[i];st.append(k)
   elif c[k]==c[i]:return None
 return c

# affine representation of g_z, from exact A32 identity

def aff_g(d,r,e,s,f):
 R=F(2,3)-F(1,d);T=1/H(r);V=1/H(s)
 return R*(1-R)+T*(1-R-T), -R-T*(1+e+R*(e*H(r)-f*H(s)))

@lru_cache(None)
def Ccap(d,r,a):
 h=H(r);D=a*h+(r-a)*max(ff(r,s) for s in range(3,d));return h-h*h/D

@lru_cache(None)
def types_for(d,e):
 # connected typed components with e edges, initial necessary tests
 types=[(r,l) for r in range(3,d) for l in range(1,3 if r==3 else 2)]
 R=F(2,3)-F(1,d);c=1/R
 bound=F(T-1)/(T*(1-R)-1)
 caps={(r,a):Ccap(d,r,a) for r,l in types for a in range(1,min(r,e)+1)}
 out=[]
 for ds,E in shapes(e):
  b=bipart(ds,E)
  if b is None: pairs=[(x,x) for x in types];b=[0]*len(ds)
  else:pairs=product(types,repeat=2)
  seen=set()
  for x,y in pairs:
   labs=tuple((x,y)[j] for j in b)
   if any(a>r for a,(r,l) in zip(ds,labs)):continue
   if any(caps[(labs[i][0],ds[i])]+caps[(labs[j][0],ds[j])]<=bound for i,j in E):continue
   g=[None]*len(ds);mu=None;ok=True
   for i,j in E:
    for z,w in [(i,j),(j,i)]:
     r,l=labs[z];s,f=labs[w]
     gg=aff_g(d,r,l,s,f)
     if gg[1]>=0:raise ValueError((d,r,l,s,f,gg))
     if gg[0]<R/T+1/(r*H(r)):ok=False;break
     if g[z] is not None and g[z]!=gg:raise ValueError('inconsistent type')
     g[z]=gg
     if ds[z]==r:
      val=1+2*l+R*(l*H(r)-f*H(s))
      if val<3 or (val*d).denominator!=1 or (val*T).denominator!=1 or (mu is not None and mu!=val):ok=False;break
      mu=val
    if not ok:break
   if not ok:continue
   # canonicalize types under shape automorphisms by sorted degree groups
   # if b is bipartite, only possible duplicate is part swap, compare colored edge pattern
   n=len(ds);groups=[tuple(i for i,a in enumerate(ds) if a==r) for r in sorted(set(ds),reverse=True)]
   if x!=y and b.count(0)==b.count(1):
    # use exact canonical shape+color key by automorphisms (small)
    adj=Counter(tuple(sorted(z)) for z in E)
    candidates=[]
    for pp in product(*(permutations(g) for g in groups)):
     p=sum(pp,())
     if all(adj[i,j]==adj[tuple(sorted((p[i],p[j])))] for i in range(n) for j in range(i+1,n)):
      candidates.append(tuple(labs[p[i]] for i in range(n)))
    key=min(candidates)
   else:key=labs
   if key in seen:continue
   seen.add(key)
   out.append((ds,E,labs,tuple(g),mu))
 return tuple(out)

def combine(d,t,minimum=1):
 if t==0:yield ();return
 for e in range(minimum,t+1):
  for k,comp in enumerate(types_for(d,e)):
   if e==t:yield (comp,);continue
   # overcount equal-size components, avoid by lexicographic representation below
   for tail in combine(d,t-e,e):
    if len(tail) and len(tail[0][1])==e and str(comp)>str(tail[0]):continue
    yield (comp,)+tail

def flatten(comps):
 ds=[];E=[];labs=[];g=[];mus=set()
 for a,b,c,h,mu in comps:
  E += [(i+len(ds),j+len(ds)) for i,j in b];ds+=a;labs+=c;g+=h
  if mu is not None:mus.add(mu)
 if len(mus)>1:return None
 return tuple(ds),tuple(E),tuple(labs),tuple(g),next(iter(mus)) if mus else None
