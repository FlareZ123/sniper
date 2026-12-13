"""Exact chamber traversal + Brion polynomials + log-Hessian checks."""
import itertools as I, math, sys, time
from collections import defaultdict, Counter
from functools import reduce,lru_cache
from fractions import Fraction as Q
from chambers import Model, rank, dot, vsum
from fastcheck import subst as fsubst, check, check_key, psd_key

def mul(p,q):
 r=defaultdict(int)
 for i,a in p.items():
  for j,b in q.items():r[tuple(x+y for x,y in zip(i,j))]+=a*b
 return {e:c for e,c in r.items() if c}
def deriv(p,k):return {tuple(v-1 if i==k else v for i,v in enumerate(e)):a*e[k] for e,a in p.items() if e[k]}
def sub(p,q):
 r=defaultdict(int,p)
 for e,a in q.items():r[e]-=a
 return {i:a for i,a in r.items() if a}

def exps(n,d):
 if n==1:yield (d,);return
 for i in range(d+1):
  for z in exps(n-1,d-i):yield (i,)+z

class Cert:
 def __init__(self,m,limit=None):
  self.m=m;self.n=m.N;self.den=1;self.Pcache={};self.ct=[];self.ncell=0;self.nsimplex=0;self.npsd=0;self.nwall=0;self.nmono=0;self.nbad=0;self.start=time.time()
  N=m.N;self.EXPS=[x for d in range(5) for x in exps(N,d)];self.MUL=[math.factorial(sum(x))//math.prod(math.factorial(k) for k in x) for x in self.EXPS]
  T0=m.trees[0];W=[0]*m.m
  for e,w in zip((i for i in range(m.m) if i not in T0),(1,3,9,27)):W[e]=w
  # Sparse contribution polynomial for each tree
  for T,inv in zip(m.trees,m.inv):
   NT=[i for i in range(m.m) if i not in T];L=vsum([tuple(W[e]*x for x in f) for e,f in zip(T,inv)],N);D=[W[e]-dot(L,m.A[e]) for e in NT];assert all(D)
   c=[Q(1),Q(0),Q(0),Q(0),Q(0)]
   for d in D:
    h=[Q(1),Q(-d,2),Q(d*d,12),Q(0),Q(-d**4,720)]
    c=[sum(c[i]*h[k-i] for i in range(k+1)) for k in range(5)]
   q=[Q(24)*c[4-k]/(math.prod(D)*math.factorial(k)) for k in range(5)]
   v={e:q[sum(e)]*a*math.prod(x**k for x,k in zip(L,e)) for a,e in zip(self.MUL,self.EXPS) if all(x or not k for x,k in zip(L,e)) and q[sum(e)]}
   self.ct.append(v);self.den=math.lcm(self.den,*(x.denominator for x in v.values()))
  self.ct=[{e:int(x*self.den) for e,x in v.items() if x} for v in self.ct]
  print('CONTRIB',len(self.ct),'den',self.den,'terms',sum(map(len,self.ct)),flush=True)
 def poly(self,mask):
  if mask in self.Pcache:return self.Pcache[mask]
  p=defaultdict(int)
  for k in mask:
   for e,c in self.ct[k].items():p[e]+=c
  P={}
  for e,c in p.items():
   if c:assert c%self.den==0;P[e]=c//self.den
  self.Pcache[mask]=P
  return P
 def triangulate(self,rs,dim,forms,rays,active):
  if len(rs)==dim:return [rs]
  first=rs[0];faces=set()
  for k in range(len(forms)):
   if active[first]>>k&1:continue
   face=tuple(i for i in rs if active[i]>>k&1)
   if len(face)>=dim-1 and rank([rays[j] for j in face])==dim-1:faces.add(face)
  assert faces
  return [(first,)+f for face in sorted(faces) for f in self.triangulate(face,dim-1,forms,rays,active)]
 def check_cone(self,P,forms,rays,active):
  # A simplicial subdivision suffices, as the same polynomial is used on every piece.
  for t in self.triangulate(tuple(range(len(rays))),self.n,forms,rays,active):
   rr=[rays[i] for i in t];Q=fsubst(P,rr,self.n);ok,z=check(Q,self.n);self.nsimplex+=1
   if not ok:
    print('BAD PSD',self.ncell,'rays',rr,'poly',Q,'why',z,flush=True);raise AssertionError
   self.npsd+=z
 def oncell(self,mask,forms,rays,active,neigh):
  P=self.poly(mask);self.check_cone(P,forms,rays,active)
  for face,fi,qmask in neigh:
   if not qmask:continue
   Q=self.poly(qmask);w=self.m.forms[fi];rr=[rays[i] for i in face];self.nwall+=1
   if P==Q:continue
   D=sub(P,Q)
   assert not fsubst(D,rr,self.n),('wall discontinuity',mask,qmask,face)
   k=next(i for i,v in enumerate(w) if v)
   g=fsubst(deriv(D,k),rr,self.n)
   if any(c*w[k]>0 for c in g.values()):print('BAD WALL',self.ncell,'w',w,'face',rr,'coeff',g,flush=True);raise AssertionError
  # All derivatives along demand generators (optional stronger result)
  g=[deriv(P,k) for k in range(self.n)]
  for a in self.m.A:
   p=defaultdict(int)
   for i,x in enumerate(a):
    if x:
     for e,v in g[i].items():p[e]+=x*v
   q=fsubst({e:v for e,v in p.items() if v},rays,self.n);assert all(v>=0 for v in q.values()),('monotonicity',mask,a,q)
   self.nmono+=1
  self.ncell+=1
  if self.ncell%100==0 or self.ncell==1:print('CERT',self.ncell,'simplices',self.nsimplex,'PSD',self.npsd,'walls',self.nwall,'monotonicity',self.nmono,'elapsed',round(time.time()-self.start,1),'keys',check_key.cache_info().currsize,psd_key.cache_info().currsize,flush=True)

if __name__=='__main__':
 caps=tuple(map(int,sys.argv[1])) if len(sys.argv)>1 and sys.argv[1]!='-' else ();rev=tuple(map(int,sys.argv[3])) if len(sys.argv)>3 else ()
 m=Model(caps,rev);s=Cert(m);seen,known,queue=m.traverse(int(sys.argv[2]) if len(sys.argv)>2 and sys.argv[2]!='-' else None,s.oncell);print('CERT END',s.ncell,'simplices',s.nsimplex,'PSD',s.npsd,'walls',s.nwall,'monotonicity',s.nmono,'elapsed',round(time.time()-s.start,1),'keys',check_key.cache_info(),psd_key.cache_info(),'queue',queue,flush=True)
