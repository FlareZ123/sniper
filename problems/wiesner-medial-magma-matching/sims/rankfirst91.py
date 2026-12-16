#!/usr/bin/env python3
"""Direct rank-first literal no-rescue C=9 SAT encoding.  Standard library only."""
import argparse, itertools as it, math, hashlib
A,M,R,N=11,8,9,19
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
 def amo(self,L):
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

def encode(s, *, edge_mode='full', pressure=False):
 c=CNF();s=tuple(s);assert len(s)==M and all(s[z]>>z&1 for z in range(M))
 h=[12-mask.bit_count()for mask in s]
 arcs=[(b,z)for b in range(M)for z in range(M)if b!=z and s[b]>>z&1]
 L=[sum(z==w for b,w in arcs)for z in range(M)]
 assert len(arcs)==14 and sum(math.comb(v,2)for v in h)==309 and sum(math.comb(v,2)for v in L)==9
 assert min(h)>=7 and L[0]==0
 budget=3;costs=[]
 # Assign each literal off-heavy cell to one physical row.  C=9 equality and no rescue imply directed matching.
 X={(x,b,z):c.new()for x in range(A)for b,z in arcs}
 for b,z in arcs:c.one([X[x,b,z]for x in range(A)])
 V={};W={}
 for x in range(A):
  for z in range(M):
   outgoing=[X[x,b,w]for b,w in arcs if b==z]
   incoming=[X[x,b,w]for b,w in arcs if w==z]
   c.amo(outgoing+incoming)
   V[x,z]=-c.any(outgoing) # own-heavy (also mixed positive)
   W[x,z]=c.any(incoming) # mixed >=2
   c.add(-W[x,z],V[x,z])
 # At least eight nondefault rows.
 c.bounded([[-c.any([X[x,b,z]for b,z in arcs])]for x in range(A)],3)
 P={};F={};HR={};UR={};H={};E={};T={};loops=[];edges=[]
 # Rank z=0 physical order breaks common row-permutation symmetry.
 for z in range(M):
  for x in range(A):
   for r in range(A):P[x,z,r]=(c.T if x==r else c.F)if z==0 else c.new()
   c.one([P[x,z,r]for r in range(A)])
  for r in range(A):c.one([P[x,z,r]for x in range(A)])
  # In no restoration, positive mixed entries coincide with positive H, so exactly ranks < h are positive.
  for r in range(A):
   w=r-L[z];v=c.F if r>=h[z] or L[z]==0 or w>budget else c.T if w < -budget else c.new()
   UR[z,r]=v
   if w:costs.append([v if w>0 else -v]*abs(w))
  c.exactly([[UR[z,r]]for r in range(A)],L[z])
  for r in range(A):
   for t in range(r,A):
    w=r-1 if r==t else r+t-5
    v=c.F if r>=h[z] or t>=h[z] or w>budget else c.T if w < -budget else c.new()
    F[z,r,t]=F[z,t,r]=v
    if w:costs.append([v if w>0 else -v]*abs(w))
    (loops if r==t else edges).append([v])
  # Exact H and rank ordering.  All d from rank graph; one loop contributes one.
  for r in range(A):
   q=c.sum([[F[z,r,t]]for t in range(A)]+[[UR[z,r]]],10)
   HR[z,r]=[c.T]+q if r<h[z] else []
   if z==0:c.add(-c.u(HR[z,r],7));HR[z,r]=HR[z,r][:6]
   if r:
    for k in range(1,len(HR[z,r])+1):c.add(-c.u(HR[z,r],k),c.u(HR[z,r-1],k))
  mx=max(map(len,(HR[z,r]for r in range(A))))
  # Physical H: rank transport, support and second-layer transport.
  for x in range(A):
   H[x,z]=HR[z,x] if z==0 else [c.new()for _ in range(mx)]
   c.mono(H[x,z])
   for r in range(A):
    p=P[x,z,r]
    c.add(-p,V[x,z]if r<h[z]else -V[x,z]);u=UR[z,r];v=W[x,z];c.add(-p,-u,v);c.add(-p,u,-v)
    for k in range(1,mx+1):
     u=c.u(HR[z,r],k);v=c.u(H[x,z],k);c.add(-p,-u,v);c.add(-p,u,-v)
  # Rank adjacency transported through one intermediate; no O(n^4) clauses.
  for x in range(A):
   for t in range(A):
    if edge_mode=='loops' and x!=t: # unused in loop-only case, but keep direct loop channel below
     continue
    if edge_mode=='full':
     v=c.new();T[x,z,t]=v
     for r in range(A):
      p=P[x,z,r];q=F[z,r,t];c.add(-p,-q,v);c.add(-p,q,-v)
   for y in range(x,A):
    if edge_mode=='loops' and x!=y:continue
    v=c.new();E[x,y,z]=E[y,x,z]=v
    for t in range(A):
     p=P[y,z,t];q=T[x,z,t] if edge_mode=='full' else F[z,t,t];c.add(-p,-q,v);c.add(-p,q,-v)
 c.exactly(loops,A);c.exactly(edges,55)
 for x in range(A):
  for y in range(x,A):
   if edge_mode=='loops' and x!=y:continue
   c.one([E[x,y,z]for z in range(M)])
  # Full mass 19 redundant for the literal model, useful also in loop-only relaxation.
  c.exactly([H[x,z]for z in range(M)],N)
  for b in range(M):
   c.bounded([H[x,0]]+[H[x,z][:h[b]if z==b else int(bool(s[b]>>z&1))]for z in range(1,M)],R)
 for x,y in it.combinations(range(A),2):
  q=c.sum([[c.AND(u,v)for u,v in zip(H[x,z],H[y,z])]for z in range(M)],R+1)
  c.add(-c.u(q,R+1));c.add(c.u(q,R-budget))
  costs.extend([[-c.u(q,k)]for k in range(R-budget+1,R+1)])
 c.exactly(costs,budget)
 return c

def main():
 p=argparse.ArgumentParser();p.add_argument('out');p.add_argument('supports',nargs=8,type=int);p.add_argument('--edge-mode',choices=['full','loops'],default='full');args=p.parse_args();c=encode(args.supports,edge_mode=args.edge_mode);c.write(args.out);print(c.n,len(c.clauses),hashlib.sha256(open(args.out,'rb').read()).hexdigest())
if __name__=='__main__':main()
