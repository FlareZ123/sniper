"""Exact certificate for pentagon compression; standard Python 3, no solver."""
from itertools import combinations
N=61
BLUE=(0,2,55,26,1,46,54,5,35,23,10,4,12,43,33,7,17,39,24,37,30,28,36,11,41,3,27,21,19,52,38,9,18,29,45,48,25,31,47,50,40,56,42,15,6,51,57,53,59,14,32,34,16,49,20,8,13,22,58,60,44)
KC=(0,2,1,0,1,2,0,2,1,2,1,0,2,1,2,0,2,0,2,0,2,1,0,2,0,2,1,0,2,1,2,0,1,0,2,0,1,0,1,0,1,2,1,0,1,0,1,2,0,2,1,0,2,1,2,0,1,0,1)

def check():
 n=N;red=tuple(range(n));blue=BLUE;b=blue[2:];k=len(b)
 assert len(blue)==n and set(blue)==set(red) and len(KC)==k and k%2==1
 assert all(KC[i-1]!=KC[i] and 0<=KC[i]<3 for i in range(k))
 miss={v:3-KC[i-1]-KC[i] for i,v in enumerate(b)}
 assert len({miss[1],miss[3],miss[n-1]})==3
 assert all(miss[i]==miss[i+1] for i in range(4,n-1,2))
 # normalize central legs; direct color propagation on both cycles
 ren={miss[1]:0,miss[n-1]:1,miss[3]:2};sp={v:ren[c] for v,c in miss.items()};sp.update({0:4,2:3})
 t=ren[KC[-1]];R=[None]*n;B=[None]*n
 R[0]=10;R[1]=20;R[2]=3
 for i in range(3,n-1):R[i]=24 if i%2 else 7^(1<<sp[i])
 R[-1]=5
 B[0]=7^(1<<t);B[1]=16|(1<<t)
 for i in range(k-1):B[i+2]=(1<<(3+i%2))|(1<<ren[KC[i]])
 B[-1]=8|(1<<t)
 for order,masks in [(red,R),(blue,B)]:
  for i,v in enumerate(order):
   a,c=masks[i-1],masks[i];s=1<<sp[v]
   assert a.bit_count()==c.bit_count()==2 and a&c==a&s==c&s==0 and a|c|s==31,(order,i,v,a,c,s)
 # literal alternating cycles of lengths 2,4,8: start red edge, alternate, no repeated label.
 adj=[]
 for order in [red,blue]:
  pos={v:i for i,v in enumerate(order)}
  adj.append({v:(order[(pos[v]-1)%n],order[(pos[v]+1)%n]) for v in red})
 def alt_exists(length):
  def dfs(path):
   if len(path)==length:return path[0] in adj[(length-1)%2][path[-1]]
   return any(dfs(path+[v]) for v in adj[(len(path)-1)%2][path[-1]] if v not in path)
  return any(dfs([v]) for v in red)
 assert not any(alt_exists(k) for k in (2,4,8))
 # A common cyclic interval means exactly two transitions in the other order.
 intervals=[]
 for i in range(n):
  s=set()
  for j in range(1,n):
   s.add((i+j-1)%n)
   if 2<=j<=n-2 and sum((blue[k] in s)!=(blue[k-1] in s) for k in range(n))==2:intervals.append((i,j))
 assert not intervals
 print('PASS: 61-label prism, literal five-coloring, no common edge/4/8 support, no proper nontrivial common interval')
 return red,blue

def triples(red,blue):
 n=len(red)
 # singleton matching indicator at edge i (initial vertex), parity from singleton hole.
 ms=[]
 for order in (red,blue):
  pos={v:i for i,v in enumerate(order)}
  ms.append({v:tuple((i-pos[v])%n%2 for i in range(n)) for v in red})
 count=0;first=None
 for holes in combinations(red,3):
  loads=[]
  for d in ms:
   w=[2-sum(d[v][i] for v in holes) for i in range(n)]
   if min(w)<0:break
   loads.append(w)
  if len(loads)!=2:continue
  adj=[[] for _ in range(2*n)]
  def edge(u,v):adj[u].append(v);adj[v].append(u)
  for layer,(order,ww) in enumerate(zip((red,blue),loads)):
   for i,c in enumerate(ww):
    for _ in range(c):edge(layer*n+order[i],layer*n+order[(i+1)%n])
  for v in red:
   if v not in holes:edge(v,n+v)
  assert all(len(a)==2 for a in adj)
  color={};ok=True
  for v in range(2*n):
   if v in color:continue
   color[v]=0;q=[v]
   for u in q:
    for w in adj[u]:
     if w not in color:color[w]=1-color[u];q.append(w)
     elif color[w]==color[u]:ok=False;break
    if not ok:break
   if not ok:break
  if ok:
   count+=1
   if first is None:first=holes
 print('three-singleton successes',count,'first',first)
if __name__=='__main__':triples(*check())
