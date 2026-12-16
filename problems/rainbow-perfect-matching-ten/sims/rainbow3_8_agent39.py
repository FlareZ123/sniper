import itertools as it
from collections import Counter
N=8; E=list(it.combinations(range(N),2));V=[(1<<a)|(1<<b) for a,b in E];C=[(e,f) for e,f in it.combinations(range(len(E)),2) if not V[e]&V[f]];CM=[(1<<e)|(1<<f) for e,f in C];ci={c:i for i,c in enumerate(C)}
def bitids(b):
 while b:
  x=b&-b;yield x.bit_length()-1;b^=x
n=len(C);full=(1<<n)-1;disj=[sum(1<<j for j,y in enumerate(CM) if not x&y) for x in CM]
# Pair compatibility third: any edge of third must meet every rainbow 2 from these colors.
# precompute masks of color candidates avoiding all edges disjoint from any mixed pair.
edgeok=[sum(1<<j for j,c in enumerate(C) if e not in c) for e in range(len(E))]
@__import__('functools').lru_cache(None)
def comp(i,j):
 forbidden=0
 for e in C[i]:
  for f in C[j]:
   if V[e]&V[f]:continue
   for g in range(len(E)):
    if not V[g]&(V[e]|V[f]):forbidden|=1<<g
 a=full
 for g in bitids(forbidden):a&=edgeok[g]
 return a
best=[];nodes=Counter();target=7;found=False
# relabel first color 01,23
first=ci[tuple(sorted([E.index((0,1)),E.index((2,3))]))]
def dfs(S,A):
 global best,found
 nodes[len(S)]+=1
 if len(S)>len(best):best=S[:];print('best',len(best),[[E[e] for e in C[i]] for i in best],flush=True)
 if len(S)>=target:found=True;return
 if len(S)+A.bit_count()<=len(best):return
 for i in bitids(A):
  A^=1<<i
  if len(S)+1+A.bit_count()<=len(best):return
  B=A&disj[i]
  for j in S:B&=comp(min(i,j),max(i,j))
  dfs(S+[i],B)
  if found:return

dfs([first],disj[first]);print('target',target,'found',found,'best',len(best),'nodes',dict(nodes))
