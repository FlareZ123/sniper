#!/usr/bin/env python3
"""Exact d=8 seven-edge cover / unique exception classification.
Enumeration routines adapted from Agent37; standard library only.
"""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from functools import lru_cache, reduce
import operator,time,sys,json

def canonical_bipartite(d):
 seen=set()
 for a in range(d//2+1):
  b=d-a; rowperm=[]
  for p in permutations(range(a)):
   rowperm.append([sum(1<<p[i] for i in range(a) if v>>i&1) for v in range(1<<a)])
  for cols in combinations_with_replacement(range(1<<a),b):
   if any(tuple(sorted(p[v] for v in cols))<cols for p in rowperm):continue
   E=tuple(sorted((1<<i)|(1<<(a+j)) for j,v in enumerate(cols) for i in range(a) if v>>i&1))
   if E not in seen:seen.add(E);yield E

def partitions3(d):
 mask=(1<<d)-1
 for a in range(1,mask):
  if not a&1:continue
  rem=mask^a
  if rem.bit_count()<2:continue
  bit=rem&-rem;b=(rem-1)&rem
  while b:
   if b&bit:yield (a,b,rem^b)
   b=(b-1)&rem

def max_independent_sets(vertices,edges):
 n=len(vertices);allv=(1<<n)-1;pos={v:i for i,v in enumerate(vertices)}
 adj=[allv^(1<<i) for i in range(n)]
 for a,b in edges:
  i,j=pos[a],pos[b];adj[i]&=~(1<<j);adj[j]&=~(1<<i)
 def rec(R,P,X):
  if not(P|X):yield R;return
  U=P|X;pivot=-1;score=-1
  while U:
   bit=U&-U;U^=bit;u=bit.bit_length()-1;s=(P&adj[u]).bit_count()
   if s>score:pivot=u;score=s
  todo=P&~adj[pivot]
  while todo:
   bit=todo&-todo;todo^=bit;i=bit.bit_length()-1
   yield from rec(R|bit,P&adj[i],X&adj[i]);P^=bit;X|=bit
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
 masks=sorted(bymask,key=int.bit_count,reverse=True);kept=[]
 for m in masks:
  if not any(m&k==m for k in kept):kept.append(m)
 masks=kept;bits=[1<<i for i in range(target.bit_length()) if target>>i&1];bybit={b:[m for m in masks if m&b] for b in bits}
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

def reduce_edges(H):
 out=[]
 for e in sorted(set(H),key=lambda e:(e.bit_count(),e)):
  if not any(f&e==f for f in out):out.append(e)
 return tuple(sorted(out))

def candidates(d=8):
 full=(1<<d)-1;cuts=[x for x in range(1,full)if x&1]
 cov={e:sum(1<<j for j,x in enumerate(cuts)if e&x==e or e&(full^x)==e)for e in range(1,full)if e.bit_count()>=2}
 target=(1<<len(cuts))-1;parts=list(partitions3(d));Fanos=fano_patterns(d);hist=Counter();t=time.time()
 for i,B in enumerate(canonical_bipartite(d)):
  clauses=[];forced=set()
  for P in parts:
   if any(e&x==e for e in B for x in P):continue
   C=tuple(x for x in P if x.bit_count()>=3);assert 1<=len(C)<=2
   if len(C)==1:forced.add(C[0])
   else:clauses.append(C)
  forced=reduce_edges(forced);clauses=[C for C in clauses if not any(f&x==f for f in forced for x in C)];vertices=sorted(set(x for C in clauses for x in C))
  w=cover_witness(target,list(B)+list(forced),cov,7)
  if w is not None:
   assert len(w)<=7 and set(w)<=set(B)|set(forced) and reduce(operator.or_,[cov[e]for e in w],0)==target
   hist['forced7']+=1;continue
  for A in max_independent_sets(vertices,clauses):
   H=reduce_edges(list(B)+list(forced)+[v for j,v in enumerate(vertices)if not A>>j&1]);hist['families']+=1
   f=next((f for f in Fanos if all(e in H for e in f)),None)
   if f is not None:
    assert len(f)==7 and reduce(operator.or_,[cov[e]for e in f],0)==target
    hist['fano']+=1;continue
   w=cover_witness(target,H,cov,7)
   if w is not None:
    assert len(w)<=7 and set(w)<=set(H) and reduce(operator.or_,[cov[e]for e in w],0)==target
    hist['cover7']+=1;continue
   hist['hard']+=1;yield B,H
  if i%50==0:print('at',i,hist,round(time.time()-t,2),file=sys.stderr,flush=True)
 print('FINAL',hist,round(time.time()-t,2),file=sys.stderr,flush=True)
 assert i+1==437
 assert hist==Counter(families=77434,cover7=38946,fano=38432,forced7=420,hard=56)

def special(anchor):
 return tuple(sorted([e for e in range(1,256) if e.bit_count()==3 and (e&anchor).bit_count()<=1]+[anchor|(1<<i)for i in range(8)if not(anchor>>i&1)]))

if __name__=='__main__':
 expected={special(a)for a in range(1,256)if a.bit_count()==3}
 hard=[]
 for B,H in candidates():
  assert not B and H in expected
  hard.append(H)
 assert len(hard)==len(set(hard))==len(expected)==56 and set(hard)==expected
 H=special(7);cuts=[x for x in range(1,255)if x&1]
 def mono(e,x):return e&x==e or e&(255^x)==e
 # All cut weights exact; trivial cut has weight 145.
 def weight(e):return 4 if e.bit_count()==3 and not e&7 else 3
 assert sum(map(weight,H))==145
 assert min(sum(weight(e)for e in H if mono(e,x))for x in cuts)==19
 assert all(any(e&x==e for e in H for x in P)for P in partitions3(8))
 F=fano_patterns(8)
 for e in range(1,256):
  if e.bit_count()==3 and e not in H:
   assert any(set(f)<=set(H)|{e}for f in F)
 print('PASS: all 56 hard cases are precisely the anchor relabelings; cut dual and extra-triple Fano extensions verified')
