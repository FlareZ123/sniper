#!/usr/bin/env python3
"""Exact clique-margin fiber, switch components and minimal trade; no solver."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys
A=(38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356)
r,q=14,13
E=tuple(a>>r for a in A[r:]);R=tuple(sorted(a>>r for a in A[:r]));N=1<<q
clique=[False]*N;clique[0]=True
for S in range(1,N):
 b=S&-S;U=S^b;clique[S]=clique[U] and not U&~E[b.bit_length()-1]
M=[S for S in range(1,N) if clique[S] and not any((S|1<<j)!=S and clique[S|1<<j] for j in range(q))]
D=[Counter(a&S for a in R) for S in M]
rows=[a for a in range(N) if all((a&S) in d for S,d in zip(M,D))]
print('maxcliques',len(M),'sizes',dict(Counter(s.bit_count() for s in M)),'cells',sum(map(len,D)),'admissible',len(rows))
assert (len(M),sum(map(len,D)),len(rows))==(43,295,70)
cell=[(i,p) for i,d in enumerate(D) for p in sorted(d)];index={v:i for i,v in enumerate(cell)};left=[D[i][p] for i,p in cell]
uses=[tuple(index[i,a&S] for i,S in enumerate(M)) for a in rows]
inv=[[] for _ in cell]
for i,t in enumerate(uses):
 for j in t:inv[j].append(i)
res=[];nodes=0;dead=0;chosen=[]
def possible(i):return all(left[j]>0 for j in uses[i])
def pick(i):
 chosen.append(i)
 for j in uses[i]:left[j]-=1
def unpick(i):
 chosen.pop()
 for j in uses[i]:left[j]+=1
def rec():
 global nodes,dead
 nodes+=1
 if len(chosen)==r:
  assert all(x==0 for x in left)
  res.append(tuple(sorted(rows[i] for i in chosen)))
  return
 opt=None
 for j,x in enumerate(left):
  if not x:continue
  cand=[i for i in inv[j] if possible(i)]
  if not cand:dead+=1;return
  if opt is None or (len(cand),-x)<(len(opt[1]),-left[opt[0]]):opt=j,cand
 j,cand=opt
 def fill(start):
  if not left[j]:rec();return
  for h in range(start,len(cand)):
   i=cand[h]
   if possible(i):pick(i);fill(h);unpick(i)
 fill(0)
rec()
fiber=set(res)
print('nodes',nodes,'dead',dead,'solutions',len(res),'unique',len(fiber));assert (nodes,dead,len(res),len(fiber))==(707,0,260,260)
def components(D):
 while D:
  U=D&-D;F=U;D^=U
  while F:
   b=F&-F;F^=b;W=E[b.bit_length()-1]&D;D^=W;F|=W;U|=W
  yield U
def moves(R):
 for i,j in combinations(range(r),2):
  C=list(components(R[i]^R[j]))
  if len(C)<2:continue
  for m in range(1,1<<(len(C)-1)):
   S=sum(C[k] for k in range(len(C)) if m>>k&1);T=list(R);T[i]^=S;T[j]^=S;yield tuple(sorted(T))
def closure(R):
 seen={R};queue=[R]
 for T in queue:
  for U in moves(T):
   assert U in fiber
   if U not in seen:seen.add(U);queue.append(U)
 return seen
first=closure(R);second=closure(min(fiber-first));assert first|second==fiber and not first&second and len(first)==len(second)==130
low,a,b=min((r-sum((Counter(a)&Counter(b)).values()),a,b) for a in first for b in second)
print('components',len(first),len(second),'minimum cross-component row replacements',low)
print('old',list((Counter(a)-Counter(b)).elements()),'new',list((Counter(b)-Counter(a)).elements()));assert low==4
for T in fiber:assert all(Counter(a&S for a in T)==d for S,d in zip(M,D))
Path(sys.argv[1] if len(sys.argv)>1 else 'margin_states.txt').write_text('\n'.join(' '.join(map(str,a)) for a in sorted(fiber))+'\n')
