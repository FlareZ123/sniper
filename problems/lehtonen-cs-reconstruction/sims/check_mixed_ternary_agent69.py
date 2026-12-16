from itertools import product
from collections import defaultdict,deque

def pairs(a,b,m):
 return [
 [(a,a),(b,b)]+[(1,1)]*m,
 [(a,b),(b,a)]+[(1,1)]*m,
 [(a,1),(1,a),(b,b)]+[(1,1)]*(m-1),
 [(b,1),(1,b),(a,a)]+[(1,1)]*(m-1),
 [(a,b),(b,1),(1,a)]+[(1,1)]*(m-1),
 [(a,1),(b,a),(1,b)]+[(1,1)]*(m-1),
 [(a,1),(b,1),(1,a),(1,b)]+[(1,1)]*(m-2),
 ]
def good(c): return min(c)>0 and c.count(1)<2

def profiles(n):
 return [(x,y,n-x-y) for x in range(n+1) for y in range(x,n+1) if y<=n-x-y and good((x,y,n-x-y))]

def graph(p):
 g=defaultdict(list)
 for word in range(3**len(p)):
  x=[0]*3;y=[0]*3
  for j,(u,v) in enumerate(p):
   i=word//3**j%3;x[i]+=u;y[i]+=v
  if good(x) and good(y):
   x=(False,tuple(x));y=(True,tuple(y));g[x].append((y,word));g[y].append((x,word))
 return g

def path(g,start,target):
 q=deque([start]);prev={start:None}
 while q:
  v=q.popleft()
  if v==target:break
  for w,e in g[v]:
   if w not in prev:prev[w]=(v,e);q.append(w)
 assert target in prev,(start,target)
 out=[];v=target
 while prev[v] is not None:v,e=prev[v];out.append(e)
 return out[::-1]

def lean(x):return '['+', '.join(map(lean,x))+']' if isinstance(x,list) else str(x)
for a,b,n in [(3,2,8),(5,3,13)]:
 m=n-a-b;cs=profiles(n);print('N',n,'profiles',cs)
 result=[]
 for p in pairs(a,b,m):
  g=graph(p);result.append([path(g,(False,c),(True,c)) for c in cs])
 print(lean(result));print('paths',sum(len(row) for row in result),'steps',sum(len(x) for row in result for x in row))
p=pairs(3,2,3)[6];g=graph(p);anchor=(False,(1,2,5));targets=[(s,(x,y,8-x-y)) for s in (False,True) for x in (1,2,3) for y in (1,2,3) if x!=y];rs=[path(g,anchor,z) for z in targets];print('special',targets,lean(rs),'steps',sum(map(len,rs)))
