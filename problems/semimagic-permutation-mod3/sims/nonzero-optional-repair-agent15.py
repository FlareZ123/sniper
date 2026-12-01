import networkx as nx
from itertools import product
from collections import Counter
from random import Random

def transpose(A):return list(map(list,zip(*A)))
def counts(A):return [(r.count(1),r.count(-1),r.count(0)) for r in A]
def data(A):
 n=len(A);Q=2*(n//3)-1
 ret=[]
 for p,q,z in counts(A)+counts(transpose(A)):
  assert (p-q-2)%3==0
  t=p//3 if z==0 else (p+2)//3;c=int(z>=2)
  H=Q-(p+2*q-2)//3
  assert t+c<=H
  ret.append((p,q,z,t,c,(H-t-c)//2))
 return ret

def solve(A,extra=()):
 n=len(A);cc=data(A);Q=2*(n//3)-1;G=nx.DiGraph();s,t=6*n,6*n+1;G.add_nodes_from(range(t+1));tot=0
 def add(x,y,c):
  if c>0:G.add_edge(x,y,capacity=c)
 for i,(p,q,z,a,c,spare) in enumerate(cc):
  supply=(p-q-2)//3*(1 if i<n else -1)
  if supply>0:add(s,i,supply);tot+=supply
  else:add(i,t,-supply)
  v=i%n
  if i<n:add(i,2*n+v,a);add(4*n+v,i,c)
  else:add(3*n+v,i,a);add(i,5*n+v,c)
 for i,j in product(range(n),repeat=2):
  if A[i][j]==1:add(2*n+i,3*n+j,1)
  elif A[i][j]==-1:add(n+j,i,1)
  else:add(5*n+j,4*n+i,1)
 used=Counter()
 for i,j in set(extra):
  used[i]+=1;used[n+j]+=1;add(i,n+j,1)
 assert all(d<=cc[v][5] for v,d in used.items())
 val,fl=nx.maximum_flow(G,s,t)
 if val!=tot:return False
 B=[r[:] for r in A]
 for i,j in product(range(n),repeat=2):
  if fl[2*n+i].get(3*n+j):B[i][j]-=3
  if fl[n+j].get(i):B[i][j]+=3
  if fl[5*n+j].get(4*n+i):B[i][j]+=3
  if fl[i].get(n+j):B[i][j]-=3
 assert all(sum(x)==2 and sum(-min(0,v) for v in x)<=Q for x in B+transpose(B))
 return True

def demand(A):
 n=len(A);cc=data(A);T=[tuple(r) for r in A if 0 not in r];F=len(T)
 if not T:return (0,None,[])
 temp,g=Counter(T).most_common(1)[0];b=temp.count(1)
 if 2*g-F<2*b+1:return (0,None,[])
 if b!=1:return None
 j0=temp.index(1);u=sum(r[j0]==1 and tuple(r)!=temp for r in A);v=sum(r[j0]==-1 for r in A)
 D0=g-2-2*u-v;assert D0%3==0
 e=0
 for i,r in enumerate(A):
  if r[j0]==-1 and r.count(0)==n-1 or r[j0]==1 and r.count(1)==2 and r.count(0)==n-2:
   if all(cc[n+j][2]==1 for j in range(n) if j!=j0 and r[j]==0):e=1
 d=max(0,D0+3*e)//3
 rows=[]
 for i,r in enumerate(A):
  if tuple(r)==temp or cc[i][5]==0:continue
  f=-2 if r[j0]==1 else -1 if r[j0]==-1 else 0
  w=sum(1 if x==1 else 2 if x==-1 else 0 for j,x in enumerate(r) if j!=j0)
  if f+w>=5:rows.append(i)
 if d>cc[n+j0][5] or d>len(rows):return None
 return (d,j0,rows)

def repair(A):
 n=len(A);cc=data(A);D=demand(A);E=demand(transpose(A))
 if D is None or E is None:return None
 d,j0,R=D;e,i0,C=E
 extra=set();cap=[x[5] for x in cc]
 for k in range(d):
  row=next((i for i in R if cap[i]>0 and cap[n+j0]>0 and (i,j0) not in extra),None)
  if row is None:return None
  extra.add((row,j0));cap[row]-=1;cap[n+j0]-=1
 for k in range(e):
  col=next((j for j in C if (i0,j) in extra or cap[i0]>0 and cap[n+j]>0),None)
  if col is None:return None
  if (i0,col) not in extra:extra.add((i0,col));cap[i0]-=1;cap[n+col]-=1
  C.remove(col)
 return extra

def planted(n,g,rng):
 A=[[1]+[-1]*(n-1) for _ in range(g)]
 for i in range(g,n-1):
  row=[0]+[rng.choice([-1,1]) if rng.random()<.30 else 0 for _ in range(n-2)]
  row.append((2-sum(row)+1)%3-1);A.append(row)
 A.append([(2-sum(row[j] for row in A)+1)%3-1 for j in range(n)])
 return A
if __name__=='__main__':
 rng=Random(20261201);stat=Counter()
 for n in (12,15,18,21,24,30,42,60):
  for _ in range(60):
   g=rng.randrange(5,max(6,n//3+1));A=planted(n,g,rng)
   ex=repair(A)
   if ex is None:stat['criterion unavailable']+=1;continue
   if not ex:stat['no repairs needed']+=1;continue
   assert solve(A,ex);assert not solve(A)
   stat['baseline failure repaired']+=1
  print(n,dict(stat),flush=True)
