#!/usr/bin/env python3
"""Rank-coupled finite (19,8) profile relaxation or literal table.
Independent rank-graph channel with exact nonnegative regret+deficit budget.
"""
import argparse,itertools as it,math,hashlib
A,M,N,R=11,8,19,9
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

def caps_for(s):
 e=[b.bit_count()-1 for b in s];h=[A-v for v in e];L=[sum(z!=b and s[b]>>z&1 for b in range(M)) for z in range(M)]
 caps=[[A+1+L[z] for r in range(A)]for z in range(M)]
 for z in range(M):
  for r in range(A):
   k=r+1;cap=caps[z][r]
   if z==0:cap=min(cap,5 if r or all(x==2 for x in e) else 6)
   if k>=2:
    den=math.comb(k,2);cost=sum(math.comb(max(0,k-e[b]),2) for b in range(M) if b!=z);cap=min(cap,R-(cost+den-1)//den)
   if z==0:
    for b in range(M):
     low=sum(max(0,k-e[w])for w in range(1,M)if s[b]>>w&1);cap=min(cap,R-(low+k-1)//k)
   else:
    low=max(0,k-e[0])+sum(max(0,k-e[w])for w in range(1,M)if w!=z and s[z]>>w&1);q=R-(low+k-1)//k
    if q<h[z]:cap=min(cap,q)
   caps[z][r]=max(0,cap)
 # Project row support: mass and exact overlap with B give independent caps for each mask and star.
 mx=[0]*M
 for mask in range(1,1<<M):
  if any(not mask&b for b in s):continue
  off=[(s[b]&mask&~1&~(1<<b)).bit_count()for b in range(M)]
  for st in range(1 if mask&1 else 0,(5 if all(x==2 for x in e) else 6)+1 if mask&1 else 1):
   if st+off[0]>R:continue
   hi=[st]+[0]*(M-1);ok=True
   for z in range(1,M):
    q=R-st-off[z]
    if q<0 or ((mask>>z&1) and q<1):ok=False;break
    if mask>>z&1:hi[z]=min(A+1+L[z],q)if q<h[z]else A+1+L[z]
   if not ok or sum(hi)<N:continue
   mx[0]=max(mx[0],st)
   for z in range(1,M):
    if mask>>z&1:mx[z]=max(mx[z],min(hi[z],N-st-((mask&~1).bit_count()-1)))
 for z in range(M):
  for r in range(A):caps[z][r]=min(caps[z][r],mx[z])
 # Separated symmetric-cell cut bound from the top-k rows, one color excluded.
 lb=[None]*(A+1)
 for k in range(2,A+1):
  D=sorted([r for r in range(k)]*(M-1));F=sorted([r+u for r in range(k)for u in range(r+1,k)]*(M-1));T=sorted([r for r in range(k)for _ in range(A-k)]*(M-1))
  D=[0]+list(it.accumulate(D));F=[0]+list(it.accumulate(F));T=[0]+list(it.accumulate(T));v=[100000]*(A*k+1)
  for d in range(k+1):
   for f in range(math.comb(k,2)+1):
    for t in range(k*(A-k)+1):v[d+2*f+t]=min(v[d+2*f+t],D[d]+F[f]+T[t])
  for i in range(A*k-1,-1,-1):v[i]=min(v[i],v[i+1])
  lb[k]=v
 for z in range(M):
  for r in range(1,A):caps[z][r]=min(caps[z][r],caps[z][r-1])
  for k in range(2,A+1):
   mix=sum(math.comb(max(0,k-e[b]),2)for b in range(M)if b!=z)
   def test(u):
    H=[max(u,int(r<h[z]))for r in range(k)]
    if any(v>caps[z][r]for r,v in enumerate(H)):return False
    mass=sum(H);cost=sum(r*v for r,v in enumerate(H));need=A*k+max(0,k-e[z]);best=cost+lb[k][max(0,need-mass)]
    for r in range(k):
     for _ in range(H[r],caps[z][r]):
      mass+=1;cost+=r;best=min(best,cost+lb[k][max(0,need-mass)])
    return best+mix<=R*math.comb(k,2)
   u=caps[z][k-1]
   while u>=0 and not test(u):u-=1
   if u<0:return None
   for r in range(k-1,A):caps[z][r]=min(caps[z][r],u)
 return caps

def encode(s,mode='profile',coupled=True):
 c=CNF();s=tuple(s);assert len(s)==M and all(s[b]>>b&1 for b in range(M));g=[[A+1-s[b].bit_count()if z==b else s[b]>>z&1 for z in range(M)]for b in range(M)]
 S0=R*math.comb(A,2)-174-sum(math.comb(k,2)for row in g for k in row)
 caps=caps_for(s)
 if S0<0 or caps is None:c.add();return c,{}
 X={}
 for x in range(A):
  for y in range(x if mode=='literal' else A,A+M):
   Z=range(M)if y<A else [z for z in range(M)if g[y-A][z]];L=[]
   for z in Z:X[x,y,z]=c.new();L.append(X[x,y,z])
   c.one(L)
 def cell(x,y,z):
  if x>y:x,y=y,x
  return X.get((x,y,z),c.F)
 for b in range(M):
  for z in range(M):
   if g[b][z]:c.exactly([[cell(x,A+b,z)]for x in range(A)],g[b][z])
 H={}
 for x in range(A):
  for z in range(M):
   cap=caps[z][x]if z==0 else caps[z][0]
   if mode=='profile':
    L=[c.new()for _ in range(cap)];c.mono(L)
    Q=c.sum([[cell(x,A+b,z)]for b in range(M)],M)
    for k in range(1,len(Q)+1):c.add(-c.u(Q,k),c.u(L,k))
   else:
    Q=c.sum([[cell(x,y,z)]for y in range(A+M)if cell(x,y,z)!=c.F],cap+1);c.add(-c.u(Q,cap+1));L=Q[:cap]
   H[x,z]=L
  if mode=='profile':c.exactly([H[x,z]for z in range(M)],N)
  for b in range(M):
   Q=c.sum([H[x,z][:g[b][z]+(M if z==0 else 0)]for z in range(M)],R+1);c.add(c.u(Q,1));c.add(-c.u(Q,R+1))
 # Pair-overlap and exact shared deficit budget.
 deficits=[]
 for x,y in it.combinations(range(A),2):
  Q=c.sum([[c.AND(u,v)for u,v in zip(H[x,z],H[y,z])]for z in range(M)],R+1)
  c.add(c.u(Q,1));c.add(-c.u(Q,R+1));deficits.append([-c.u(Q,k)for k in range(R,0,-1)])
 c.bounded(deficits,S0)
 GT={}
 def gt(x,y,z):
  key=(x,y,z)
  if key not in GT:GT[key]=c.any([c.AND(u,-c.u(H[y,z],k))for k,u in enumerate(H[x,z],1)])
  return GT[key]
 for x in range(A-1):
  y=x+1;pre=c.T
  for z in range(M):c.add(-pre,-gt(y,x,z));pre=c.AND(pre,-gt(x,y,z))
 Rank={}
 for z in range(M):
  for x in range(A):Rank[x,z]=[c.T]*x+[c.F]*(A-1-x)if z==0 else c.sum([[gt(y,x,z)if y>x else -gt(x,y,z)]for y in range(A)if y!=x],A-1)
 # Ranked independent color graphs, exact d/f totals and signatures.
 costs=[];diags=[];off=[];E={};Y={}
 for z in range(M):
  for r in range(A):
   for t in range(r,A):
    l=c.new();E[z,r,t]=l;(diags if r==t else off).append([l]);w=r if r==t else r+t;q=1 if r==t else 5
    if w!=q:costs.append([l if w>q else -l]*abs(w-q))
  for b in range(M):
   if not g[b][z]:continue
   for r in range(A):
    l=c.new();Y[z,b,r]=l;q=g[b][z]
    if r!=q:costs.append([l if r>q else -l]*abs(r-q))
   c.exactly([[Y[z,b,r]]for r in range(A)],q)
  D={k:c.sum([[c.u(H[x,z],k)]for x in range(A)],A)for k in range(1,caps[z][0]+1)}
  for r in range(A):
   L=[[E[z,min(r,t),max(r,t)]]for t in range(A)]+[[Y[z,b,r]]for b in range(M)if g[b][z]]
   Q=c.sum(L,caps[z][r]+1);c.add(-c.u(Q,caps[z][r]+1))
   for k in range(1,caps[z][0]+1):c.iff(c.u(Q,k),c.u(D[k],r+1))
   if coupled or mode=='literal':
    for x in range(A):
     p=c.AND(c.u(Rank[x,z],r),-c.u(Rank[x,z],r+1))
     for b in range(M):
      if g[b][z]:u=Y[z,b,r];v=cell(x,A+b,z);c.add(-p,-u,v);c.add(-p,u,-v)
     if mode=='literal':
      u=E[z,r,r];v=cell(x,x,z);c.add(-p,-u,v);c.add(-p,u,-v)
      for t in range(r+1,A):
       for y in range(A):
        if x==y:continue
        pr=c.AND(c.u(Rank[y,z],t),-c.u(Rank[y,z],t+1));u=E[z,r,t];v=cell(x,y,z);c.add(-p,-pr,-u,v);c.add(-p,-pr,u,-v)
 c.exactly(diags,A);c.exactly(off,math.comb(A,2));c.exactly(costs+deficits,S0)
 return c,X
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('out');p.add_argument('supports',nargs=8,type=int);p.add_argument('--mode',choices=['profile','literal'],default='profile');p.add_argument('--uncoupled',action='store_true');args=p.parse_args();c,X=encode(args.supports,args.mode,not args.uncoupled);c.write(args.out);print(c.n,len(c.clauses),hashlib.sha256(open(args.out,'rb').read()).hexdigest(),flush=True)
