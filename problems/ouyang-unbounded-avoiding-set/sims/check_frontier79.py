#!/usr/bin/env python3
"""Exact signed-polynomial and pair-correlation frontier checker.
Run compiled census_frontier79 on each group; no numerical optimizer needed.
"""
from fractions import Fraction as F
from math import factorial,lcm,prod
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import gzip,json,sys,subprocess
D=10**6
C=10**12

def floor(x):return x.numerator//x.denominator
def ceil(x):return -((-x.numerator)//x.denominator)
def atan_bounds(q,n=45):
 p=sum((F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)),F(0));t=F((-1)**n,(2*n+1)*q**(2*n+1));return min(p,p+t),max(p,p+t)
@lru_cache(None)
def cosine(E):
 a,b=atan_bounds(5),atan_bounds(239);lo,hi=16*a[0]-4*b[1],16*a[1]-4*b[0];assert 3<lo<hi<F(22,7);mid=(lo+hi)/2;out=[]
 for h in range(E//2+1):
  x=2*h*mid/E;err=h*(hi-lo)/E+F(22,7)**48/factorial(48);t=sum(((-1)**k*x**(2*k)/factorial(2*k) for k in range(24)),F(0));out.append((floor(C*(t-err)),ceil(C*(t+err))))
 return out

def group_types(n,div=1):
 if n>=2 and n%div==0:yield (n,)
 for q in range(2,int(n**0.5)+1):
  if n%q or q%div:continue
  for tail in group_types(n//q,q):yield (q,)+tail

def all_types(n):return set(group_types(n))

class Group:
 def __init__(self,q):
  self.q=q;self.N=N=prod(q);self.E=E=lcm(*q);self.mul=[prod(q[:i]) for i in range(len(q))];self.coords=[tuple(x//m%k for m,k in zip(self.mul,q)) for x in range(N)];self.neg=[self.sub(0,x) for x in range(N)];self.chars=[j for j in range(1,N) if j<=self.neg[j]];cos=cosine(E)
  self.cv=[]
  for j in self.chars:
   row=[]
   for h in range(N):
    z=sum(a*b*(E//k) for a,b,k in zip(self.coords[j],self.coords[h],q))%E;row.append(cos[min(z,E-z)])
   self.cv.append(row)
 def add(self,x,y):return sum((a+b)%k*m for a,b,k,m in zip(self.coords[x],self.coords[y],self.q,self.mul))
 def sub(self,x,y):return sum((a-b)%k*m for a,b,k,m in zip(self.coords[x],self.coords[y],self.q,self.mul))
 def cvec(self,h):return [r[h][1] for r in self.cv]
 def pvec(self,p):
  base=C*sum(b*b for t,b in p);v=[base]*len(self.chars)
  for (x,a),(y,b) in combinations(p,2):
   h=self.sub(x,y);ab=2*a*b;i=int(ab>0)
   for j,r in enumerate(self.cv):v[j]+=ab*r[h][i]
  return v
 def h2(self,S):
  out=[]
  for h in range(1,self.N):
   if self.add(h,h)!=0:continue
   proj=lambda x:min(x,self.add(x,h))
   ds={proj(self.sub(x,y)) for x in S for y in S if x!=y}
   if len(set(map(proj,S)))==6 and len(ds)==30 and 0 not in ds:out.append(h)
  return out
 @lru_cache(None)
 def lower(self,a,d):
  N=self.N
  def ok(q,e):return q==0 or (e>=4 and 4*q<=e*((e-1)//3))
  vals=[(qa,qd) for qa in range(max(0,2*a-N),a+1) for qd in range(max(0,2*d-N),d+1) if ok(qd,N-2*a+qa) and ok(qa,N-2*d+qd)]
  return (min(x for x,y in vals),min(y for x,y in vals)) if vals else None

def minsq(n,s):q,r=divmod(s,n);return n*q*q+(2*q+1)*r

def setup(g,S,cert):
 # cert = [farkas bit, q list [h,w], pair list [i,j,w], polynomial list [w,[[t,b],...]]]
 f,Q,P,B=cert;assert f in (0,1);N=g.N
 v=[0]*len(g.chars) if f else [D*x for x in g.pvec([(s,1) for s in S])];weights=[0]*6
 for h,w in Q:
  assert 0<h<N and type(w)==int and w>0
  v=[x+w*y for x,y in zip(v,g.cvec(h))]
 for i,j,w in P:
  assert 0<=i<j<6 and type(w)==int and w>0
  weights[i]+=w;weights[j]+=w;v=[x+w*y for x,y in zip(v,g.cvec(g.sub(S[i],S[j])))]
 for w,p in B:
  assert type(w)==int and w>0 and p and len({t for t,b in p})==len(p) and all(0<=t<N and type(b)==int and b for t,b in p)
  v=[x+w*y for x,y in zip(v,g.pvec(p))]
 return f,Q,P,B,max(v),max(weights),sum(weights)

def value(g,cert,d,L,m,req,h=0,HL=0):
 # Positive integer margin means the necessary constraints are contradicted.
 f,Q,P,B,alpha,wmax,wsum=cert;N=g.N;V=d*(N-d)
 cost=sum(w*(N*(max(L,HL) if t==h else L)-d*d) for t,w in Q)
 cost+=sum(w*(N*(d+1)-d*d) for i,j,w in P)
 for w,p in B:
  T=sum(b for t,b in p);r=T*d//N;cost+=w*((2*r+1)*d*T*N-N*N*r*(r+1)-T*T*d*d)
 u=alpha*V-C*cost+C*N*((m-6)*wmax+wsum)
 return -u if f else req*N*D*C-36*d*d*D*C-u

def candidates(g,S):
 N=g.N;cap=max(g.pvec([(s,1) for s in S]));out=[]
 for a in range(1,(N+1)//2+1):
  d=N+1-a
  if d>=N:continue
  if C*(6*a*d-N*a)**2>cap*a*d*(N-a)*(N-d):continue
  low=g.lower(a,d)
  if low is None:continue
  LA,LD=low
  for m in range(6,a+1):
   if C*(6*a*d-N*m)**2>cap*a*d*(N-a)*(N-d):continue
   va=m+minsq(N-a,6*d-m);vd=m+minsq(N-d,6*a-m)
   if va*N*C>36*d*d*C+cap*d*(N-d) or vd*N*C>36*a*a*C+cap*a*(N-a):continue
   out.append((a,d,m,LA,LD,va,vd))
 return out

def covers(g,S,c,certs):
 a,d,m,LA,LD,va,vd=c
 if any(value(g,z,d,LD,m,va)>0 or value(g,z,a,LA,m,vd)>0 for z in certs):return True
 for h in g.h2(S):
  if any(value(g,z,d,LD,m,va,h,34)>0 for z in certs) and any(value(g,z,a,LA,m,vd,h,34)>0 for z in certs):return True
 return False

def check(g,record):
 c,count,nsets,S,certs=record;N=g.N
 assert len(S)==len(set(S))==6 and all(0<=s<N for s in S)
 assert len({g.sub(s,t) for s in S for t in S if s!=t})==30
 certs=[setup(g,S,z) for z in certs];cs=candidates(g,S);surv=[z for z in cs if not covers(g,S,z,certs)]
 assert not surv,(g.q,c,S,surv)
 return len(cs),len(certs)

def main(path,census):
 with gzip.open(path,'rt') if str(path).endswith('.gz') else open(path) as f:d=json.load(f)
 assert d['den']==D
 lo,hi=d['range'];assert lo>=156 and hi>=lo
 expected={(n,q) for n in range(lo,hi+1) for q in all_types(n)}
 assert {(prod(rec[0]),tuple(rec[0])) for rec in d['groups']}==expected
 assert len(d['groups'])==len(expected)
 total=0;triples=0;numcert=0;assign=0
 for q,recs in d['groups']:
  N=prod(q);g=Group(q)
  p=subprocess.run([str(census),*map(str,q)],check=True,text=True,capture_output=True)
  censusrows=[list(map(int,l.split())) for l in p.stdout.splitlines() if l.strip()]
  assert censusrows==[[c,count,nsets,*S] for c,count,nsets,S,certs in recs],(q,censusrows)
  assert sum(r[1] for r in recs)==sum(row[1] for row in censusrows)
  local=0
  for rec in recs:
   t,k=check(g,rec);triples+=t;numcert+=k;local+=t;assign+=rec[1]
  total+=len(recs);print('PASS group',q,'classes',len(recs),'assignments',sum(r[1] for r in recs),'initial triples',local,flush=True)
 print('PASS range',lo,hi,'groups',len(expected),'classes',total,'normalized survivors',assign,'initial triples',triples,'certificates',numcert,flush=True)
if __name__=='__main__':
 main(Path(sys.argv[1]),Path(sys.argv[2]).resolve())
