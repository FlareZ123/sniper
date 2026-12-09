"""Independent exact finite test of the canonical-word compression theorem."""
from heapq import heappush,heappop
from collections import Counter
from math import isqrt
from itertools import combinations_with_replacement
import sys

def unpack(line,n):
 a=[[max(i,j) for j in range(n+1)] for i in range(n+1)]
 for (i,j),v in zip(combinations_with_replacement(range(1,n+1),2),map(int,line)):
  a[i][j]=a[j][i]=v
 return a

def plus(u,v):return tuple(x+y for x,y in zip(u,v))
def inc(u,k,d=1):return u[:k]+(u[k]+d,)+u[k+1:]
def divs(u):return [inc(u,k,-1) for k,x in enumerate(u) if x]
def key(u):return (sum(u),u)
def evaluate(a,u,G):
 r=0
 for k,x in enumerate(u):
  for _ in range(x):r=a[r][G[k]]
 return r

def encode(a):
 n=len(a)-1
 G=[r for r in range(1,n+1) if not any(a[i][j]==r for i in range(1,r) for j in range(i,r))]
 g=len(G);zero=(0,)*g;E=[inc(zero,i) for i in range(g)]
 h=[max(i for i in range(r+1) if a[i][r]==r) for r in range(n+1)]
 C={};M={};heap=[(0,zero,0)]
 while heap:
  d,u,r=heappop(heap)
  if r in M:continue
  M[r]=u;C[u]=r
  for k,x in enumerate(G):heappush(heap,(d+1,inc(u,k),a[r][x]))
 assert len(C)==n+1 and all(v in C for u in C for v in divs(u))
 assert all(M[r]==u for r,u in zip(G,E))
 parents=[]
 for r in range(1,n+1):
  u=M[r];k=next(k for k,x in enumerate(u) if x)
  parents.append((C[inc(u,k,-1)],k))
 D2=sorted(r for r,u in M.items() if sum(u)==2)
 P=[[sum(d<=a[i][j] for d in D2) for j in G] for i in G]
 assert all(P[i][j]<=P[i+1][j] for i in range(g-1) for j in range(g))
 assert all(P[i][j]==P[j][i] for i in range(g) for j in range(g))
 border={inc(u,k) for u in C for k in range(g)}-C.keys()
 F=sorted(u for u in border if sum(u)>=3 and all(v in C for v in divs(u)))
 rep=[u for u in F if max(u)>=2];sf=[u for u in F if max(u)<=1]
 assert len(rep)<=(n+1)*((n+1).bit_length()-1)
 assert len(sf)**2<=(n+1)**3
 return G,h,parents,P,[evaluate(a,u,G) for u in F],F

def decode(n,code):
 G,h,parents,P,outputs,_=code;g=len(G);zero=(0,)*g;M={0:zero}
 def word(r):
  if r not in M:
   s,k=parents[r-1];M[r]=inc(word(s),k)
  return M[r]
 for r in range(1,n+1):word(r)
 C={u:r for r,u in M.items()};assert len(C)==n+1
 D2=sorted(r for r,u in M.items() if sum(u)==2)
 rules={}
 for i in range(g):
  for j in range(i,g):
   x,y=G[i],G[j];u=inc(inc(zero,i),j);k=P[i][j]
   r=y if x<=h[y] else D2[k-1]
   if u not in C:rules[u]=M[r]
   else:assert C[u]==r
 border={inc(u,k) for u in C for k in range(g)}-C.keys()
 F=sorted(u for u in border if sum(u)>=3 and all(v in C for v in divs(u)))
 assert len(F)==len(outputs)
 for u,r in zip(F,outputs):rules[u]=M[r]
 assert all(key(v)<key(u) for u,v in rules.items())
 def normal(u):
  while u not in C:
   v=next(v for v in rules if all(x<=y for x,y in zip(v,u)))
   u=tuple(x-y+z for x,y,z in zip(u,v,rules[v]))
  return C[u]
 return [[normal(plus(M[i],M[j])) for j in range(n+1)] for i in range(n+1)]

if __name__=='__main__':
 n=int(sys.argv[1]);count=0;mx=0;hist=Counter()
 for line in open(sys.argv[2]):
  a=unpack(line.strip(),n);c=encode(a);assert decode(n,c)==a
  mx=max(mx,len(c[-1]));hist[len(c[0])]+=1;count+=1
 print('PASS',n,count,'max higher border',mx,'generator counts',sorted(hist.items()))
