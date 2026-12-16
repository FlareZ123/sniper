#!/usr/bin/env python3
"""Strict state-capacity separation for a seven-pair density-only relaxation.
No claim that the example is an admissible order-22 marked graph type.
"""
from itertools import combinations
q=7; W=(1<<q)-1
A=((0,4),(0,5),(0,6),(1,2),(1,3),(1,4),(1,5),(2,3),(2,5))
B=2
# Seven diagonal edges are compulsory and never cross a switch cut.
sw=[s for s in range(1,W) if all(not(s>>i&1) or s>>j&1 for i,j in A)]
cut={s:sum(1<<k for k,(i,j) in enumerate(A) if not(s>>i&1) and s>>j&1) for s in sw}
def forbidden(s,T):
 return sum(1<<k for k,(i,j) in enumerate(A) if cut[s]>>k&1 and not(T>>i&1 or T>>j&1))
def feasible(s,a,bad):
 return tuple(sorted({forbidden(s,T) for T in range(1<<q) if T.bit_count()==a and T&bad==bad and forbidden(s,T).bit_count()<=B}))
d={s:next(a for a in range(q+1) if feasible(s,a,0)) for s in sw}
F=[s for s in sw if d[s]==1]
# r=10, a=1,u=2,v=6,p=2 implies L has exactly two vertices and x=0.
# Full-switch hit constraints automatically hold: u+v=8<=r-a=9.
old=pair=exact=0;patterns=0;old_witness=None;new_witness=None
D=[sum(1<<i for i in C) for k in range(B+1) for C in combinations(range(len(A)),k)]
for L0 in combinations(range(q),2):
 L=sum(1<<i for i in L0)
 for i in range(q):
  R=W^(1<<i)
  if L&~R:continue
  patterns+=1
  opts=[]
  for s in F:
   bad=(s&~L)|((W^s)&~R)
   z=feasible(s,1,bad)
   if z:opts.append((s,z))
  if len(opts)>old:old=len(opts);old_witness=(L,R,opts)
  groups=[]
  for s,z in opts:
   for G in groups:
    if all(all((x|y).bit_count()>B for x in z for y in zz) for _,zz in G):G.append((s,z));break
   else:groups.append([(s,z)])
  pair=max(pair,len(groups))
  # Independent direct test on every admissible cross matrix, without the cover-options table.
  for gone in D:
   recovered=[]
   for s in F:
    common=(s&L)|((W^s)&R)
    if any((common&T)==T and all(not(cut[s]>>k&1) or gone>>k&1 or not(T>>i&1 and T>>j&1) for k,(i,j) in enumerate(A)) for T in range(1<<q) if T.bit_count()==q-1):recovered.append(s)
   if len(recovered)>exact:exact=len(recovered);new_witness=(L,R,gone,recovered)
print('closed switches',len(sw),'positive unit-demand switches',len(F),'patterns',patterns,'matrices',len(D))
print('independent capacity',old,'pair upper',pair,'exact shared-matrix capacity',exact)
print('old witness',old_witness,'exact witness',new_witness)
assert (patterns,len(D),old,pair,exact)==(105,46,3,2,2)
