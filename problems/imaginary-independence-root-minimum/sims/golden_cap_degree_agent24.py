#!/usr/bin/env python3
"""Exact bounded-defect clique polynomial types and certificate checker."""
from itertools import combinations, permutations, product, chain
from collections import defaultdict, Counter
from fractions import Fraction as Q
from functools import lru_cache
import json, sys, base64, gzip, math
from pathlib import Path

def mul(a,b):
 c=[0]*7
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 for j in range(6,3,-1):c[j-4]-=c[j];c[j-2]-=3*c[j]
 return tuple(c[:4])
P=(1,1,0,0);Pinv=tuple(Q(x,5) for x in (4,-4,1,-1));X=(0,1,0,0);ONE=(1,0,0,0);H=(0,3,0,1)
@lru_cache(None)
def power(x,j):
 if j==0:return ONE
 return mul(x,power(x,j-1))
def canon(n,edges):
 adj=[0]*n
 for i,j in edges:adj[i]|=1<<j;adj[j]|=1<<i
 g=defaultdict(list)
 for i in range(n):g[adj[i].bit_count()].append(i)
 groups=[list(permutations(g[d])) for d in sorted(g)]
 return min(sum(1<<k for k,(i,j) in enumerate(combinations(p,2)) if adj[i]>>j&1) for pp in product(*groups) for p in [sum(pp,())])
def connected(n,es):
 v={0}
 for i in range(n):
  v0=len(v)
  for a,b in es:
   if a in v or b in v:v.update((a,b))
  if len(v)==n:return True
  if len(v)==v0:return False
 return False
@lru_cache(None)
def connected_shapes(k):
 out=[]
 for n in range(2,k+2):
  seen=set()
  for es in combinations(combinations(range(n),2),k):
   if len(set(chain.from_iterable(es)))<n or not connected(n,es):continue
   key=canon(n,es)
   if key not in seen:seen.add(key);out.append((n,es))
 return out
@lru_cache(None)
def graphs(m):
 components=[(k,n,es) for k in range(1,m+1) for n,es in connected_shapes(k)]
 out=[]
 def rec(start,left,n,es):
  out.append((n,es))
  for i in range(start,len(components)):
   k,v,e=components[i]
   if k>left:break
   rec(i,left-k,n+v,es+tuple((a+n,b+n) for a,b in e))
 rec(0,m,0,())
 return out
@lru_cache(None)
def shape_info(m):
 out=[]
 for n,es in graphs(m):
  inds=[s for s in range(1<<n) if all(not(s>>i&1 and s>>j&1) for i,j in es)]
  al=max(s.bit_count() for s in inds);ta=n-al;c=[0]*(n+1)
  for s in inds:c[s.bit_count()]+=1
  w=tuple(sum(c[j]*power(X,j)[i] for j in range(al+1)) for i in range(4))
  closed=[(1<<v)|sum(1<<u for u in range(n) if (min(u,v),max(u,v)) in es) for v in range(n)]
  lm=max((al-max(s.bit_count() for s in inds if not s&M) for M in closed),default=0)
  out.append((al,ta,w,lm,n,es))
 return out
@lru_cache(None)
def columns(r,m):
 return [(a,si,al+a,ta,lm,mul(power(P,a),w),a+n,len(es)) for si,(al,ta,w,lm,n,es) in enumerate(shape_info(m)) for a in range(r-al)]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def constraints(r,m,N):
 cs=columns(r,m);t=N-r;n=len(cs)
 A=[tuple(c[5][i] for c in cs) for i in range(4)]+[(1,)*n];b=[*mul(power(P,r),H),t]
 U=[tuple(-int(c[3]<k) for c in cs) for k in range(1,min(m,t)+1)];v=list(range(-1,-min(m,t)-1,-1));rows=[];groups=[];imp=[]
 for k in range(1,r):
  for j in range(1,min(m,t)+1):
   hi=tuple(int(c[2]>=k) for c in cs);safe=tuple(int(c[2]>=k and min(c[3],max(0,c[2]-c[4]-k+1))<j) for c in cs);unsafe=tuple(a-b for a,b in zip(hi,safe))
   if not any(unsafe):continue
   rows.append(tuple(j*a-(t-j)*b for a,b in zip(unsafe,safe)));groups.extend((safe,unsafe,hi));imp.append((unsafe,safe,j))
 # Degree-threshold dependencies, independent of the clique-size thresholds.
 for k in range(1,r+m):
  for j in range(1,min(m,t)+1):
   def q(c):
    n,es=shape_info(m)[c[1]][4:]
    mx=max([sum(v in e for e in es)+1 for v in range(n)],default=1)
    return min(c[3],max(0,c[6]-mx-k+1))
   hi=tuple(int(c[6]>=k) for c in cs);safe=tuple(int(c[6]>=k and q(c)<j) for c in cs);unsafe=tuple(a-b for a,b in zip(hi,safe))
   if not any(unsafe):continue
   rows.append(tuple(j*a-(t-j)*b for a,b in zip(unsafe,safe)));groups.extend((safe,unsafe,hi));imp.append((unsafe,safe,j))
 C=A+[neg(a) for a in A]+U+rows;d=b+[-x for x in b]+v+[0]*len(rows)
 for k in range(1,r):
  groups.append(tuple(int(c[2]>=k) for c in cs));groups.append(tuple(int(c[2]==k) for c in cs))
 for k in range(1,r+m):
  groups.append(tuple(int(c[6]>=k) for c in cs));groups.append(tuple(int(c[6]==k) for c in cs))
 for i in range(len(shape_info(m))):groups.append(tuple(int(c[1]==i) for c in cs))
 for k in range(1,m+1):
  groups.append(tuple(int(c[3]>=k) for c in cs));groups.append(tuple(int(c[7]>=k) for c in cs))
 for i in range(n):groups.append(tuple(int(i==j) for j in range(n)))
 G=sorted(set(g for g in groups if any(g)));indices={g:i for i,g in enumerate(G)}
 return C,d,G,{(indices[u],indices[s],j) for u,s,j in imp if any(s)}

def replay_tree(r,m,N,journal):
 C,d,G,imp=constraints(r,m,N);stack=[[]];nodes=leaves=0
 for entry in journal:
  assert stack;path=stack.pop();nodes+=1
  if entry[0]=='branch':
   g,k=entry[1:];assert 0<=g<len(G) and isinstance(k,int)
   stack.append(path+[(g,-1,k+1)]);stack.append(path+[(g,1,k)])
  elif entry[0]=='imp':
   u,s,j=entry[1:];assert (u,s,j) in imp
   stack.append(path+[(u,-1,1),(s,-1,j)]);stack.append(path+[(u,1,0)])
  else:
   assert entry[0]=='leaf';cb=C+[G[g] if sign==1 else neg(G[g]) for g,sign,k in path];db=d+[sign*k for g,sign,k in path];w=entry[1]
   assert all(isinstance(i,int) and 0<=i<len(db) and isinstance(x,int) and x>=0 for i,x in w)
   assert sum(db[i]*x for i,x in w)<0
   assert all(sum(cb[i][j]*x for i,x in w)>=0 for j in range(len(cb[0])));leaves+=1
 assert not stack and nodes==2*leaves-1
 return nodes,leaves

def replay_support(r,m,N,D):
 cs=columns(r,m);vs=[(c[3],mul(c[5],power(Pinv,r))) for c in cs]
 assert dot(D,H)>sum(max(dot(D,v) for ta,v in vs if ta<=j) for j in range(N-r))

def main():
 assert mul(P,Pinv)==ONE and mul(X,H)==(-1,0,0,0)
 path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('golden_cap_degree_agent24.b64')
 data=json.loads(gzip.decompress(base64.b64decode(path.read_bytes())))
 for entry in data:
  m,N=entry['m'],entry['N'];directions=entry['support'];trees=entry['trees'];assert sorted(map(int,[*directions,*trees]))==list(range(1,N+1))
  nodes=leaves=0
  for r,D in directions.items():replay_support(int(r),m,N,D)
  for r,J in trees.items():
   n,l=replay_tree(int(r),m,N,J);nodes+=n;leaves+=l;print('TREE PASS',m,N,r,n,l)
  print('ALL PASS',m,N,'support',len(directions),'trees',len(trees),'nodes',nodes,'leaves',leaves)
if __name__=='__main__':main()
