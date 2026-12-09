#!/usr/bin/env python3
"""Exact finite proof of d=7/8 three-query obstruction bounds."""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from functools import lru_cache, reduce
import operator,time,sys

def subsets(d,k):
 return [sum(1<<i for i in c) for c in combinations(range(d),k)]

def canonical_bipartite(d):
 seen=set()
 for a in range(d//2+1):
  b=d-a
  rowperm=[]
  for p in permutations(range(a)):
   rowperm.append([sum(1<<p[i] for i in range(a) if v>>i&1) for v in range(1<<a)])
  for cols in combinations_with_replacement(range(1<<a),b):
   if any(tuple(sorted(p[v] for v in cols))<cols for p in rowperm):continue
   E=tuple(sorted((1<<i)|(1<<(a+j)) for j,v in enumerate(cols) for i in range(a) if v>>i&1))
   if E in seen:continue
   seen.add(E)
   yield E

def partitions3(d):
 mask=(1<<d)-1
 for a in range(1,mask):
  if not a&1:continue
  rem=mask^a
  if rem.bit_count()<2:continue
  bit=rem&-rem
  b=(rem-1)&rem
  while b:
   if b&bit:yield (a,b,rem^b)
   b=(b-1)&rem

def spanforest(d,E):
 roots=list(range(d))
 def root(x):
  while roots[x]!=x:x=roots[x]
  return x
 f=[]
 for e in E:
  x=e&-e;y=e^x;x=x.bit_length()-1;y=y.bit_length()-1
  a,b=root(x),root(y)
  if a!=b:roots[a]=b;f.append(e)
 return f

def max_independent_sets(vertices,edges):
 """Bron-Kerbosch maximal clique enumeration on complement."""
 n=len(vertices);allv=(1<<n)-1;pos={v:i for i,v in enumerate(vertices)}
 adj=[allv^(1<<i) for i in range(n)]
 for a,b in edges:
  i,j=pos[a],pos[b];adj[i]&=~(1<<j);adj[j]&=~(1<<i)
 def rec(R,P,X):
  if not(P|X):
   yield R;return
  U=P|X;pivot=-1;score=-1
  while U:
   bit=U&-U;U^=bit;u=bit.bit_length()-1;s=(P&adj[u]).bit_count()
   if s>score:pivot=u;score=s
  todo=P&~adj[pivot]
  while todo:
   bit=todo&-todo;todo^=bit;i=bit.bit_length()-1
   yield from rec(R|bit,P&adj[i],X&adj[i])
   P^=bit;X|=bit
 yield from rec(0,allv,0)

def cover_witness(target,edges,cov,bound):
 if not target:return []
 bymask={cov[e]&target:e for e in edges if cov[e]&target}
 if reduce(operator.or_,bymask,0)!=target:return None
 t=target;chosen=[]
 while t and len(chosen)<bound:
  m=max(bymask,key=lambda m:(m&t).bit_count())
  if not m&t:break
  chosen.append(bymask[m]);t&=~m
 if not t:return chosen
 masks=sorted(bymask,key=int.bit_count,reverse=True)
 kept=[]
 for m in masks:
  if not any(m&k==m for k in kept):kept.append(m)
 masks=kept
 bits=[1<<i for i in range(target.bit_length()) if target>>i&1]
 bybit={b:[m for m in masks if m&b] for b in bits}
 @lru_cache(None)
 def rec(t,k):
  if not t:return ()
  if k<=0:return None
  if max((m&t).bit_count() for m in masks)*k<t.bit_count():return None
  b=min((b for b in bits if b&t),key=lambda b:len(bybit[b]))
  for m in sorted(bybit[b],key=lambda m:(m&t).bit_count(),reverse=True):
   ans=rec(t&~m,k-1)
   if ans is not None:return (bymask[m],)+ans
  return None
 return rec(target,bound)

def fano_patterns(d):
 base=[tuple(sorted((i-1,j-1,(i^j)-1))) for i in range(1,8) for j in range(i+1,8) if i^j>j]
 return set(tuple(sorted(sum(1<<p[i] for i in e)for e in base))for p in permutations(range(d),7))

def search(d,bound):
 full=(1<<d)-1
 cuts=[x for x in range(1,full) if x&1]
 cov={e:sum(1<<j for j,x in enumerate(cuts) if e&x==e or e&(full^x)==e) for e in range(1,full) if e.bit_count()>=2}
 target=(1<<len(cuts))-1
 parts=list(partitions3(d));print('partitions',len(parts))
 assert len(parts)=={7:301,8:966}[d]
 Fanos=fano_patterns(d)
 hist=Counter();n_graphs=n_families=0
 start=time.time()
 for B in canonical_bipartite(d):
  n_graphs+=1
  clauses=[];forced=set()
  for P in parts:
   if any(e&x==e for e in B for x in P):continue
   C=tuple(x for x in P if x.bit_count()>=3)
   assert 1<=len(C)<=2
   if len(C)==1:forced.add(C[0])
   else:clauses.append(C)
  forced=sorted(forced,key=int.bit_count);minimal=[]
  for e in forced:
   if not any(f&e==f for f in minimal):minimal.append(e)
  forced=minimal
  clauses=[C for C in clauses if not any(f&x==f for f in forced for x in C)]
  vertices=sorted(set(x for C in clauses for x in C))
  forest=spanforest(d,B);remain=target&~reduce(operator.or_,[cov[e]for e in forest],0)
  assert remain==target&~reduce(operator.or_,[cov[e]for e in B],0)
  w=cover_witness(remain,forced,cov,bound-len(forest))
  if w is not None:
   H=list(forest)+list(w)
   assert len(H)<=bound and reduce(operator.or_,[cov[e]for e in H],0)==target
   hist['forced_only']+=1
   continue
  for A in max_independent_sets(vertices,clauses):
   n_families+=1
   H=set(forced)|{v for i,v in enumerate(vertices) if not A>>i&1}
   fano=next((f for f in Fanos if all(e in H for e in f)),None)
   if fano is not None:
    assert len(fano)<=bound and reduce(operator.or_,[cov[e]for e in fano],0)==target
    hist['Fano']+=1;continue
   w=cover_witness(remain,H,cov,bound-len(forest))
   if w is not None:
    H0=list(forest)+list(w)
    assert len(H0)<=bound and reduce(operator.or_,[cov[e]for e in H0],0)==target
    hist['forest+cover']+=1;continue
   w=cover_witness(target,list(B)+list(H),cov,bound)
   if w is not None:
    assert len(w)<=bound and reduce(operator.or_,[cov[e]for e in w],0)==target
    hist['full cover']+=1;continue
   raise AssertionError(('uncovered candidate',B,sorted(H)))
 print('FINAL',d,bound,'graphs',n_graphs,'families',n_families,'hist',hist,'secs',time.time()-start)
 assert (n_graphs,n_families)=={7:(100,0),8:(437,58063)}[d]

def check_special8():
 d=8;full=(1<<d)-1;A=7
 H=[e for e in subsets(d,3)if (e&A).bit_count()<=1]+[A|(1<<i)for i in range(3,8)]
 assert len(H)==45
 cuts=[x for x in range(1,full)if x&1]
 cov={e:sum(1<<j for j,x in enumerate(cuts)if e&x==e or e&(full^x)==e)for e in H}
 target=(1<<len(cuts))-1
 assert all(any(e&x==e for e in H for x in P)for P in partitions3(d))
 assert cover_witness(target,H,cov,8) is None
 w=cover_witness(target,H,cov,9)
 assert len(w)==9 and reduce(operator.or_,[cov[e]for e in w],0)==target
 pin=[25,97,42,82,76,52,135,152,224]
 assert all(e in H for e in pin) and reduce(operator.or_,[cov[e]for e in pin],0)==target
 digits=[]
 for T in subsets(5,3):digits.extend([T<<3]*4)
 for T in subsets(5,4):digits.extend([T<<3]*3)
 for T in subsets(5,3):
  for i in range(3):digits.extend([(T<<3)|(1<<i)]*3)
 assert len(digits)==145
 assert all(sum(e&x==e or e&(full^x)==e for x in digits)==19 for e in H)
 print('Special 8: non-3-colorable, min 2-obstruction 9, witness',list(w),'145 digits, all 45 edges monochromatic 19 times')

if __name__=='__main__':
 search(7,7);search(8,9);check_special8()
