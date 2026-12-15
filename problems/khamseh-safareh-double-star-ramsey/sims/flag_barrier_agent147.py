#!/usr/bin/env python3
"""Exact conditional pattern probabilities in a random-inside Clebsch blow-up."""
from itertools import permutations, product, combinations
from fractions import Fraction as Q
from collections import Counter
S=({1,2,4,8,15},{3,5,7,10,11},{6,9,12,13,14})
col={x:c for c,s in enumerate(S) for x in s}
def parts(k):
 def rec(a,m):
  if len(a)==k:
   yield tuple(a);return
  for x in range(m+2):
   yield from rec(a+[x],max(m,x))
 yield from rec([0],0)

def check(k):
 edges=list(combinations(range(k),2));e=len(edges);p3=[3**j for j in range(e)]
 tot=[0]*3**e;same=[0]*3**e
 for pi in parts(k):
  b=1+max(pi)
  inside=[j for j,(x,y) in enumerate(edges) if pi[x]==pi[y]]
  cross=[(j,pi[x],pi[y]) for j,(x,y) in enumerate(edges) if pi[x]!=pi[y]]
  cnt=Counter()
  for a in permutations(range(16),b):
   code=sum(p3[j]*col[a[x]^a[y]] for j,x,y in cross)
   cnt[code]+=1
  shifts=[sum(p3[j]*v for j,v in zip(inside,cs)) for cs in product(range(3),repeat=len(inside))]
  mult=3**(e-len(inside));is_same=pi[0]==pi[1]
  for code,w in cnt.items():
   for s in shifts:
    a=code+s;tot[a]+=w*mult
    if is_same:same[a]+=w*mult
 assert sum(tot)==16**k*3**e
 assert sum(same)*16==sum(tot)
 best=None;num=0;worst=[]
 for i in range(len(tot)):
  if i%3==0:continue
  q=Q(same[i],tot[i]);assert q>0
  if best is None or q<best:best=q;num=1;worst=[i]
  elif q==best:num+=1;worst.append(i)
 print('k',k,'min same',best,'min common',Q(1,8)+Q(7,36)*best,'gap',Q(7,36)*best,'count',num,'witnesses',worst[:12],flush=True)
 return best,num
expected=[(Q(1,16),2),(Q(1,316),8),(Q(1,12556),8),(Q(1,812836),24)]
for k,result in zip(range(2,6),expected):
 assert check(k)==result
print('PASS: all rooted patterns of sizes 2..5')
