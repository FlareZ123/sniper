"""Exact degree-five Brion polynomial and log-Hessian certificate for R10."""
import itertools as I, math, sys, time
from collections import defaultdict, Counter
from functools import reduce, lru_cache
from fractions import Fraction as Q
from r10_chambers89 import Model, rank, dot, vsum, checktu

RADIX=11
SCALE=math.factorial(5)
def mul(p,q):
 r=defaultdict(int)
 for i,a in p.items():
  for j,b in q.items():r[i+j]+=a*b
 return {i:a for i,a in r.items() if a}
def der(p,k):
 t=RADIX**k;return {i-t:a*((i//t)%RADIX) for i,a in p.items() if (i//t)%RADIX}
def sub(p,q):
 r=defaultdict(int,p)
 for i,a in q.items():r[i]-=a
 return {i:a for i,a in r.items() if a}
def subst(P,rs,N=5):
 powers=[]
 for i in range(N):
  l={RADIX**j:int(r[i]) for j,r in enumerate(rs) if r[i]};pp=[{0:1}]
  for _ in range(5):pp.append(mul(pp[-1],l))
  powers.append(pp)
 out=defaultdict(int)
 for e,c in P.items():
  q={0:c}
  for i,k in enumerate(e):
   if k:q=mul(q,powers[i][k])
  for t,v in q.items():out[t]+=v
 return {e:v for e,v in out.items() if v}
def psd(M):
 while M:
  if any(M[i][i]<0 for i in range(len(M))):return False
  i=next((i for i in range(len(M)) if M[i][i]>0),None)
  if i is None:return not any(v for r in M for v in r)
  p=M[i][i];idx=[j for j in range(len(M)) if j!=i]
  M=[[p*M[j][k]-M[j][i]*M[i][k] for k in idx] for j in idx]
  g=reduce(math.gcd,(v for r in M for v in r),0)
  if g>1:M=[[v//g for v in r] for r in M]
 return True

def check(P,n):
 if any(c<0 for c in P.values()):return False,'negative coefficient'
 if P[0]!=SCALE:return False,'constant'
 g=[der(P,i) for i in range(n)];M={}
 for i,j in I.combinations_with_replacement(range(n),2):
  for e,v in sub(mul(g[i],g[j]),mul(P,der(g[i],j))).items():
   if e not in M:M[e]=[[0]*n for _ in range(n)]
   M[e][i][j]=M[e][j][i]=v
 for e,m in M.items():
  if not psd(m):return False,(tuple((e//RADIX**i)%RADIX for i in range(n)),m)
 return True,len(M)
def exps(n,d):
 if n==1:yield (d,);return
 for i in range(d+1):
  for z in exps(n-1,d-i):yield (i,)+z

def deriv(p,k):return {tuple(v-1 if i==k else v for i,v in enumerate(e)):a*e[k] for e,a in p.items() if e[k]}
class Cert:
 def __init__(self,m):
  self.m=m;self.n=m.N;self.den=1;self.Pcache={};self.ct=[];self.ncell=0;self.nsimplex=0;self.npsd=0;self.nwall=0;self.nmono=0;self.start=time.time()
  N=m.N;EXPS=[x for d in range(6) for x in exps(N,d)];MUL=[math.factorial(sum(x))//math.prod(math.factorial(k) for k in x) for x in EXPS]
  T0=m.trees[0];W=[0]*m.m
  for e,w in zip((i for i in range(m.m) if i not in T0),(1,3,9,27,81)):W[e]=w
  for T,inv in zip(m.trees,m.inv):
   NT=[i for i in range(m.m) if i not in T];L=vsum([tuple(W[e]*x for x in f) for e,f in zip(T,inv)],N);D=[W[e]-dot(L,m.A[e]) for e in NT];assert all(D)
   c=[Q(1),Q(0),Q(0),Q(0),Q(0),Q(0)]
   for d in D:
    h=[Q(1),Q(-d,2),Q(d*d,12),Q(0),Q(-d**4,720),Q(0)]
    c=[sum(c[i]*h[k-i] for i in range(k+1)) for k in range(6)]
   q=[Q(-SCALE)*c[5-k]/(math.prod(D)*math.factorial(k)) for k in range(6)]
   v={e:q[sum(e)]*a*math.prod(x**k for x,k in zip(L,e)) for a,e in zip(MUL,EXPS) if all(x or not k for x,k in zip(L,e)) and q[sum(e)]}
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
   if c:assert c%self.den==0,(e,c,self.den);P[e]=c//self.den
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
  for t in self.triangulate(tuple(range(len(rays))),self.n,forms,rays,active):
   rr=[rays[i] for i in t];Q=subst(P,rr,self.n);ok,z=check(Q,self.n);self.nsimplex+=1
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
   assert not subst(D,rr,self.n),('wall discontinuity',mask,qmask,face)
   k=next(i for i,v in enumerate(w) if v)
   g=subst(deriv(D,k),rr,self.n)
   if any(c*w[k]>0 for c in g.values()):print('BAD WALL',self.ncell,'w',w,'face',rr,'coeff',g,flush=True);raise AssertionError
  g=[deriv(P,k) for k in range(self.n)]
  for a in self.m.A:
   p=defaultdict(int)
   for i,x in enumerate(a):
    if x:
     for e,v in g[i].items():p[e]+=x*v
   q=subst({e:v for e,v in p.items() if v},rays,self.n);assert all(v>=0 for v in q.values()),('monotonicity',mask,a,q)
   self.nmono+=1
  self.ncell+=1
  print('CERT',self.ncell,'simplices',self.nsimplex,'PSD',self.npsd,'walls',self.nwall,'monotonicity',self.nmono,'elapsed',round(time.time()-self.start,2),flush=True)

if __name__=='__main__':
 checktu();m=Model();s=Cert(m);m.traverse(None,s.oncell);print('CERT END',s.ncell,'simplices',s.nsimplex,'PSD',s.npsd,'walls',s.nwall,'monotonicity',s.nmono,flush=True)
