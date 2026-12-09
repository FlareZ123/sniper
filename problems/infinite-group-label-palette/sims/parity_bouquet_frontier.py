#!/usr/bin/env python3
"""Exact parity-three feasibility over all small cores/multiplicities 1, even, odd>=3."""
from itertools import product
import networkx as nx
import sys

def reachable(n,E):
 R={0}
 for u,v in E:
  a=(1<<(2*u))^(1<<(2*v));b=2*a
  R=R|{s^a for s in R}|{s^b for s in R}
 return sorted(R,key=lambda s:(s.bit_count(),s))

def check(H):
 n=len(H);E=list(H.edges());d=[H.degree(i)%2 for i in range(n)]
 adj=[{v for v in H[i] if d[v]==d[i]} for i in range(n)]
 # Local types: 0=one,1=even positive,2=odd >=3; local allowed type masks.
 def allowed(v,s,p):
  if d[v]:return 7 if s!=p else 6
  if p==0:return 7 if s else 6
  if s==0:return 5
  if s==p:return 2
  return 0
 patterns=list(product(range(3),repeat=n));allmask=(1<<len(patterns))-1
 M=[{m:sum(1<<j for j,P in enumerate(patterns) if m>>P[v]&1) for m in range(8)} for v in range(n)]
 order=sorted(range(n),key=lambda v:-len(adj[v]));p=[-1]*n
 seen=0
 # Check ordinary colorability once.
 def colorable(j):
  if j==n:return True
  v=order[j]
  for c in set(range(4))-{p[w] for w in adj[v]}:
   p[v]=c
   if colorable(j+1):p[v]=-1;return True
   p[v]=-1
  return False
 if not colorable(0):return 'outside',0,None
 for S in reachable(n,E):
  s=[S>>(2*v)&3 for v in range(n)]
  L=[[(c,M[v][allowed(v,s[v],c)]) for c in range(4) if allowed(v,s[v],c)] for v in range(n)]
  def go(j,mask):
   nonlocal seen
   if not mask or not (mask&~seen):return
   if j==n:seen|=mask;return
   v=order[j];block={p[w] for w in adj[v]}
   for c,m in L[v]:
    if c not in block:
     p[v]=c;go(j+1,mask&m);p[v]=-1
  go(0,allmask&~seen)
  if seen==allmask:return 'yes',len(patterns),None
 missing=[P for j,P in enumerate(patterns) if not (seen>>j&1)]
 return 'no',len(patterns),missing

def main():
 totals={};counter=[];lo,hi=map(int,sys.argv[1:3]) if len(sys.argv)>2 else (1,7)
 for G in nx.graph_atlas_g():
  n=len(G)
  if not lo<=n<=hi or not nx.is_connected(G):continue
  H=nx.convert_node_labels_to_integers(G)
  result,m,missing=check(H)
  totals.setdefault(n,[0,0,0]);totals[n][0]+=result=='yes';totals[n][1]+=m;totals[n][2]+=result=='outside'
  if result=='no':
   print('COUNTER',n,list(H.edges()),'missing',missing[:10],len(missing),flush=True);counter.append((H,missing))
  if len(counter)>=5:break
 print(totals,'counterexamples',len(counter),flush=True)
if __name__=='__main__':main()
