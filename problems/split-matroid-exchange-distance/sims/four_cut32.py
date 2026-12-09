#!/usr/bin/env python3
"""Exhaustive four-row defect-two profiles; positive DAG witness search and independent literal replay.
Run in chunks via --start/--stop; --jobs controls parallelism. No negative search is a proof.
"""
from itertools import product, permutations, combinations
from collections import Counter,deque
from time import monotonic
from hashlib import sha256
import json,sys
N=4
EDGES=[(i,j) for i in range(N) for j in range(N) if i!=j]
IDX={ij:i for i,ij in enumerate(EDGES)}
P=[tuple(IDX[p[i],p[j]] for i,j in EDGES) for p in permutations(range(N))]
ROW=[tuple(IDX[i,j] for j in range(N) if i!=j) for i in range(N)]
COL=[tuple(IDX[j,i] for j in range(N) if i!=j) for i in range(N)]
PAIR=[(IDX[i,j],IDX[j,i]) for i,j in combinations(range(N),2)]
TRIP=[tuple(IDX[i,j] for i,j in EDGES if i!=x and j!=x) for x in range(N)]
ROW_TYPES=[a for a in product(range(3),repeat=3) if sum(a)<=3]
def mats():
 for rr in product(ROW_TYPES,repeat=N):
  m=sum(rr,())
  if sum(m)!=10:continue
  if any(sum(m[i] for i in col)>3 for col in COL):continue
  if any(m[i]+m[j]>3 for i,j in PAIR):continue
  if any(sum(m[i] for i in t)>6 for t in TRIP):continue
  if any(tuple(m[i] for i in p)<m for p in P):continue
  yield m

def bits(x):
 while x:
  a=x&-x;yield a;x-=a

def steps(S,F):
 for i,j in combinations(range(N),2):
  for a in bits(S[i]&~S[j]):
   for b in bits(S[j]&~S[i]):
    x,y=S[i]^a^b,S[j]^a^b
    if x in F or y in F:continue
    z=list(S);z[i]=x;z[j]=y;yield tuple(z)

def gain(S,Y):return sum((a&b).bit_count() for a,b in zip(S,Y))
def goal(S,Y,d):
 fixed=sum(a==b for a,b in zip(S,Y))
 return fixed and d<=3*fixed or gain(S,Y)>=d+3

def heuristic(X,Y,F,depth=6,beam=1000):
 # Beam search is only a witness finder, never used to conclude impossibility.
 front=[X];parent={X:None}
 for d in range(1,depth+1):
  nxt=[]
  for S in front:
   for T in steps(S,F):
    if T in parent:continue
    parent[T]=S
    if goal(T,Y,d):
     path=[]
     while parent[T] is not None:path.append(T);T=parent[T]
     return path[::-1]
    nxt.append(T)
  if not nxt:return None
  nxt.sort(key=lambda t:(gain(t,Y),sum((a&b).bit_count()**2 for a,b in zip(t,Y))),reverse=True)
  front=nxt[:beam]
 return None

def replay(X,Y,nodes):
 def lit(x):return frozenset(i for i in range(x.bit_length()) if x>>i&1)
 def rs(s):return tuple(lit(x) for x in s)
 K=set(rs(X)+rs(Y))
 for j,(fm,rev,path,children) in enumerate(nodes):
  F=set(map(lit,fm));assert len(F)==len(fm) and not(F&K)
  assert all(len(f)==3 for f in F) and all(len(f&g)<2 for f,g in combinations(F,2))
  S,T=rs(Y if rev else X),rs(X if rev else Y);V=set()
  for stm in path:
   Z=rs(stm);assert all(len(r)==3 for r in Z) and not(set(Z)&F)
   ch=[i for i in range(N) if S[i]!=Z[i]];assert len(ch)==2
   i,k=ch;a,b=S[i]-Z[i],S[k]-Z[k]
   assert len(a)==len(b)==1 and Z[i]-S[i]==b and Z[k]-S[k]==a
   V.update(Z);S=Z
  fixed=sum(a==b for a,b in zip(S,T));g=sum(len(a&b) for a,b in zip(S,T))
  assert fixed and len(path)<=3*fixed or g>=len(path)+3
  U={t for t in V-K-F if all(len(t&f)<2 for f in F)}
  c=dict(children);assert len(c)==len(children) and set(map(lit,c))==U
  for t,k in children:assert 0<=k<j and set(map(lit,nodes[k][0]))<=F|{lit(t)}
 assert nodes[-1][0]==()

PERMS=list(permutations(range(4)))
# local support normalization for equality-pattern deduplication.
PMASK=[tuple(sum(1<<p[i] for i in range(4) if (m>>i)&1) for m in range(16)) for p in PERMS]
def signature(X,Y):
 u=0
 for r in X+Y:u|=r
 arr=[]
 for b in bits(u):
  x=sum(1<<i for i in range(4) if X[i]&b);y=sum(1<<i for i in range(4) if Y[i]&b)
  arr.append((x,y))
 return min(tuple(sorted((p[x],p[y]) for x,y in arr)) for p in PMASK)
def subcut_ok(X,Y):
 if any(x&y for x,y in zip(X,Y)):return False
 if any(x==y for x in X for y in Y):return False
 for i,j in combinations(range(4),2):
  if (X[i]&Y[j]).bit_count()+(X[j]&Y[i]).bit_count()>3:return False
 for I in combinations(range(4),3):
  a=Counter(b for i in I for b in bits(X[i]));c=Counter(b for i in I for b in bits(Y[i]))
  if sum((a&c).values())>6:return False
 return True

def merges(edges):
 def rec(rem,groups):
  if not rem:
   yield tuple(sorted(groups));return
  a=rem[0];rest=rem[1:];i,j=edges[a]
  yield from rec(rest,groups+[(1<<i,1<<j)])
  used=set()
  for b in rest:
   k,l=edges[b]
   if len({i,j,k,l})!=4 or (k,l) in used:continue
   used.add((k,l))
   yield from rec(tuple(z for z in rest if z!=b),groups+[((1<<i)|(1<<k),(1<<j)|(1<<l))])
 yield from rec(tuple(range(len(edges))),[])

def check_subcuts(X,Y):
 # Can be used on partial rows: each common occurrence only grows as fillers are inserted.
 for i,j in combinations(range(4),2):
  if (X[i]&Y[j]).bit_count()+(X[j]&Y[i]).bit_count()>3:return False
 for I in combinations(range(4),3):
  a=Counter(b for i in I for b in bits(X[i]));c=Counter(b for i in I for b in bits(Y[i]))
  if sum((a&c).values())>6:return False
 return True

def profiles():
 seen=set();mergedseen=set()
 for m in mats():
  edges=[ij for ij,v in zip(EDGES,m) for _ in range(v)]
  assert len(edges)==10
  for groups in merges(edges):
   X=[0]*4;Y=[0]*4
   for lab,(p,q) in enumerate(groups):
    for i in range(4):
     if p>>i&1:X[i]|=1<<lab
     if q>>i&1:Y[i]|=1<<lab
   key=signature(tuple(X),tuple(Y))
   if key in mergedseen:continue
   mergedseen.add(key)
   if not check_subcuts(X,Y):continue
   lab=len(groups);slots=[(0,i) for i in range(4) for _ in range(3-X[i].bit_count())]+[(1,i) for i in range(4) for _ in range(3-Y[i].bit_count())]
   assert len(slots)==4
   initX=X.copy();initY=Y.copy()
   def rec(j,lab,srcused):
    if j==4:
     if not subcut_ok(X,Y):return
     cx=Counter(b for r in X for b in bits(r));cy=Counter(b for r in Y for b in bits(r))
     assert sum((cx&cy).values())==10
     key=signature(tuple(X),tuple(Y))
     if key not in seen:
      seen.add(key);yield tuple(X),tuple(Y)
     return
    t,i=slots[j];a,b=(Y,X) if t else (X,Y)
    for v in range(lab+1):
     bit=1<<v
     if bit&(a[i]|b[i]):continue
     if t and bit&srcused:continue
     if j and slots[j-1]==slots[j]:
      prev=(a[i]&~(initY if t else initX)[i]).bit_length()-1
      if v<prev:continue
     a[i]|=bit
     # Partial subcut check is exact necessary but relatively expensive; check at final.
     yield from rec(j+1,max(lab,v+1),srcused if t else srcused|bit)
     a[i]^=bit
   yield from rec(0,lab,0)

def direct(X,Y,F):
 for i in range(N):
  U=0
  for r in X:U|=r
  if Y[i]&~U:continue
  for aa in permutations(tuple(bits(X[i]&~Y[i]))):
   for bb in permutations(tuple(bits(Y[i]&~X[i]))):
    def rec(S,k,path):
     if k==len(aa):return path if S[i]==Y[i] else None
     a,b=aa[k],bb[k]
     if not(S[i]&a) or S[i]&b:return None
     x=S[i]^a^b
     if x in F:return None
     for j in range(N):
      if j==i or not(S[j]&b) or S[j]&a:continue
      y=S[j]^a^b
      if y in F:continue
      T=list(S);T[i]=x;T[j]=y;T=tuple(T)
      p=rec(T,k+1,path+[T])
      if p is not None:return p
     return None
    p=rec(X,0,[])
    if p is not None:return p
 return None

def cert(X,Y):
 K=set(X+Y);memo={};nodes=[]
 def rec(F):
  if F in memo:return memo[F]
  path=direct(X,Y,F);rev=False
  if path is None:path=direct(Y,X,F);rev=True
  if path is None:path=heuristic(X,Y,F,6,200);rev=False
  if path is None:path=heuristic(Y,X,F,6,200);rev=True
  if path is None:path=heuristic(X,Y,F,9,2000);rev=False
  if path is None:path=heuristic(Y,X,F,9,2000);rev=True
  if path is None:raise RuntimeError(('no witness',X,Y,sorted(F)))
  U=set(t for s in path for t in s)-K-F
  U={t for t in U if all((t&f).bit_count()<2 for f in F)}
  children=[]
  for t in sorted(U):children.append((t,rec(F|{t})))
  j=len(nodes);nodes.append((tuple(sorted(F)),rev,path,children));memo[F]=j;return j
 assert rec(frozenset())==len(nodes)-1
 return nodes

def worker(item):
 i,(X,Y)=item
 try:
  ns=cert(X,Y);replay(X,Y,ns)
  s=json.dumps((X,Y,ns),separators=(',',':')).encode()
  return i,len(ns),sha256(s).hexdigest(),None
 except RuntimeError as e:return i,0,'',str(e)

if __name__=='__main__':
 import argparse,multiprocessing
 ap=argparse.ArgumentParser();ap.add_argument('--jobs',type=int,default=1);ap.add_argument('--count',action='store_true');ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=1000000);a=ap.parse_args()
 start=monotonic();ps=list(profiles());print('profiles',len(ps),'generation',monotonic()-start,flush=True)
 if a.count:sys.exit(0)
 items=list(enumerate(ps))[a.start:a.stop];h=sha256();cnt=0;bad=[];tot=0
 with multiprocessing.Pool(a.jobs) as pool:
  for i,n,d,e in pool.imap(worker,items,chunksize=1):
   if e is not None:
    print(i,'BAD',e,flush=True);bad.append(i)
   else:
    tot+=n;cnt+=1;h.update(d.encode());h.update(b'\n')
   if (i+1)%100==0:print('at',i,'PASS',cnt,'nodes',tot,'bad',len(bad),'time',round(monotonic()-start,1),flush=True)
 print('total',cnt,'nodes',tot,'bad',bad,'digest',h.hexdigest(),flush=True)
