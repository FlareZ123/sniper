import networkx as nx
import random
from functools import lru_cache

def data(G):
 V=list(G); idx={v:i for i,v in enumerate(V)}
 N=[sum(1<<idx[w] for w in G[v]) for v in V]
 return N,[x|1<<i for i,x in enumerate(N)]

def optimum(N):
 @lru_cache(None)
 def f(U):
  return max((1+f(U|x) for x in N if x&~U),default=0)
 return f(0)

def independent(N):
 for I in range(1<<len(N)):
  if all(not(I&N[i]) for i in range(len(N)) if I>>i&1):yield I

def peel(N,I,marks=0):
 while I:
  removable=I&marks
  for x in N:
   y=x&I
   if y and not(y&(y-1)):removable|=y
  if not removable:return False
  I^=removable&-removable
 return True

def quotient(N,C):
 blocks={}
 for i,c in enumerate(C):blocks.setdefault(c,[]).append(i)
 B=list(blocks.values());Q=[];marks=0
 for i,b in enumerate(B):
  Q.append(sum(1<<j for j,d in enumerate(B) if i!=j and N[b[0]]>>d[0]&1))
  if len(b)>1:marks|=1<<i
 return Q,marks

def subsets(X):
 S=X
 while True:
  yield S
  if S==0:return
  S=(S-1)&X

def union(N,S):
 R=0
 while S:
  b=S&-S;S-=b;R|=N[b.bit_length()-1]
 return R

def boundary(N,A):
 n=len(N); C=[x|1<<i for i,x in enumerate(N)]; B=((1<<n)-1)^A
 for W in subsets(B):
  k=W.bit_count();K=union(N,W)&A
  if K.bit_count()<k:continue
  coveredB=union(C,W)&B
  for U in subsets(K):
   if U.bit_count()!=k:continue
   X=K^U;P=W|X
   if not peel(C,P):continue
   if union(N,U)&B&~(coveredB|union(N,X)):return False
   for v in range(n):
    if not ((B&~W)>>v&1):continue
    Z=N[v]&A&~K
    if C[v]&B&~(coveredB|union(N,X|Z)) and peel(C,P|Z):return False
 return True

def eq_structure(N,C):
 Q,D=quotient(N,C)
 return any(peel(Q,I,D) and boundary(Q,I) for I in independent(Q))

if __name__=='__main__':
 cnt=eq=graphs=0
 for G in nx.graph_atlas_g():
  N,C=data(G);g=optimum(C);t=optimum(N)
  for A in independent(N):
   assert boundary(N,A)==(A.bit_count()==g),(nx.to_graph6_bytes(G),A,g)
   cnt+=1
  assert eq_structure(N,C)==(t==2*g)
  graphs+=1;eq+=t==2*g
 print('atlas',graphs,'independent sets',cnt,'equality',eq,flush=True)
 random.seed(1313)
 for i in range(500):
  G=nx.gnp_random_graph(random.randrange(8,13),random.random(),seed=random.randrange(2**32));N,C=data(G);g=optimum(C)
  for A in independent(N):
   if A.bit_count()<g-2 and random.random()<.9:continue
   assert boundary(N,A)==(A.bit_count()==g)
   cnt+=1
  assert eq_structure(N,C)==(optimum(N)==2*g)
 print('random',i+1,'total independent sets',cnt)
