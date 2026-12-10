# Finite exhaustive refutation checker. Pure Python; no SMT dependency.
from itertools import product
from functools import lru_cache

N=6; Z=6; ALL=127

def norm(t):
 t=tuple(t)
 if not any(t):return (0,)
 while not t[-1]:t=t[:-1]
 return t

def plus(a,b):return norm((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def times(a,b):
 t=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):t[i+j]+=x*y
 return norm(t)

def constraints(d=2,C=2):
 P=[(0,)]+[norm(t) for i in range(1,d+2) for t in product(range(-C,C+1),repeat=i) if t[-1]>0]
 S=set(P);idx={p:i for i,p in enumerate(P)}
 A=set();M=set()
 for i,a in enumerate(P):
  if a==(0,):continue
  for j in range(i,len(P)):
   b=P[j]
   r=plus(a,b)
   if r in S:A.add((min(i,j),max(i,j),idx[r]))
   r=plus(a,tuple(-v for v in b))
   if r in S:
    k=idx[r];A.add((min(j,k),max(j,k),i))
   elif tuple(-v for v in r) in S:
    k=idx[tuple(-v for v in r)];A.add((min(i,k),max(i,k),j))
   r=times(a,b)
   if r in S:M.add((i,j,idx[r]))
 return P,idx,sorted(A),sorted(M)

bits=[tuple(i for i in range(7) if m>>i&1) for m in range(128)]

def adds(r,a,b):
 if a==Z:return {b}
 if b==Z:return {a}
 return {((j+a)%6 if j!=Z else Z) for j in range(7) if r[(b-a)%6]>>j&1}

def solve(r,b,c,d=2,C=2):
 P,idx,A,M=constraints(d,C)
 # Each ternary relation stores exact projections for all singleton pairs.
 tables=[]
 for T in [ [ (a,b,c) for a,b in product(range(7),repeat=2) for c in adds(r,a,b)], [(a,b,6 if 6 in (a,b) else (a+b)%6) for a,b in product(range(7),repeat=2)]]:
  arr=[[[0]*7 for _ in range(7)] for _ in range(3)]
  for u,v,w in T:
   arr[0][v][w]|=1<<u;arr[1][u][w]|=1<<v;arr[2][u][v]|=1<<w
  tables.append(arr)
 @lru_cache(None)
 def union(t,i,a,b):
  u=0;T=tables[t][i]
  for x in bits[a]:
   for y in bits[b]:u|=T[x][y]
  return u
 const=[(0,*x) for x in A]+[(1,*x) for x in M]
 links=[[] for _ in P]
 for l,(_,i,j,k) in enumerate(const):
  for v in set([i,j,k]):links[v].append(l)
 D=[ALL]*len(P)
 for p,v in [((0,),6),((1,),0),((0,1),b),((1,1),c)]:D[idx[p]]=1<<v
 count=0
 def dfs(D,init):
  nonlocal count;count+=1
  Q=list(init);pending=set(Q)
  while Q:
   l=Q.pop();pending.remove(l);t,i,j,k=const[l]
   x,y,z=D[i],D[j],D[k]
   u=union(t,0,y,z);v=union(t,1,x,z);w=union(t,2,x,y)
   for a,m in ((i,u),(j,v),(k,w)):
    old=D[a];new=old&m
    if not new:return None
    if new!=old:
     D[a]=new
     for l1 in links[a]:
      if l1 not in pending:Q.append(l1);pending.add(l1)
  # At singleton domains every relation is tested by the projections.
  if all(m&(m-1)==0 for m in D):return D
  i=min((i for i,m in enumerate(D) if m&(m-1)),key=lambda i:(D[i].bit_count(),-len(links[i])))
  for v in bits[D[i]]:
   E=D.copy();E[i]=1<<v;s=dfs(E,links[i])
   if s is not None:return s
  return None
 ans=dfs(D,range(len(const)));return ans is not None,count,len(P),len(A),len(M)

if __name__=='__main__':
 import time
 for r,b,c in [((127,47,39,27,57,55),1,2),((1,3,7,127,49,33),2,1),((5,55,21,127,21,59),1,2),((35,39,61,127,31,51),2,4),((35,39,63,127,63,51),2,4)]:
  t=time.monotonic();result=solve(r,b,c);print(r,b,c,result,round(time.monotonic()-t,2),flush=True);assert not result[0]
 assert solve((127,3,5,9,17,33),0,0)[0]
