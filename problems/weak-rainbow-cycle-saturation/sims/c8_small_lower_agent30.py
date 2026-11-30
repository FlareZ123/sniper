#!/usr/bin/env python3
from itertools import combinations, combinations_with_replacement, permutations

def fig(a,b):
 return [(0,)+tuple(range(1,a))+(0,), (0,)+tuple(range(a,a+b-1))+(0,)]
def theta(a,b,c):
 p=[];v=2
 for l in (a,b,c):
  p.append((0,)+tuple(range(v,v+l-1))+(1,));v+=l-1
 return p
def rank2(n):
 for a in range(3,(n+1)//2+1):
  yield fig(a,n+1-a)
 for a in range(1,(n+1)//3+1):
  for b in range(max(a,2),(n+1-a)//2+1):
   yield theta(a,b,n+1-a-b)
def kernels(rank):
 for v in range(1,2*rank-1):
  E=[(i,j) for i in range(v) for j in range(i,v)];m=v+rank-1
  for edge in combinations_with_replacement(E,m):
   deg=[0]*v
   for a,b in edge:deg[a]+=1;deg[b]+=1
   if min(deg)<3:continue
   ok=True
   for d in range(m):
    seen={0}
    while True:
     t=seen|{b for i,(a,b) in enumerate(edge) if i!=d and a in seen}|{a for i,(a,b) in enumerate(edge) if i!=d and b in seen}
     if t==seen:break
     seen=t
    if len(seen)!=v:ok=False;break
   if not ok:continue
   if any(tuple(sorted(tuple(sorted((P[a],P[b]))) for a,b in edge))<edge for P in permutations(range(v))):continue
   yield v,edge
def lengths(E,total):
 def rec(i,left,L):
  if i==len(E):
   if not left:yield tuple(L)
   return
  a,b=E[i];lo=3 if a==b else 1
  if i and E[i]==E[i-1]:lo=max(lo,L[-1],2)
  for l in range(lo,left-(len(E)-i-1)+1):yield from rec(i+1,left-l,L+[l])
 yield from rec(0,total,[])
def graph(v,E,L):
 p=[]
 for (a,b),l in zip(E,L):
  p.append((a,)+tuple(range(v,v+l-1))+(b,));v+=l-1
 return p
def closes(n,paths,rank):
 edges=list(combinations(range(n),2));eid={e:i for i,e in enumerate(edges)}
 I={eid[tuple(sorted((a,b)))] for P in paths for a,b in zip(P,P[1:])}; assert len(I)==n+rank-1
 M=set(range(len(edges)))-I;adj=[[] for _ in range(n)]
 for i in I:
  a,b=edges[i];adj[a].append((b,1<<i));adj[b].append((a,1<<i))
 def legal(e):
  x,y=edges[e];inter=(1<<len(edges))-1
  def dfs(v,d,seen,m):
   nonlocal inter
   if d==1:
    for w,o in adj[v]:
     if w==y:inter&=m|o;break
    return
   for w,o in adj[v]:
    if not seen>>w&1:
     dfs(w,d-1,seen|1<<w,m|o)
     if not inter:return
  dfs(x,7,1<<x|1<<y,0);return inter==0
 while M:
  E=[e for e in sorted(M) if legal(e)]
  if not E:return False
  for e in E:
   x,y=edges[e];adj[x].append((y,0));adj[y].append((x,0));M.remove(e)
 return True
if __name__=='__main__':
 ks=list(kernels(3));assert len(ks)==8
 for n,expected in zip(range(8,13),[(8,0,202,0),(10,0,406,0),(12,0,743,67),(15,0,1264,86),(17,0,2036,233)]):
  a=list(rank2(n));b=[graph(v,E,L) for v,E in ks for L in lengths(E,n+2)]
  result=(len(a),sum(closes(n,P,2) for P in a),len(b),sum(closes(n,P,3) for P in b))
  print(n,result,flush=True);assert result==expected
