#!/usr/bin/env python3
"""Literal symmetric table plus exact projected single-colour profile MDDs."""
from profile_filter19 import filtered,prune
import argparse, itertools as it, math, hashlib, json
A,M,N,R=11,8,19,9
C2=lambda n:n*(n-1)//2
class CNF:
 def __init__(self):self.n=0;self.clauses=[];self.T=self.new();self.F=-self.T;self.clauses.append((self.T,));self.cache={}
 def new(self):self.n+=1;return self.n
 def add(self,*l):
  if self.T in l:return
  s=set(l);s.discard(self.F)
  if any(-x in s for x in s):return
  self.clauses.append(tuple(sorted(s,key=lambda x:(abs(x),x))))
 def AND(self,a,b):
  if a==self.T:return b
  if b==self.T:return a
  if a==self.F or b==self.F or a==-b:return self.F
  if a==b:return a
  key=tuple(sorted((a,b)))
  if key in self.cache:return self.cache[key]
  z=self.new();self.add(-z,a);self.add(-z,b);self.add(z,-a,-b);self.cache[key]=z;return z
 def OR(self,a,b):return -self.AND(-a,-b)
 def any(self,L):
  v=self.F
  for l in L:v=self.OR(v,l)
  return v
 def iff(self,a,b):self.add(-a,b);self.add(a,-b)
 def one(self,L):
  self.add(*L)
  for a,b in it.combinations(L,2):self.add(-a,-b)
 def mono(self,L):
  for a,b in zip(L,L[1:]):self.add(a,-b)
 def u(self,L,k):return self.T if k<=0 else L[k-1] if k<=len(L) else self.F
 def merge(self,L,Q,K):
  L=L[:K];Q=Q[:K]
  if not L:return Q
  if not Q:return L
  fixed=L.count(self.T)+Q.count(self.T)
  if fixed>=K:return [self.T]*K
  if fixed or self.F in L or self.F in Q:
   return [self.T]*fixed+self.merge([l for l in L if abs(l)!=self.T],[l for l in Q if abs(l)!=self.T],K-fixed)
  n,m=len(L),len(Q);out=[self.new() for _ in range(min(n+m,K))]
  for i in range(n+1):
   for j in range(m+1):
    s=i+j
    if 1<=s<=len(out):self.add(-self.u(L,i),-self.u(Q,j),self.u(out,s))
    if s+1<=len(out):self.add(self.u(L,i+1),self.u(Q,j+1),-self.u(out,s+1))
  self.mono(out);return out
 def sum(self,groups,K):
  if K<=0:return []
  groups=[L[:K] for L in groups if L]
  if not groups:return []
  while len(groups)>1:
   groups=[self.merge(groups[i],groups[i+1],K) if i+1<len(groups) else groups[i] for i in range(0,len(groups),2)]
  return groups[0]
 def exactly(self,groups,k):
  if k<0:self.add();return
  out=self.sum(groups,k+1);self.add(self.u(out,k));self.add(-self.u(out,k+1))
 def bounded(self,groups,k):
  if k<0:self.add();return
  self.add(-self.u(self.sum(groups,k+1),k+1))
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.clauses)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.clauses)

def encode(s,variant='profile',cross=False,rankcaps=True):
 c=CNF();s=tuple(s);assert len(s)==M and all(s[b]>>b&1 for b in range(M)) and all((a&b).bit_count()<=1 for a,b in it.combinations(s,2))
 e=[b.bit_count()-1 for b in s];h=[A-v for v in e];g=[[h[b] if z==b else s[b]>>z&1 for z in range(M)]for b in range(M)];mass=sum(C2(x)for x in h);slack=321-mass
 if slack<0:c.add();return c,{}
 X={}
 for x in range(A):
  for y in range(x,A+M):
   L=[]
   for z in range(M):
    if y<A or g[y-A][z]:X[x,y,z]=c.new();L.append(X[x,y,z])
   c.one(L)
 def cell(x,y,z):return X.get((min(x,y),max(x,y),z),c.F)
 for b in range(M):
  for z in range(M):
   if g[b][z]:c.exactly([[cell(x,A+b,z)]for x in range(A)],g[b][z])
 D={};U={};H={};capz=[6 if z==0 else A+1+sum(g[b][z] for b in range(M)if b!=z) for z in range(M)]
 for x in range(A):
  for z in range(M):
   cap=capz[z];ds=c.sum([[cell(x,y,z)]for y in range(A)],min(A,cap)+1);us=c.sum([[cell(x,A+b,z)]for b in range(M)],M)
   hh=c.sum([ds,us],cap+1);c.add(-c.u(hh,cap+1));D[x,z]=ds[:min(A,cap)];U[x,z]=us;H[x,z]=hh[:cap]
  for b in range(M):
   Q=c.sum([H[x,z][:g[b][z]+(M if z==0 else 0)]for z in range(M)],R+1);c.add(c.u(Q,1));c.add(-c.u(Q,R+1))
 c.bounded([[c.u(H[x,0],6)]for x in range(A)],1)
 if rankcaps:
  # For k top rows of color z, heavy mixed contributions of other colors.
  for z in range(M):
   cap=capz[z]
   for k in range(2,A+1):
    den=C2(k);cost=sum(C2(max(0,k-e[b])) for b in range(M)if b!=z);v=R-(cost+den-1)//den
    if z==0:
     for b in range(M):
      low=sum(max(0,k-e[w])for w in range(1,M)if s[b]>>w&1);v=min(v,R-(low+k-1)//k)
    else:
     low=max(0,k-e[0])+sum(max(0,k-e[w])for w in range(1,M)if w!=z and s[z]>>w&1);q=R-(low+k-1)//k
     if q<h[z]:v=min(v,q)
    if v<0:c.add();continue
    if v<cap:c.bounded([[c.u(H[x,z],v+1)]for x in range(A)],k-1)
 # Lex sort A rows by full histogram. Tied rows remain interchangeable.
 def gt(a,b):return c.any([c.AND(u,-c.u(b,k))for k,u in enumerate(a,1)])
 for x in range(A-1):
  pre=c.T
  for z in range(M):
   a,b=H[x,z],H[x+1,z];c.add(-pre,-gt(b,a));pre=c.AND(pre,-gt(a,b))
 deficits=[];mixed_extra=[];cross_extra=[]
 def diffge(a,b,t):
  # a>=b+t: enumerate exact upper bound b<=j and a>=j+t.
  return c.any([c.AND(c.u(a,j+t),-c.u(b,j+1))for j in range(0,len(a)-t+1)])
 for x,y in it.combinations(range(A),2):
  full=[[c.AND(u,v)for u,v in zip(H[x,z],H[y,z])]for z in range(M)]
  Q=c.sum(full,R+1);c.add(c.u(Q,1));c.add(-c.u(Q,R+1));deficits.append([-c.u(Q,k)for k in range(R,0,-1)])
  if False:
   aa=[];mu=[]
   for z in range(M):
    dz=[c.AND(u,v)for u,v in zip(D[x,z],D[y,z])];mz=[c.AND(u,v)for u,v in zip(U[x,z],U[y,z])]
    aa.append(dz);mu.append(mz)
    hv=c.AND(cell(x,A+z,z),cell(y,A+z,z));mixed_extra.append([c.AND(c.u(mz,1),-hv)]);mixed_extra.extend([[v]for v in mz[1:]])
    if cross:
     for t in range(1,min(len(U[x,z]),len(U[y,z]),len(D[x,z]),len(D[y,z]))+1):
      w1=c.AND(diffge(U[x,z],U[y,z],t),diffge(D[y,z],D[x,z],t));w2=c.AND(diffge(U[y,z],U[x,z],t),diffge(D[x,z],D[y,z],t));cross_extra.append([c.OR(w1,w2)])
   c.bounded(aa+mu,R)
 c.bounded(deficits,slack)
 if variant=='basic':return c,X
 # Every true table has at most one mixed rescue position for this budget.
 rescues=[]
 for x in range(A):
  for z in range(M):
   rescues.append([c.AND(c.u(U[x,z],1),-cell(x,A+z,z))])
 c.bounded(rescues,slack//min(h))
 # A rank-zero-independent necessary tuple domain, exact d/f totals and full
 # histogram distribution.  The shared rank regret already includes every
 # AA/mixed/cross penalty, so do not add them a second time.
 ps,bs,S=filtered(s);ps,bs,ok=prune(ps,bs,S)
 if not ok:c.add();return c,X
 Ps=[]
 for z in range(M):
  a=ps[z];maxd=int(a[:,1].max());maxf=int(a[:,2].max());maxh=int(a[:,3].max())
  dg=c.sum([[cell(x,x,z)]for x in range(A)],maxd+1);fg=c.sum([[cell(x,y,z)]for x,y in it.combinations(range(A),2)],maxf+1)
  c.add(-c.u(dg,maxd+1));c.add(-c.u(fg,maxf+1))
  HH=[]
  for k in range(1,maxh+1):
   l=c.sum([[c.u(H[x,z],k)]for x in range(A)],A);HH.append(l)
  for x in range(A):c.add(-c.u(H[x,z],maxh+1))
  p=[c.new()for _ in range(S)];c.mono(p);Ps.append(p)
  # MDD variables: d, f, all H level counts, then regret p.  Alternative
  # orders put the full mass profile first to share common H prefixes.
  vectors=[(int(d),int(f),*(int(sum(v>=k for v in H0))for k in range(1,maxh+1)),int(p0))for p0,d,f,*H0 in a]
  levels=[dg[:maxd],fg[:maxf]]+HH+[p]
  if variant=='profile-h':
   perm=list(range(2,len(levels)-1))+[0,1,len(levels)-1]
   levels=[levels[j]for j in perm];vectors=[tuple(v[j]for j in perm)for v in vectors]
  if variant=='profile-select':
   # Direct profile-selector alternative, one active row suffices. Distinct
   # tuples cannot both satisfy the exact level values.
   sels=[]
   for v in sorted(set(vectors)):
    q=c.new();sels.append(q)
    for L,k in zip(levels,v):c.add(-q,c.u(L,k));c.add(-q,-c.u(L,k+1))
   c.add(*sels)
  else:
   # Reduced ordered MDD: memoize identical child maps at each depth.
   memo={}
   def rec(vs,i):
    if i==len(levels):return c.T
    groups={}
    for v in vs:groups.setdefault(v[i],[]).append(v)
    ch=tuple((k,rec(g,i+1))for k,g in sorted(groups.items()))
    key=(i,ch)
    if key in memo:return memo[key]
    q=c.new();memo[key]=q;L=levels[i];allowed=[]
    for k,j in ch:
     v=c.AND(c.u(L,k),-c.u(L,k+1));allowed.append(c.AND(v,j))
     c.add(-q,-v,j)
    c.add(-q,*allowed)
    return q
   c.add(rec(vectors,0))
 c.exactly(Ps+deficits,S)
 return c,X

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('out');p.add_argument('supports',nargs=8,type=int);p.add_argument('--variant',choices=['basic','profile','profile-h','profile-select'],default='profile');p.add_argument('--cross',action='store_true');p.add_argument('--no-rankcaps',action='store_true');args=p.parse_args();c,X=encode(args.supports,args.variant,args.cross,not args.no_rankcaps);c.write(args.out);print(c.n,len(c.clauses),hashlib.sha256(open(args.out,'rb').read()).hexdigest(),flush=True)
 with open(args.out+'.map','w')as f:json.dump({'masks':args.supports,'cells':[[*k,v]for k,v in X.items()]},f)
