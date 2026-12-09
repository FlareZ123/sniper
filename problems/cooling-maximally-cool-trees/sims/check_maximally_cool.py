"""Exact local profile characterization of maximally cool trees."""
from collections import deque
from functools import lru_cache

def bfs(A,s):
 n=len(A);D=[-1]*n;P=[-1]*n;D[s]=0;Q=deque([s])
 while Q:
  u=Q.popleft()
  for v in A[u]:
   if D[v]<0:D[v]=D[u]+1;P[v]=u;Q.append(v)
 return D,P

def profile(A,u,par,H,j,d):
 @lru_cache(None)
 def dp(v,parent,dep,a,b):
  if abs(a)>dep or abs(a-b)>1:return frozenset()
  states={(0,b<a)}
  for w in A[v]:
   if w==parent:continue
   options=[(m,c<a) for c in (a-1,a,a+1) for m in dp(w,v,dep+1,c,a)]
   states={(s|m,lo or lc) for s,lo in states for m,lc in options if not(s&m)}
   if not states:return frozenset()
  out=set()
  for mask,lower in states:
   if lower:out.add(mask)
   elif 1<=j+a<=d-1 and -H<=a<H:
    bit=1<<(a+H)
    if not mask&bit:out.add(mask|bit)
  return frozenset(out)
 return set().union(*(dp(u,par,1,a,0) for a in (-1,0,1)))

def path_test(A,P):
 d=len(P)-1;on=set(P);H=0
 for j,v in enumerate(P):
  Q=[(u,v,1) for u in A[v] if u not in on]
  while Q:
   u,p,h=Q.pop();H=max(H,h)
   Q.extend((w,u,h+1) for w in A[u] if w!=p)
 states={0};expired=0
 for j,v in enumerate(P):
  shift=j-H-1
  for u in A[v]:
   if u in on:continue
   opts=profile(A,u,v,H,j,d)
   opts=[m<<shift if shift>=0 else m>>(-shift) for m in opts]
   states={s|m for s in states for m in opts if not(s&m)}
   if not states:return False,H
  t=j-H
  if 1<=t<=d-1:
   bit=1<<(t-1);expired|=bit
   states={s^bit for s in states if s&bit}
   if not states:return False,H
 remaining=((1<<(d-1))-1)^expired
 return remaining in states,H

def maximal_cool(n,E):
 if n==1:return True
 A=[[] for _ in range(n)]
 for u,v in E:A[u].append(v);A[v].append(u)
 D=[];Parents=[]
 for u in range(n):d,p=bfs(A,u);D.append(d);Parents.append(p)
 diam=max(map(max,D))
 for s in range(n):
  for w in range(n):
   if D[s][w]!=diam:continue
   P=[w]
   while P[-1]!=s:P.append(Parents[s][P[-1]])
   P.reverse()
   yes,h=path_test(A,P)
   if yes:return True
 return False

def height1_hall(A,P):
 d=len(P)-1;on=set(P);a=[sum(v not in on for v in A[u]) for u in P]
 if any(len(A[v])>1 for u in P for v in A[u] if v not in on):return None
 return all(sum(a[l:min(r+1,d-1)+1])>=r-l+1 for l in range(1,d) for r in range(l,d))

if __name__=='__main__':
 import networkx as nx
 import sys
 from pathlib import Path
 sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'cooling-lexicographic-spectrum'/'sims'))
 from check_spectrum import cooling
 cnt=good=hallchecks=states=0
 for n in range(2,15):
  for T in nx.nonisomorphic_trees(n):
   E=list(T.edges());C,_,s=cooling(n,E);states+=s;d=nx.diameter(T)
   res=maximal_cool(n,E);assert res==(C==d+1),(n,E,C,d,res)
   cnt+=1;good+=res
   A=[list(T[u]) for u in range(n)]
   for s in range(n):
    ds,pa=bfs(A,s)
    for w in range(n):
     if ds[w]!=d:continue
     P=[w]
     while P[-1]!=s:P.append(pa[P[-1]])
     P.reverse();hall=height1_hall(A,P)
     if hall is not None:
      assert hall==path_test(A,P)[0],(n,E,P,hall);hallchecks+=1
  print(n,cnt,good,hallchecks,states,flush=True)
 print('PASS',cnt,good,hallchecks,states)
