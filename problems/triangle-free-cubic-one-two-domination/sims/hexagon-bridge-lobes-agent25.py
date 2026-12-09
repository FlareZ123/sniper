#!/usr/bin/env python3
"""Exhaustive rooted split-lobe replay; requires networkx."""
import itertools as it,networkx as nx,collections,time,functools,hashlib,sys

def gen(n):
 A=[[0]*n for _ in range(n)];r=[0,2,2]+[3]*(n-3);A[0][1]=A[1][0]=A[0][2]=A[2][0]=1
 def row(i,k):
  if i==n:
   assert k==n and not any(r);yield tuple(tuple(x)for x in A);return
  if i>=k:return
  d=r[i]
  for e in it.combinations_with_replacement(range(i+1,min(n,k+d)),d):
   ct=collections.Counter(e)
   if any(ct[j]>r[j]for j in ct):continue
   new=[ct[j]for j in range(k,max(e,default=k-1)+1)]
   if any(x==0 for x in new) or any(x<y for x,y in zip(new,new[1:])):continue
   k2=k+len(new);r[i]=0
   for j,x in ct.items():r[j]-=x;A[i][j]=A[j][i]=x
   if sum(r)<=3*(n-i-1) and (k2>i+1 or k2==n) and (i+1==n or max(r)<=sum(r)-max(r)):
    yield from row(i+1,k2)
   for j,x in ct.items():r[j]+=x;A[i][j]=A[j][i]=0
   r[i]=d
 yield from row(1,3)

def tograph(A):
 G=nx.Graph();G.add_nodes_from(range(len(A)));G.nodes[0]['root']=1
 for i in range(1,len(A)):G.nodes[i]['root']=0
 G.add_edges_from((i,j,{'weight':x})for i,row in enumerate(A)for j,x in enumerate(row)if j>i and x)
 return G

def canon(A):
 n=len(A);adj=[[(j,x)for j,x in enumerate(row)if x]for row in A]
 def refine(c):
  while True:
   s=[(c[i],tuple(sorted((c[j],x)for j,x in adj[i])))for i in range(n)]
   d={x:i for i,x in enumerate(sorted(set(s)))};cc=tuple(d[x]for x in s)
   if len(d)==len(set(c)):return cc
   c=cc
 def rec(c):
  c=refine(c);cells=collections.defaultdict(list)
  for i,x in enumerate(c):cells[x].append(i)
  if len(cells)==n:
   V=sorted(range(n),key=lambda i:c[i]);return bytes(A[V[i]][V[j]]for i in range(n)for j in range(i+1,n))
  cell=min((v for v in cells.values()if len(v)>1),key=lambda v:(len(v),c[v[0]]));z=max(c)+1
  vals=[]
  for v in cell:
   cc=list(c);cc[v]=z;vals.append(rec(tuple(cc)))
  return min(vals)
 return rec((0,)+(1,)*(n-1))
def fc(A):
 n=len(A);masks=[sum(1<<j for j,x in enumerate(row)if x)for row in A]
 @functools.lru_cache(None)
 def f(m):
  if not m:return True
  u=min((v for v in range(n)if m>>v&1),key=lambda v:(masks[v]&m).bit_count());rest=m^(1<<u);x=masks[u]&rest
  while x:
   b=x&-x;x-=b
   if f(rest^b):return True
  return False
 return all(f(((1<<n)-1)^(1<<u))for u in range(n))
def unique_fast(n,start=0,end=None):
 seen=set();count=0;ok=0
 for i,A in enumerate(gen(n)):
  if i<start:continue
  if end is not None and i>=end:break
  count+=1
  if min(sum(bool(x)for x in row)for row in A)<2:continue
  h=canon(A)
  if h in seen:continue
  seen.add(h)
  if fc(A):yield tograph(A);ok+=1
 print('generated',n,count,'unique candidates',len(seen),'FC',ok,flush=True)

def instances(G):
 n=len(G);N=[[]for _ in range(n)];J=[None]*(3*n)
 for v,w,d in G.edges(data=True):
  for _ in range(d['weight']):
   x=3*v+len(N[v]);y=3*w+len(N[w]);N[v].append(w);N[w].append(v);J[x]=y;J[y]=x
 N[0].append(None);assert all(len(a)==3 for a in N) and J[2] is None
 A=[sum(1<<w for w in G[v])for v in range(n)]
 @functools.lru_cache(None)
 def pm(m):
  if not m:return True
  u=min((v for v in range(n)if m>>v&1),key=lambda v:(A[v]&m).bit_count())
  rest=m^(1<<u);x=A[u]&rest
  while x:
   b=x&-x;x-=b
   if pm(rest^b):return True
  return False
 def f(S):return pm(((1<<n)-1)^sum(1<<v for v in S))
 bad={}
 for v,w in it.combinations(range(1,n),2):
  if G.has_edge(v,w):continue
  ok=[[a==b or (not f(tuple(sorted([a,w,b]))) and not f(tuple(sorted([b,v,a]))))for b in N[w]]for a in N[v]]
  perms=[pi for pi in it.permutations(range(3))if all(ok[i][pi[i]]for i in range(3))]
  if perms:bad[v,w]=perms
 O=[None]*(3*n)
 def rec(U):
  if not U:yield J,O.copy();return
  v=min(U)
  for w in sorted(U-{v}):
   for pi in bad.get((v,w),[]):
    for i,j in enumerate(pi):O[3*v+i]=3*w+j;O[3*w+j]=3*v+i
    yield from rec(U-{v,w})
    for i in range(3):O[3*v+i]=O[3*w+i]=None
 yield from rec(set(range(1,n)))

L=[x for x in range(16)if (x>>1).bit_count()<=1+(x&1)]
FULL=(1<<len(L))-1
M=[[sum(1<<j for j,x in enumerate(L)if x>>i&1==a)for a in range(2)]for i in range(4)]
D=[[0,M[i][0],M[i][1],FULL]for i in range(4)]

def solve(n,J,O):
 N=3*n;adj=[[]for _ in range(N)]
 for x,y in enumerate(J):
  if y is not None:adj[x].append(y)
 for x in range(3,N):
  y=O[x];assert y is not None
  adj[x].extend(3*(y//3)+j for j in range(3)if 3*(y//3)+j!=y)
  assert len(adj[x])==3 and len(set(adj[x]))==3
 C=[(v,*adj[v])for v in range(3,N)];NB=[[]for _ in range(N)]
 for k,cs in enumerate(C):
  for i,v in enumerate(cs):NB[v].append(k)
 nodes=0
 def dfs(dom,R,work):
  nonlocal nodes
  nodes+=1
  while work:
   k=work.pop();vs=C[k];r=R[k]
   for i,v in enumerate(vs):r &= D[i][dom[v]]
   if not r:return None
   R[k]=r
   for i,v in enumerate(vs):
    m=int(bool(r&M[i][0]))+2*int(bool(r&M[i][1]))
    if m!=dom[v]:dom[v]=m;work.update(j for j in NB[v]if j!=k)
  if sum(bool(d&2)for d in dom)<n:return None
  if all(d!=3 for d in dom):return tuple(i for i,d in enumerate(dom)if d==2)
  v=min((v for v in range(N)if dom[v]==3),key=lambda v:sum(R[k].bit_count()for k in NB[v]))
  for m in (2,1):
   ds=dom.copy();ds[v]=m;s=dfs(ds,R.copy(),set(NB[v]))
   if s is not None:return s
  return None
 for root in (0,1):
  dom=[3]*N;dom[0]=dom[1]=dom[2]=1;dom[root]=2;dom[J[1-root]]=1
  s=dfs(dom,[FULL]*len(C),set(range(len(C))))
  if s is not None:
   T=set(s);assert len(T)>=n and T&{0,1,2}=={root} and J[1-root] not in T
   assert all(sum(w in T for w in adj[v])<=1+int(v in T)for v in range(3,N))
   return s,nodes
 return None,nodes

if __name__=='__main__':
 H=hashlib.sha256();maxn=int(sys.argv[1])if len(sys.argv)>1 else 13
 for n in range(3,maxn+1,2):
  t=time.monotonic();ct=0;bad=0;mx=0;mn=3*n
  for G in unique_fast(n):
   ct+=1
   for J,O in instances(G):
    bad+=1;s,nd=solve(n,J,O);mx=max(mx,nd)
    if s is None:print('FAIL',n,list(G.edges(data=True)),J,O,nd,flush=True);raise SystemExit(1)
    mn=min(mn,len(s));H.update(repr((n,J,O,s)).encode())
  print('PASS',n,'graphs',ct,'bad pairings',bad,'min witness',mn if bad else None,'maxnodes',mx,'hash',H.hexdigest(),'secs',time.monotonic()-t,flush=True)
