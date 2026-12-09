#!/usr/bin/env python3
"""Max-multiplicity-two sparse paving: discrepancy-two local correction or lock.
Exhaustive normalized profiles, adaptive forbidden-packing certificate, independent set replay.
Run without options using Python 3.10+; assert statements must be enabled.
"""
from itertools import combinations
from collections import Counter
import time,json,hashlib

def mask(xs):return sum(1<<x for x in set(xs))
def bits(x):
    while x:
        y=x&-x;yield y;x^=y

def elems(x):return tuple(y.bit_length()-1 for y in bits(x))
def known_basis(K,F,t):return t in K or (t not in F and any((t&f).bit_count()>=2 for f in F))

def find(rows,B,K,F,budget=3,guaranteed=False):
 n=len(rows);memo={}
 def go(S,b):
  w=(B&~S[0]).bit_count()
  if not w:return ()
  if w>b or memo.get(S,-1)>=b:return None
  memo[S]=b
  opts=[]
  for i,j in combinations(range(n),2):
   if i and w==b:continue
   u,v=S[i],S[j]
   for x in bits(u&~v):
    for y in bits(v&~u):
     U,V=u^x^y,v^x^y
     if U in F or V in F:continue
     nw=(B&~(U if i==0 else S[0])).bit_count()
     if nw>b-1:continue
     uncertainty=int(not known_basis(K,F,U))+int(not known_basis(K,F,V))
     if guaranteed and uncertainty:continue
     opts.append((nw,uncertainty,i,j,x,y,U,V))
  for _,_,i,j,x,y,U,V in sorted(opts):
   Z=list(S);Z[i]=U;Z[j]=V
   p=go(tuple(Z),b-1)
   if p is not None:return ((i,j,x.bit_length()-1,y.bit_length()-1),)+p
  return None
 return go(rows,budget)

A=mask((0,1,2));B=mask((0,3,4))

def fill(oldcounts,n,nextlabel,forbid=()):
 pool=[x for x in range(nextlabel) if oldcounts[x]<2 and x not in forbid]
 for k in range(n+1):
  for old in combinations(pool,k):
   new=tuple(range(nextlabel,nextlabel+n-k));z=old+new
   yield z,nextlabel+len(new)

def joint():
 for z in (0,1,2,5):
  D=(3,4,z);C=Counter((0,1,2,*D));N=6 if z==5 else 5
  for h,_ in fill(C,3,N):
   rows=(A,mask(D),mask(h));yield 'joint',rows

def separate():
 C=Counter((0,1,2,3,4)) # reserve desired slots
 for p,n in fill(C,2,5,(3,4)):
  C.update(p)
  for q,m in fill(C,2,n,(3,4)):
   rows=(A,mask((3,*p)),mask((4,*q)))
   yield rows,m,C+Counter(q)
  C.subtract(p)

def gen(buffer=False):
 for x in joint():yield x
 for rows,m,C in separate():
  if not buffer:yield 'separate',rows
  else:
   for h,_ in fill(C,3,m):
    if 3 in h and 4 in h:continue
    yield 'separate-buffer',(*rows,mask(h))

def lock(rows):
 if len(rows)!=4:return None
 for x,y in ((1,2),(2,1)):
  d,e=rows[1],rows[2]
  if not d&1<<x or not e&1<<y:continue
  zz=d&e
  if zz.bit_count()!=1:continue
  z=elems(zz)[0]
  if z<5:continue
  if d!=mask((3,x,z)) or e!=mask((4,y,z)):continue
  if rows[3]&mask((3,4)):continue
  return (frozenset((mask((x,y,z)),)),)
 return None

def cert(rows,B,K,L=None):
 nodes=[];memo={}
 def rec(F):
  if F in memo:return memo[F]
  if L is not None and any(l<=F for l in L):
   memo[F]=len(nodes);nodes.append((tuple(sorted(F)),None,[]));return memo[F]
  P=find(rows,B,K,F,guaranteed=True)
  if P is None:P=find(rows,B,K,F)
  if P is None:raise ValueError(('no path',tuple(elems(r) for r in rows),elems(B),[elems(f) for f in sorted(F)]))
  S=list(rows);uncertain=set()
  for i,j,x,y in P:
   a,b=1<<x,1<<y
   assert i!=j and a&S[i] and not a&S[j] and b&S[j] and not b&S[i]
   S[i]^=a|b;S[j]^=a|b
   for t in (S[i],S[j]):
    assert t not in F
    if not known_basis(K,F,t):uncertain.add(t)
  assert S[0]==B and len(P)<=3
  ch=[(t,rec(F|{t})) for t in sorted(uncertain)]
  memo[F]=len(nodes);nodes.append((tuple(sorted(F)),P,ch))
  return memo[F]
 root=rec(frozenset())
 kk={frozenset(elems(t)) for t in K}
 for j,(fs,pp,ch) in enumerate(nodes):
  if pp is None:assert L is not None and any(l<=set(fs) for l in L);continue
  FF={frozenset(elems(f)) for f in fs};S=[set(elems(t)) for t in rows];U=set()
  assert len(pp)<=3
  for i,l,x,y in pp:
   assert i!=l and x in S[i]-S[l] and y in S[l]-S[i]
   S[i].remove(x);S[i].add(y);S[l].remove(y);S[l].add(x)
   for r in (S[i],S[l]):
    t=frozenset(r);assert len(t)==3 and t not in FF
    if t not in kk and all(len(t&f)<2 for f in FF):U.add(mask(t))
  assert mask(S[0])==B
  assert all(any(t==a and h<j and set(nodes[h][0])<=set(fs)|{t} for a,h in ch) for t in U)
 assert not nodes[root][0]
 return nodes,root

if __name__=='__main__':
 c=Counter();N=Counter();L=Counter();dg=hashlib.sha256();start=time.time()
 for kind,rows in gen(True):
  if kind=='joint':
   d,h=rows[1:];z=next(x for x in elems(d) if x not in (3,4))
   if z==0:continue
   if z in (1,2):
    if h&(1<<(3-z)):continue
   else:
    if h&1<<z and h&(2|4):continue
    if not h&1<<z and h&(2|4)==(2|4):continue
   l=None
  else:l=lock(rows)
  try:n,r=cert(rows,B,frozenset((*rows,B)),l)
  except ValueError as e:print('FAIL',kind,e,flush=True);raise
  c[kind]+=1;N[kind]+=len(n);L[kind]+=sum(pp is None for fs,pp,ch in n)
  dg.update((json.dumps((kind,rows,n,r),separators=(',',':'))+'\n').encode())
 rows=tuple(map(mask,((0,1,2),(1,3,5),(2,4,5),(6,7,8))))
 Y=tuple(map(mask,((0,3,4),(1,2,6),(1,5,7),(2,5,8))))
 F=frozenset((mask((1,2,5)),))
 K=frozenset((*rows,*Y))
 assert not K&F and Counter(x for r in rows for x in elems(r))==Counter(x for r in Y for x in elems(r))
 assert find(rows,B,K,F) is None
 assert c=={'joint':45,'separate-buffer':1142} and N=={'joint':412,'separate-buffer':15818} and L=={'joint':0,'separate-buffer':12}
 assert dg.hexdigest()=='4801b6a2a1efb7bb9e47151e0a5f537e122350e74a9210f8027ac9e81a15977e'
 print('PASS',dict(c),'nodes',dict(N),'locks',dict(L),'sha256',dg.hexdigest(),'sec',time.time()-start)
