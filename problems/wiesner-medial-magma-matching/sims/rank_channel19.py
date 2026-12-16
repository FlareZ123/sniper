#!/usr/bin/env python3
"""Physical low-rank edge/diagonal channel for the (19,8) rank CNF."""
import argparse,itertools as it,math,hashlib,json
from rank_sat19 import CNF,caps_for,A,M,N,R

def atone(c,L):
 for a,b in it.combinations(L,2):c.add(-a,-b)

def encode(s,cutoff=5,rankmethod='compare',redundant=False):
 c=CNF();s=tuple(s);assert len(s)==M and all(s[b]>>b&1 for b in range(M)) and all((a&b).bit_count()<=1 for a,b in it.combinations(s,2));g=[[A+1-s[b].bit_count()if z==b else s[b]>>z&1 for z in range(M)]for b in range(M)]
 S0=R*math.comb(A,2)-174-sum(math.comb(k,2)for row in g for k in row);caps=caps_for(s)
 if S0<0 or caps is None:c.add();return c,{},{}
 X={}
 for x in range(A):
  for b in range(M):
   L=[]
   for z in range(M):
    if g[b][z]:X[x,b,z]=c.new();L.append(X[x,b,z])
   c.one(L)
 def cell(x,b,z):return X.get((x,b,z),c.F)
 for b in range(M):
  for z in range(M):
   if g[b][z]:c.exactly([[cell(x,b,z)]for x in range(A)],g[b][z])
 H={}
 for x in range(A):
  for z in range(M):
   cap=caps[z][x]if z==0 else caps[z][0];L=[c.new()for _ in range(cap)];c.mono(L)
   Q=c.sum([[cell(x,b,z)]for b in range(M)],M)
   for k in range(1,len(Q)+1):c.add(-c.u(Q,k),c.u(L,k))
   H[x,z]=L
  c.exactly([H[x,z]for z in range(M)],N)
  for b in range(M):
   Q=c.sum([H[x,z][:g[b][z]+(M if z==0 else 0)]for z in range(M)],R+1);c.add(c.u(Q,1));c.add(-c.u(Q,R+1))
 deficits=[];pairs={}
 for x,y in it.combinations(range(A),2):
  Q=c.sum([[c.AND(u,v)for u,v in zip(H[x,z],H[y,z])]for z in range(M)],R+1)
  c.add(c.u(Q,1));c.add(-c.u(Q,R+1));pairs[x,y]=[-c.u(Q,k)for k in range(R,0,-1)];deficits.append(pairs[x,y])
 c.bounded(deficits,S0)
 GT={}
 def gt(x,y,z):
  key=(x,y,z)
  if key not in GT:GT[key]=c.any([c.AND(u,-c.u(H[y,z],k))for k,u in enumerate(H[x,z],1)])
  return GT[key]
 for x in range(A-1):
  y=x+1;pre=c.T
  for z in range(M):c.add(-pre,-gt(y,x,z));pre=c.AND(pre,-gt(x,y,z))
 P={}
 for z in range(M):
  for x in range(A):
   if z==0:
    for r in range(A):P[x,z,r]=c.T if x==r else c.F
   elif rankmethod=='compare':
    rank=c.sum([[gt(y,x,z)if y>x else -gt(x,y,z)]for y in range(A)if y!=x],A-1)
    for r in range(A):P[x,z,r]=c.AND(c.u(rank,r),-c.u(rank,r+1))
   else:
    L=[c.new()for _ in range(A)];c.one(L)
    for r,v in enumerate(L):P[x,z,r]=v
  if rankmethod!='compare' and z:
   for r in range(A):c.one([P[x,z,r]for x in range(A)])
 costs=[];diags=[];off=[];E={};Y={};V={}
 def conditional(p,u,v):c.add(-p,-u,v);c.add(-p,u,-v)
 for z in range(M):
  for r in range(A):
   for t in range(r,A):
    l=c.new();E[z,r,t]=E[z,t,r]=l;(diags if r==t else off).append([l]);w=r if r==t else r+t;q=1 if r==t else 5
    if w!=q:costs.append([l if w>q else -l]*abs(w-q))
  for b in range(M):
   if not g[b][z]:continue
   for r in range(A):
    l=c.new();Y[z,b,r]=l;q=g[b][z]
    if r!=q:costs.append([l if r>q else -l]*abs(r-q))
   c.exactly([[Y[z,b,r]]for r in range(A)],q)
  D={k:c.sum([[c.u(H[x,z],k)]for x in range(A)],A)for k in range(1,caps[z][0]+1)}
  for r in range(A):
   L=[[E[z,r,t]]for t in range(A)]+[[Y[z,b,r]]for b in range(M)if g[b][z]]
   Q=c.sum(L,caps[z][r]+1);c.add(-c.u(Q,caps[z][r]+1))
   for k in range(1,caps[z][0]+1):c.iff(c.u(Q,k),c.u(D[k],r+1))
   for x in range(A):
    p=P[x,z,r]
    for b in range(M):
     if g[b][z]:conditional(p,Y[z,b,r],cell(x,b,z))
    if rankmethod!='compare':
     for k in range(1,caps[z][0]+1):conditional(p,c.u(Q,k),c.u(H[x,z],k))
  # Physical diagonal channel. One-hot across colors is imposed below.
  for x in range(A):
   V[x,x,z]=c.new()
   for r in range(A):conditional(P[x,z,r],E[z,r,r],V[x,x,z])
  # Factored transport: physical x -> rank r, then physical y -> rank t.
  if cutoff>=1:
   T={}
   for x in range(A):
    for t in range(A):
     if t>cutoff:T[x,t]=c.F;continue
     T[x,t]=c.new()
     for r in range(A):conditional(P[x,z,r],E[z,r,t]if r!=t and r+t<=cutoff else c.F,T[x,t])
   for x,y in it.combinations(range(A),2):
    v=c.new();V[x,y,z]=v
    for t in range(A):conditional(P[y,z,t],T[x,t],v)
  # Optional redundant physical degree cut for selected low-rank edges.
  if redundant:
   for x in range(A):
    L=[[V[min(x,y),max(x,y),z]]for y in range(A)if (min(x,y),max(x,y),z)in V]+[[cell(x,b,z)]for b in range(M)]
    Q=c.sum(L,caps[z][0]+1)
    for k in range(1,len(Q)+1):c.add(-c.u(Q,k),c.u(H[x,z],k))
 for x in range(A):c.one([V[x,x,z]for z in range(M)])
 if cutoff>=1:
  for x,y in it.combinations(range(A),2):
   L=[V[x,y,z]for z in range(M)]
   if cutoff>=2*A-3:c.one(L)
   else:atone(c,L)
 c.exactly(diags,A);c.exactly(off,math.comb(A,2));c.exactly(costs+deficits,S0)
 return c,X,V
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('out');p.add_argument('supports',nargs=8,type=int);p.add_argument('--cutoff',type=int,default=5);p.add_argument('--rank',choices=['compare','perm'],default='compare');p.add_argument('--redundant',action='store_true');args=p.parse_args();c,X,V=encode(args.supports,args.cutoff,args.rank,args.redundant);c.write(args.out);print(c.n,len(c.clauses),hashlib.sha256(open(args.out,'rb').read()).hexdigest(),flush=True)
 if args.cutoff>=19:
  with open(args.out+'.map','w')as f:json.dump({'masks':args.supports,'mixed':[[*k,v]for k,v in X.items()],'aa':[[*k,v]for k,v in V.items()]},f)
