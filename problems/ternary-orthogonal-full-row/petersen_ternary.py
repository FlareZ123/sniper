"""Exhaustive exact enumeration for the 21-vertex Petersen-line block.
No external libraries. Every ternary eigenvector for eigenvalue 4 must satisfy
these vertex and matching-sum equations. The pruning is the necessary bound
abs(remaining target) <= number of unassigned incident edges.
"""
from itertools import combinations, product
from collections import Counter
V=list(combinations(range(5),2))
E=[(a,b,next(iter(set(range(5))-set(V[a])-set(V[b]))))
   for a,b in combinations(range(10),2) if not set(V[a])&set(V[b])]
C=[(a,b,10+i) for a,b,i in E]
remaining=[sum(i in e for e in C) for i in range(15)]
counts=Counter()
nodes=0
for c in (-1,0,1):
 for x in product((-1,0,1), repeat=5):
  if sum(x)!=-2*c:continue
  # z sums at Petersen vertices, then z sums within five matchings.
  target=[x[a]+x[b]+c for a,b in V]+[-3*a-c for a in x]
  def dfs(k,w):
   global nodes
   nodes+=1
   if k==len(C):
    assert all(t==0 for t in target)
    counts[c!=0, w+sum(a*a for a in x)+c*c]+=1
    return
   e=C[k]
   for i in e:remaining[i]-=1
   for a in (-1,0,1):
    for i in e:target[i]-=a
    if all(abs(target[i])<=remaining[i] for i in e):dfs(k+1,w+a*a)
    for i in e:target[i]+=a
   for i in e:remaining[i]+=1
  if all(abs(t)<=r for t,r in zip(target,remaining)):dfs(0,0)
expected={(False,0):1,(False,6):20,(False,8):50,(False,14):40,(False,16):30,(True,10):120,(True,12):180}
assert counts==expected,(counts,expected)
print('PASS', sorted(counts.items()), 'nodes', nodes)
