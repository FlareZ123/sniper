#!/usr/bin/env python3
"""Independent RCO certificate checker: symbolic boxes and maximal corners.
No imports from the author verifier. Variables are nonnegative extra run lengths.
The strategy file is merely a proposed witness. All inequalities are checked coefficientwise; no solver is used.
"""
import hashlib, itertools as it, json, sys
from functools import lru_cache as memo
from pathlib import Path

def runs(w):
 return [(a,len(list(g))) for a,g in it.groupby(w)]
def contains(w,s):
 j=0
 for a in w:
  if j<len(s) and a==s[j]:j+=1
 return j==len(s)
def wordtype(w):
 return ''.join(a*min(3,n) for a,n in runs(w)) if '21' in w else '0'
def canon(w):return w if '21' in w else '0'*len(w)
def types():
 # independently enumerate both starting letters and each of 3 capped lengths
 for k in range(2,9):
  for start in range(2):
   for lengths in it.product((1,2,3),repeat=k):
    w=''.join(str(1+(start+j)%2)*n for j,n in enumerate(lengths))
    if '21' in w and not any(contains(w,f) for f in ('222111','221211')):yield w

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def const(a):return a[0]
def dom(a,b):return all(x>=y for x,y in zip(a,b))
def bdom(a,b):return all(dom(x,y) for x,y in zip(a,b))
def strictdom(a,b):return a[0]>b[0] and dom(a,b)

class Checker:
 def __init__(self,w,cert):
  self.w=w;self.cert=cert;self.rs=runs(w);self.k=sum(n==3 for a,n in self.rs)
  self.zero=(0,)*(self.k+1);self.base=(0,)*len(self.rs)
  self.eqcases=self.corners=0
  self.shapes=['I']+[''.join(str(1+(start+j)%2) for j in range(k)) for k in range(2,len(self.rs)+1) for start in range(2)]
  self.shapes=[s for s in self.shapes if s=='I' or '21' in s]
 def linear(self,i,n):
  v=[n]+[0]*self.k
  if self.rs[i][1]==3:v[1+sum(l==3 for _,l in self.rs[:i])]=1
  return tuple(v)
 @memo(None)
 def norm(self,d):
  z=[]
  for i,((a,l),q) in enumerate(zip(self.rs,d)):
   assert 0<=q<=l
   if l==q:
    assert l<3 # at most two deletions
    continue
   v=self.linear(i,l-q)
   if z and z[-1][0]==a:z[-1]=(a,add(z[-1][1],v))
   else:z.append((a,v))
  return tuple(z)
 @memo(None)
 def literal(self,d,extras=()):
  return ''.join(a*(l-q+(extras[sum(n==3 for _,n in self.rs[:i])] if extras and l==3 else 0)) for i,((a,l),q) in enumerate(zip(self.rs,d)))
 @memo(None)
 def children(self,d,raw=False):
  out=[];seen=set()
  for i,((a,l),q) in enumerate(zip(self.rs,d)):
   if q==l:continue
   v=list(d);v[i]+=1;v=tuple(v);cw=canon(self.literal(v))
   if raw or cw not in seen:out.append(v)
   seen.add(cw)
  return tuple(out)
 def symbolic_equal(self,u,v):
  x=self.norm(u);y=self.norm(v)
  sx=''.join(a for a,_ in x);sy=''.join(a for a,_ in y)
  if '21' not in sx and '21' not in sy:return True # same rank
  if sx!=sy:return False
  if x==y:return True
  if any(strictdom(a,b) or strictdom(b,a) for (_,a),(_,b) in zip(x,y)):return False
  raise AssertionError(('undecided equality',self.w,u,v,x,y))
 def equality(self):
  raw1=self.children(self.base,True)
  raw2=sorted(set(z for d in raw1 for z in self.children(d,True)))
  for raw in (raw1,raw2):
   for u,v in it.combinations(raw,2):
    f=self.symbolic_equal(u,v);self.eqcases+=1
    at0=canon(self.literal(u))==canon(self.literal(v))
    assert f==at0,('equality',self.w,u,v,f,at0)
 @memo(None)
 def boxes(self,d,s):
  norm=self.norm(d);N=len(norm);ans=[]
  if s=='I':
   for j in range(N+1):
    a=self.zero
    for i,(l,v) in enumerate(norm):
     if (l=='1' and i<j) or (l=='2' and i>=j):a=add(a,v)
    if a[0]>0:ans.append((a,))
  else:
   # Each lower run selects a span from first matching upper run to last.
   # Distinct lower runs use disjoint, ordered spans; unused runs need no assignment.
   def rec(j,start,prev):
    if j==len(s):ans.append(prev);return
    for lo in range(start,N):
     if norm[lo][0]!=s[j]:continue
     a=self.zero
     for hi in range(lo,N):
      if norm[hi][0]!=s[j]:continue
      a=add(a,norm[hi][1]);rec(j+1,hi+1,prev+(a,))
   rec(0,0,())
  # Remove only boxes universally dominated by another box.
  ans=tuple(dict.fromkeys(ans));return tuple(a for a in ans if not any(a!=b and bdom(b,a) for b in ans))
 def check_edge(self,cs,child,i,E):
  A=cs[i];earlier=[cs[j] for j in range(len(cs)) if E>>j&1]
  # Common rank-2 patterns, independent exhaustive deletion vectors.
  earlier_down={canon(self.literal(z)) for u in earlier for z in self.children(u,True)}
  Z=[z for z in child[i] if canon(self.literal(z)) in earlier_down]
  mask=sum(1<<j for j,z in enumerate(child[i]) if z in Z)
  # One deletion: all possible child types attained by each capped variable 0/1.
  for ex in it.product((0,1),repeat=self.k):
   w=self.literal(A,ex);t=wordtype(w)
   if t=='0':continue
   assert t in self.cert and str(mask) in self.cert[t],('missing transition',self.w,i,E,t,mask)
   # Check that canonical order in the child is consistent with the parent indices.
   a=[canon(self.literal(z,ex)) for z in child[i]]
   b=list(dict.fromkeys(canon(w[:j]+w[j+1:]) for j in range(len(w))))
   assert a==b,('child order',self.w,A,ex,a,b)
  if not E:return
  for s in self.shapes:
   B=self.boxes(A,s)
   if not B:continue
   W=tuple(dict.fromkeys(w for z in Z for w in self.boxes(z,s)))
   W=tuple(a for a in W if not any(a!=b and bdom(b,a) for b in W))
   for u in earlier:
    for x,y in it.product(B,self.boxes(u,s)):
     self.corners+=1
     # Pointwise min(x,y) is covered iff some witness corner dominates it.
     assert any(all(dom(z,a) or dom(z,b) for a,b,z in zip(x,y,w)) for w in W),('R2',self.w,i,E,s,x,y,W)
 def run(self):
  self.equality();cs=self.children(self.base);child=[self.children(d) for d in cs]
  assert '0' in self.cert[self.w]
  edges=set()
  for r,p in self.cert[self.w].items():
   R=int(r);assert str(R)==r and 0<=R<1<<len(cs)
   assert sorted(p)==list(range(len(cs))),('not permutation',self.w,r,p)
   E=0
   for i in p:
    assert not(R&~E) or (R>>i&1),('required first',self.w,r,p)
    edges.add((i,E));E|=1<<i
  for i,E in sorted(edges):self.check_edge(cs,child,i,E)
  # Clear per-instance memo caches to keep bounded memory.
  for f in (self.norm,self.literal,self.children,self.boxes):f.cache_clear()
  return (len(self.cert[self.w]),sum(E!=0 for i,E in edges),self.eqcases,self.corners)

def main():
 p=Path(sys.argv[1] if len(sys.argv)>1 else 'smith-certificate.json');data=p.read_bytes();cert=json.loads(data)
 print('certificate sha256',hashlib.sha256(data).hexdigest(),flush=True)
 ts=set(types());assert set(cert)==ts and len(ts)==1376
 sums=[0]*4
 for j,w in enumerate(sorted(ts,key=lambda w:(len(w),w)),1):
  sums=[a+b for a,b in zip(sums,Checker(w,cert).run())]
  if j%100==0:print(j,*sums,flush=True)
 print('PASS types states nonempty_edges equality_pairs coefficientwise_box_intersections')
 print(len(ts),*sums,flush=True)
if __name__=='__main__':main()
