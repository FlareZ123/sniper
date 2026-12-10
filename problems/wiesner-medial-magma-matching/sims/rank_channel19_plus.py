#!/usr/bin/env python3
"""Physical low-rank edge/diagonal channel for the (19,8) rank CNF."""
import argparse,itertools as it,math,hashlib,json
from rank_sat19 import CNF,caps_for,A,M,N,R

def atone(c,L):
 for a,b in it.combinations(L,2):c.add(-a,-b)

def encode(s,cutoff=5,rankmethod='compare',redundant=False,deletion=0,usedeficits=True,completion='none',topk=(),topdeficits=False,defaultcap=False):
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
 # Four unchanged mixed rows are impossible (DefaultRows19 theorem).
 if defaultcap:
  defaults=[c.AND(c.T,-c.any([-cell(x,b,b)for b in range(M)]))for x in range(A)]
  c.bounded([[u]for u in defaults],3)
  for z in range(M):
   c.bounded([[c.AND(defaults[x],c.u(H[x,z],2))]for x in range(A)],2)
   c.bounded([[c.AND(defaults[x],c.u(H[x,z],3))]for x in range(A)],1)
 deficits=[];pairs={}
 for x,y in it.combinations(range(A),2):
  Q=c.sum([[c.AND(u,v)for u,v in zip(H[x,z],H[y,z])]for z in range(M)],R+1)
  c.add(c.u(Q,1));c.add(-c.u(Q,R+1));pairs[x,y]=[-c.u(Q,k)for k in range(R,0,-1)];deficits.append(pairs[x,y])
 c.bounded(deficits,S0)
 # All t-row deletions: use rank lower bound for the remaining rows,
 # exact remaining heavy counts, and optionally their actual pair deficits.
 h=[g[b][b]for b in range(M)]
 for t in range(1,deletion+1):
  k=A-t
  if min(h)<t or k<2:raise ValueError('unsupported deletion size')
  F=sum(sorted([r for r in range(k)]*M)[:k])+sum(sorted([r+u for r in range(k)for u in range(r+1,k)]*M)[:math.comb(k,2)])+sum(sorted([r for r in range(k)]*M*t)[:k*t])
  rhs=R*math.comb(k,2)-F-sum(math.comb(v-t,2)for v in h)
  for rem in it.combinations(range(A),t):
   L=[]
   for b in range(M):
    q=c.sum([[-cell(x,b,b)]for x in rem],t)
    for r in range(1,t+1):L.extend([[c.u(q,r)]]*(h[b]-t+r-1))
   if usedeficits:L.extend(v for (x,y),v in pairs.items()if x not in rem and y not in rem)
   c.bounded(L,rhs)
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
 costs=[];diags=[];off=[];E={};Y={};V={};HQ={}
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
   Q=c.sum(L,caps[z][r]+1);HQ[z,r]=Q;c.add(-c.u(Q,caps[z][r]+1))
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
 AA=V
 if completion!='none':
  # Degree-completion channel. Physical low/diagonal cells have already been
  # transported. Fill the unoccupied cells with a new color assignment, matching
  # the actual H counts (not the independent high-rank graph edge identities).
  if cutoff<1 or cutoff>=2*A-3:raise ValueError('completion needs 1<=cutoff<19')
  W={};AA={}
  for x in range(A):
   for z in range(M):AA[x,x,z]=V[x,x,z]
  for x,y in it.combinations(range(A),2):
   for z in range(M):
    a=c.new();b=a if completion=='exact' else c.new();W[x,y,z]=a;W[y,x,z]=b
    # A high completion edge can only use a color with high rank weight.
    for r in range(A):
     for t in range(min(A,cutoff-r+1)):
      c.add(-a,-P[x,z,r],-P[y,z,t])
      if b!=a:c.add(-b,-P[x,z,r],-P[y,z,t])
    AA[x,y,z]=c.OR(V[x,y,z],a);AA[y,x,z]=c.OR(V[x,y,z],b)
   for u,v in ((x,y),(y,x)) if completion!='exact' else ((x,y),):
    c.one([V[x,y,z]for z in range(M)]+[W[u,v,z]for z in range(M)])
  for x in range(A):
   for z in range(M):
    L=[[AA[x,y,z]]for y in range(A)]+[[cell(x,b,z)]for b in range(M)]
    cap=len(H[x,z]);Q=c.sum(L,cap+1);c.add(-c.u(Q,cap+1))
    for k in range(1,cap+1):c.iff(c.u(Q,k),c.u(H[x,z],k))
 # Conditional top-k overlap budget: actual counts in the chosen ranks.
 for k in topk:
  assert 2<=k<=A
  d=sorted([r for r in range(k)]*(M-1));f=sorted([r+u for r in range(k)for u in range(r+1,k)]*(M-1));t=sorted([r for r in range(k)for _ in range(A-k)]*(M-1))
  d=[0]+list(it.accumulate(d));f=[0]+list(it.accumulate(f));t=[0]+list(it.accumulate(t));lb=[10**9]*(A*k+1)
  for i in range(k+1):
   for j in range(math.comb(k,2)+1):
    for l in range(k*(A-k)+1):lb[i+2*j+l]=min(lb[i+2*j+l],d[i]+f[j]+t[l])
  for i in range(A*k-1,-1,-1):lb[i]=min(lb[i],lb[i+1])
  for z in range(M):
   U=[c.any([P[x,z,r]for r in range(k)])for x in range(A)]
   # I_z(X) in sorted full-histogram coordinates.
   L=[HQ[z,r]for r in range(1,k)for _ in range(r)]
   # Each other heavy mixed column has actual heavy occupancy in X.
   for b in range(M):
    if b==z:continue
    Q=c.sum([[c.AND(U[x],cell(x,b,b))]for x in range(A)],k)
    for r in range(2,k+1):L.extend([[c.u(Q,r)]]*(r-1))
   # Exact color-z AA incidences in these k ranks (inner edges count twice).
   QA=c.sum([[E[z,r,t]]for r in range(k)for t in range(A)],A*k)
   # All other colors must occupy the remaining incidences.
   for i in range(1,A*k+1):L.extend([[-c.u(QA,A*k-i+1)]]*(lb[i]-lb[i-1]))
   if topdeficits:
    for (x,y),vv in pairs.items():
     ux=c.AND(U[x],U[y]);L.append([c.AND(ux,v)for v in vv])
   c.bounded(L,R*math.comb(k,2))
 c.exactly(diags,A);c.exactly(off,math.comb(A,2));c.exactly(costs+deficits,S0)
 return c,X,AA
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('out');p.add_argument('supports',nargs=8,type=int);p.add_argument('--cutoff',type=int,default=5);p.add_argument('--rank',choices=['compare','perm'],default='compare');p.add_argument('--redundant',action='store_true');p.add_argument('--deletion',type=int,default=0);p.add_argument('--deletion-no-deficits',action='store_true');p.add_argument('--completion',choices=['none','local','exact'],default='none');p.add_argument('--topk',default='');p.add_argument('--top-deficits',action='store_true');p.add_argument('--default-cap',action='store_true');args=p.parse_args();c,X,V=encode(args.supports,args.cutoff,args.rank,args.redundant,args.deletion,not args.deletion_no_deficits,args.completion,tuple(map(int,args.topk.split(','))) if args.topk else (),args.top_deficits,args.default_cap);c.write(args.out);print(c.n,len(c.clauses),hashlib.sha256(open(args.out,'rb').read()).hexdigest(),flush=True)
 if args.cutoff>=19 or args.completion=='exact':
  with open(args.out+'.map','w')as f:json.dump({'masks':args.supports,'mixed':[[*k,v]for k,v in X.items()],'aa':[[*k,v]for k,v in V.items()if k[0]<=k[1]]},f)
