"""Canonical component-switch search and reflection-block lift."""
from itertools import combinations,product
from collections import deque
from pentagon_kempe_agent102 import Exterior
from pentagon_phase_reflection_mix_agent102 import path,prime

def canonical(g,c):
 # Fix colors, sort indistinguishable parallel and dangling copies.
 c=list(c)
 for L in g.layers:
  for u,v in L:
   if c[u]>c[v]:c[u],c[v]=c[v],c[u]
 return tuple(c)

def components(g,c,a,b,include_closed):
 seen=set()
 roots=range(len(g.edges)) if include_closed else [g.incid[v][0]for v in range(g.internal,len(g.incid))]
 for e in roots:
  if e in seen or c[e] not in(a,b):continue
  q=[e];seen.add(e);S=[]
  while q:
   f=q.pop();S.append(f)
   for v in g.edges[f]:
    for h in g.incid[v]:
     if h not in seen and c[h] in(a,b):q.append(h);seen.add(h)
  yield S

def moves(g,c,closed):
 for a,b in combinations(range(5),2):
  for Q in components(g,c,a,b,closed):
   if len(Q)==2 and g.edges[Q[0]]==g.edges[Q[1]]:continue
   yield canonical(g,g.switch(c,a,b,Q))

def bfs(g,D,closed=False):
 Q={canonical(g,g.initial(s))for s in range(3)};seen=set(Q);counts=[]
 for d in range(D+1):
  counts.append(len(Q))
  for c in Q:
   a=g.classes(c)
   if a is not None:g.check_classes(a);return d,counts,c
  if d==D:break
  N=set()
  for c in Q:N.update(moves(g,c,closed))
  Q=N-seen;seen|=Q
 return None,counts,None

def expand(base,P):
 assert prime(P) and P>5;R,B=path(P,0,1),path(P,4,5);m=base.m;M=m*P
 ren={v:i for i,v in enumerate(R)}
 out=[]
 for x in base.p:
  if x==m:out.append(M)
  else:out.extend(x*P+ren[v]for v in B)
 return Exterior(M,out)

def lift(g,h,c,P):
 # Unique pair masks on each expanded path: original incoming pair and
 # constant spoke color through each odd block force original outgoing pair.
 d=[-1]*len(h.edges);sp=[c[e]for e in g.spokes]
 S=[x for x in range(g.m)for _ in range(P)]+[g.m]
 for e,x in zip(h.spokes,S):d[e]=sp[x]
 for l,L in enumerate(h.layers):
  words=list(range(h.m)) if l==0 else h.p
  A=sum(1<<c[e]for e in g.layers[l][0])
  for i,q in enumerate(L):
   col=[k for k in range(5)if A>>k&1];assert len(col)==2
   for e,k in zip(q,col):d[e]=k
   if i<len(words):
    x=d[h.spokes[words[i]]];assert not A>>x&1;A=31^A^(1<<x)
 assert h.valid(d)
 return tuple(d)

def check_lift(g,h,P,depth,closed):
 Q={canonical(g,g.initial(s))for s in range(3)};seen=set(Q)
 for s in range(3):assert canonical(h,h.initial(s))==lift(g,h,canonical(g,g.initial(s)),P)
 tested=0
 for d in range(depth+1):
  N=set()
  for c in Q:
   C=lift(g,h,c,P);assert (g.classes(c)is None)==(h.classes(C)is None)
   expected={lift(g,h,z,P)for z in moves(g,c,closed)}
   actual=set(moves(h,C,closed));actual.discard(C);expected.discard(C)
   assert actual==expected,(P,d,len(actual),len(expected))
   tested+=1;N.update(moves(g,c,closed))
  Q=N-seen;seen|=Q
 return tested

if __name__=='__main__':
 g=Exterior(8,[2,0,3,6,8,1,4,7,5])
 for closed in(False,True):
  d,counts,c=bfs(g,4,closed);print('closed',closed,'depth',d,'frontiers',counts,flush=True)
  for p in (17,37,59):
   h=expand(g,p);print('p',p,'n',h.m+3,'states',check_lift(g,h,p,1,closed),'PASS',flush=True)
