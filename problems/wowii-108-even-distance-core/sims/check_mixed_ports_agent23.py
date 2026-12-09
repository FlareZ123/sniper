from collections import deque
from functools import lru_cache
from itertools import combinations

def graph(n,edges):
 a=[0]*n
 for x,y in edges:a[x]|=1<<y;a[y]|=1<<x
 return a

def bfs(a,r):
 n=len(a); d=[-1]*n;d[r]=0;q=deque([r])
 while q:
  x=q.popleft();z=a[x]
  while z:
   b=z&-z;z-=b;y=b.bit_length()-1
   if d[y]<0:d[y]=d[x]+1;q.append(y)
 assert min(d)>=0
 return d

def alpha_core(a):
 @lru_cache(None)
 def f(s):
  if not s:return 0,0
  v=max((i for i in range(len(a)) if s>>i&1),key=lambda i:(a[i]&s).bit_count())
  q=s^(1<<v);r0,c0=f(q);r1,c1=f(q&~a[v]);r1+=1;c1|=1<<v
  if r0>r1:return r0,c0
  if r1>r0:return r1,c1
  return r0,c0&c1
 return f((1<<len(a))-1)

def port(k,match,iso):
 P={(i,j):i*(k-1)+j-(j>i) for i in range(k) for j in range(k) if i!=j}
 E=[];A=[];n=k*(k-1)
 for i in range(k):
  ports=[P[i,j] for j in range(k) if j!=i]
  E+=list(combinations(ports,2))
  A.append(list(range(n,n+2*match[i]+iso[i])))
  E+=[(x,y) for x in A[i] for y in ports]
  E+=[(n+2*j,n+2*j+1) for j in range(match[i])]
  n+=len(A[-1])
 E+=[(P[i,j],P[j,i]) for i in range(k) for j in range(i+1,k)]
 return graph(n,E)

for match,iso in [([4]*3,[0]*3),([2,3,3],[2,0,0])]:
 a=port(3,match,iso);n=len(a);al,co=alpha_core(a);M=max(sum(x%2==0 for x in bfs(a,i)) for i in range(n));print('108',n, sum(x.bit_count() for x in a)//2,al,co.bit_count(),M, 'masks',a,flush=True)
 assert al>M+2*(co.bit_count()//3)
# 76: exact exhaustive connected acyclic induced subsets, triangle-port witness
Q=[(0,1),(0,2),(0,3),(1,4),(1,5)]
E=[(3*i+j,3*i+k) for i in range(6) for j,k in [(0,1),(0,2),(1,2)]]
used=[0]*6
for i,j in Q:E.append((3*i+used[i],3*j+used[j]));used[i]+=1;used[j]+=1
a=graph(18,E)
def connected(s):
 q=s&-s; seen=q
 while q:
  b=q&-q;q-=b;v=b.bit_length()-1;z=a[v]&s&~seen;seen|=z;q|=z
 return seen==s
T=0
for s in range(1,1<<18):
 k=s.bit_count()
 if k<=T:continue
 if sum((a[i]&s).bit_count() for i in range(18) if s>>i&1)==2*(k-1) and connected(s):T=k
assert T==8
print('76',T,'masks',a)
