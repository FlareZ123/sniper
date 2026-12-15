#!/usr/bin/env python3
"""Exact normalized F2^7 Sidon obstruction, plus the 8D arithmetic bridge."""
from itertools import combinations
from collections import Counter
B=[0]+[1<<i for i in range(7)]
P=sum(1<<(x^y)for x,y in combinations(B,2))
assert P.bit_count()==28
nodes=Counter();max_size=0

def dfs(B,P,allowed):
 global max_size
 nodes[len(B)]+=1;max_size=max(max_size,len(B))
 if len(B)==13:return B
 if len(B)+len(allowed)<13:return None
 for i,x in enumerate(allowed):
  if len(B)+len(allowed)-i<13:break
  D=sum(1<<(x^y)for y in B)
  assert (P&D)==0 and D.bit_count()==len(B)
  Q=P|D;C=B+[x]
  rest=[]
  for y in allowed[i+1:]:
   E=sum(1<<(y^z)for z in C)
   if not Q&E:rest.append(y)
  out=dfs(C,Q,rest)
  if out is not None:return out
 return None
allowed=[x for x in range(1,128) if x not in B and not P&sum(1<<(x^y)for y in B)]
print('initial candidates',len(allowed))
assert len(allowed)==64
w=dfs(B,P,allowed)
assert w is None,w
print('nodes',dict(sorted(nodes.items())), 'max visited size',max_size, 'NO SIZE 13')
# Self-contained 8D size <=21: if size>=22 take size22. Triple-sum
# representations are pairwise disjoint and never land in S. At most
# seven triples per target; when seven occur, their union omits one
# point t, and total sum of S is target xor t. Thus at most 22 targets
# have seven representations; all other 234-22 have <=6.
assert 22*21*20//6>6*(256-22)+22
print('F2^8 size <=21 by triple counting')
# The Gram trace bound for n in 17..20, N>=18, D<=9.
# Offdiagonal x is in [n-24,n-16]; x^2 <= (2*n-40)*x - (n-24)*(n-16).
# Since coefficient <=0, sum_{i!=j} x >= -N*n suffices.
# D>= (N*n)^2 / (N*(n*n+(40-2*n)*n + (24-n)*(n-16)*(N-1))).
for n in range(17,21):
 a=(24-n)*(n-16);b=n*n+(40-2*n)*n-a
 # 9*(a*N+b)<n*n*N for every N>=18 iff margin increases
 # and already positive at 18.
 assert n*n>9*a and (n*n-9*a)*18>9*b
 print('n',n,'margin at N=18', (n*n-9*a)*18-9*b)
print('PASS rank-eight trace exclusion')
