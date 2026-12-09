from itertools import combinations_with_replacement, product
from math import lcm
from sympy import Matrix

def check(a,b,attachments,hedges):
 h=len(attachments); n=a+b-1+h; H=list(range(a+b-1,n));P=list(range(1,a));Q=list(range(a,a+b-1));edges=set()
 for C in [[0]+P,[0]+Q]:
  for i,v in enumerate(C):
   for w in C[:i]:edges.add(tuple(sorted((v,w))))
 for j,(p,q)in enumerate(attachments):edges.add(tuple(sorted((H[j],P[p]))));edges.add(tuple(sorted((H[j],Q[q]))))
 for u,v in hedges:edges.add(tuple(sorted((H[u],H[v]))))
 L=[[0]*n for _ in range(n)]
 for v,w in edges:L[v][v]+=1;L[w][w]+=1;L[v][w]-=1;L[w][v]-=1
 I=Matrix(L)[1:,1:].inv();mod=[lcm(*(int(I[i,j].q)for j in range(n-1)))for i in range(n-1)]
 sig=[(0,)*(n-1)]+[tuple(int(I[i,j]*mod[i])%mod[i]for i in range(n-1))for j in range(n-1)]
 def key(chips):return tuple(sum(sig[v][i]for v in chips)%m for i,m in enumerate(mod))
 d=a+h-1;seen={};counts={}
 for chips in combinations_with_replacement(range(n),d):
  k=key(chips);seen[k]=seen.get(k,0)|sum(1<<v for v in set(chips));counts[k]=counts.get(k,0)+1
 pos=[k for k,s in seen.items()if s==(1<<n)-1];root=key((0,)*(a-1)+tuple(H))
 assert pos==[root] or len(pos)==1 and pos[0]==root
 return len(seen),len(pos),counts[root]

for a,b in [(5,4),(7,4)]:
 print((a,b),check(a,b,[(0,0)],[]),flush=True)
