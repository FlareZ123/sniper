#!/usr/bin/env python3
"""Exact identity-pair palette capacity, 40 local views. Standard library only."""
from itertools import permutations, combinations, product
from collections import defaultdict, Counter
P=list(permutations(range(5),2)); T=list(permutations(range(5),3)); S=list(permutations(range(5)))
PI={p:i for i,p in enumerate(P)}; TI={t:i for i,t in enumerate(T)}
V=[(PI[s[:2]],40+TI[s[:3]],40+TI[s[1:4]],40+TI[s[2:]],20+PI[s[3:]]) for s in S]
O=[[i for i,v in enumerate(V) if j in v] for j in range(100)]
CONFLICT=sorted({(a,b) for ss in O for a,b in combinations(ss,2)})

import argparse
from pathlib import Path
from functools import lru_cache

@lru_cache(None)
def types(n):return [(a,b,n-a-b) for a in range(n+1) for b in range(n-a+1)]

class CNF:
 def __init__(self):self.n=0;self.cl=[];self.cache={};self.tcache={};self.eqcache={};self.subcache={};self.true=self.var();self.add(self.true)
 def var(self):self.n+=1;return self.n
 def add(self,*l):
  # Remove known true/false literals and repetitions, but preserve empty clauses.
  if self.true in l:return
  s=set(l);s.discard(-self.true)
  if any(-x in s for x in s):return
  self.cl.append(tuple(sorted(s,key=lambda x:(abs(x),x<0))))
 def one(self,n):
  q=[self.var() for i in range(n)];self.add(*q)
  for a,b in combinations(q,2):self.add(-a,-b)
  return q
 def equiv(self,a,b):self.add(-a,b);self.add(a,-b)
 def and_(self,ls):
  s=tuple(sorted(set(ls)))
  if self.true in s:s=tuple(x for x in s if x!=self.true)
  if -self.true in s or any(-x in s for x in s):return -self.true
  if not s:return self.true
  if len(s)==1:return s[0]
  if s in self.subcache:return self.subcache[s]
  q=self.var();self.subcache[s]=q
  for x in s:self.add(-q,x)
  self.add(q,*(-x for x in s));return q
 def threshold(self,vs,c,k):
  vs=tuple(sorted(vs));n=len(vs)
  if k<=0:return self.true
  if k>n:return -self.true
  if n==1:return self.X[vs[0]][c]
  key=(vs,c,k)
  if key in self.tcache:return self.tcache[key]
  z=self.var();self.tcache[key]=z
  # z <=> at least k selected color indicators; exact in both directions.
  for sub in combinations(vs,k):self.add(z,*(-self.X[v][c] for v in sub))
  for sub in combinations(vs,n-k+1):self.add(-z,*(self.X[v][c] for v in sub))
  return z
 def hist(self,vs):
  vs=tuple(sorted(vs))
  if vs in self.cache:return self.cache[vs]
  n=len(vs)
  hs={}
  for h in types(n):
   # For each of all three colors use lower and upper thresholds. Both
   # directions are encoded; adding the third channel strengthens propagation.
   ls=[]
   for c,k in enumerate(h):ls.extend([self.threshold(vs,c,k),-self.threshold(vs,c,k+1)])
   hs[h]=self.and_(ls)
  # Exactly one follows logically, but explicit ALO helps conflict propagation.
  self.add(*hs.values());self.cache[vs]=hs
  return hs
 def write(self,path):
  # Deduplicate clauses without changing the model.
  self.cl=list(dict.fromkeys(self.cl))
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cl)

OWNER=[p[0] for p in P]+[p[1] for p in P]+[t[1] for t in T]
I=[[v for v in range(100) if OWNER[v]==i] for i in range(5)]
W=I[3]+I[4]
PAIR=[[tuple(w for w in V[s] if OWNER[w] in (3,4)) for s in O[v]] for v in I[0]]
assert all(len(p)==6 and len(set(tuple(sorted(e)) for e in p))==6 and all(len(e)==2 for e in p) for p in PAIR)
def build(k):
 assert 0<=k<=20
 q=CNF();q.cl.append((q.true,));q.X={v:q.one(3) for v in W};g=[q.var() for v in I[0]]
 for z,es in zip(g,PAIR):
  H=[q.hist(e) for e in es]
  for a,b in combinations(H,2):
   for h in a:q.add(-z,-a[h],-b[h])
  # If good, every pair type occurs (implied, but strengthens propagation).
  for h in H[0]:q.add(-z,*(a[h] for a in H))
 if k:
  # At most 20-k bad classes. Every (21-k)-set contains a good class.
  for sub in combinations(g,21-k):q.add(*sub)
 # Global color symmetry: first occurring color 0, then 1, then 2.
 for i,v in enumerate(W):
  for c in (1,2):q.add(-q.X[v][c],*(q.X[w][c-1] for w in W[:i]))
 return q,g

def verify(word):
 assert len(word)==40 and all(c in '012' for c in word)
 d=dict(zip(W,map(int,word)));good=[v for v,es in zip(I[0],PAIR) if len({tuple(sorted(d[w] for w in e)) for e in es})==6]
 print('word',word,'good',len(good),good,'bad',[v for v in I[0] if v not in good],flush=True);return len(good)

def build_binary(k):
 q=CNF();q.cl.append((q.true,));X={v:q.var() for v in W};g=[q.var() for v in I[0]]
 for z,es in zip(g,PAIR):
  # 11 exactly once, 00 exactly three, 10 exactly twice follows.
  b=[q.and_([X[a],X[c]]) for a,c in es];d=[q.and_([-X[a],-X[c]]) for a,c in es]
  q.add(-z,*b)
  for a,c in combinations(b,2):q.add(-z,-a,-c)
  for ss in combinations(d,4):q.add(-z,*ss)
  for ss in combinations(d,4):q.add(-z,*(-v for v in ss))
 for ss in combinations(g,21-k):q.add(*ss)
 return q,X

def verify_binary(word):
 assert len(word)==40 and all(c in '01' for c in word)
 d=dict(zip(W,map(int,word)));good=[v for v,es in zip(I[0],PAIR) if sorted(d[a]+d[b] for a,b in es)==[0,0,0,1,1,2]]
 print('binary word',word,'good',len(good),good,flush=True);return len(good)

def main():
 p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('cnf');p.add_argument('--binary',action='store_true');p.add_argument('--model');a=p.parse_args()
 if a.binary:q,X=build_binary(a.k)
 else:q,g=build(a.k)
 q.write(a.cnf);print(a.k,q.n,len(q.cl),flush=True)
 if a.model:
  vals={int(x) for line in Path(a.model).read_text().splitlines() if line.startswith('v ') for x in line.split()[1:] if int(x)>0}
  if a.binary:assert verify_binary(''.join(str(int(X[v] in vals)) for v in W))>=a.k
  else:assert verify(''.join(str(next(c for c in range(3) if q.X[v][c] in vals)) for v in W))>=a.k
if __name__=='__main__':main()
