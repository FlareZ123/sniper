#!/usr/bin/env python3
"""Exact local universal-list encoding for overlapping robust four-arcs, q=9."""
from p4_c5_direct110 import CNF,Q,views,idx,write,counts
from itertools import product,combinations
from pathlib import Path
import argparse,json

def arcs(mode):
 if mode.startswith('cycles'):
  # e.g. cycles02 assigns cycle 0 to start 0 and cycle 1 to start 2.
  A=[]
  for t,s in enumerate(map(int,mode[6:])):
   p=[8]+[(t+x)%8 for x in [0,-1,1,-2,2,-3,3,-4]]
   A.extend((s,*sorted((p[i],p[(i+1)%9]))) for i in Q)
  return A
 return [(int(s),int(h),int(k)) for s,h,k in (v.split(':') for v in mode.split(','))]

def build(A,n,cut=2,seed=None):
 C=CNF();G={};B={};T={};F={};active=[set() for _ in range(n)]
 for s,h,k in A:
  for j in range(4):active[(s+j)%n].update((h,k))
 def V(k,pos=True):return C.var(k,pos)
 def cl(*x):C.cl(*x)
 def exact(L,k):C.atleast(L,k);C.atleast([-v for v in L],len(L)-k)
 def get(i,h,a,b,c):return G.get((i%n,h,a,b,c),False)
 def fg(i,h,b,c):return get(i,h,b,b,c)
 for i in range(n):
  for h,a,b in product(sorted(active[i]),Q,Q):
   if h in (a,b):continue
   opts=[c for c in Q if c not in (h,a,b)]
   for c in opts:G[i,h,a,b,c]=V(('G',i,h,a,b,c),seed is not None and seed[i][81*h+9*a+b]==c)
   C.one([get(i,h,a,b,c) for c in opts])
 # Universal lists are diagonal guesses, shared across every arc using the same actual endpoint.
 for e,(s,h,k) in enumerate(A):
  D=[x for x in Q if x not in (h,k)]
  for i,right in [(s,False),(s+3,True)]:
   for b in D:
    for u,v in [(h,k),(k,h)]:
     x=fg(i,u,b,v)
     if x:cl(-x)
    for c in D:
     if c==b:continue
     x,y=fg(i,h,b,c),fg(i,k,b,c);cl(-x,-y)
     for a in D:
      if a in (b,c):continue
      z=[get(i,u,b,a,c) if right else get(i,u,a,b,c) for u in (h,k)]
      cl(-x,*z);cl(-y,*z)
   for c in D:exact([fg(i,u,b,c) for u in (h,k) for b in D if b!=c],2)
  for b,c in product(D,D):
   if b!=c:B[e,b,c]=V(('B',e,b,c),False)
  for b in D:
   exact([B[e,b,c] for c in D if c!=b],3);exact([B[e,c,b] for c in D if c!=b],3)
  for side in range(2):
   i=s+1 if side==0 else s+2;j=s if side==0 else s+3
   for a,c in product(D,D):
    ds=[]
    for b in D:
     if b in (a,c):continue
     safe=B[e,b,c] if side==0 else -B[e,c,b]
     end=[fg(j,u,b,a) for u in (h,k)]
     g=[get(i,u,a,c,b) if side==0 else get(i,u,c,a,b) for u in (h,k)]
     if cut:
      t=V(('T',i%n,e,a if side==0 else c,c if side==0 else a,b),False);T[i%n,e,a if side==0 else c,c if side==0 else a,b]=t;ds.append(t)
      cl(-t,safe)
      for v in end:cl(-t,-v)
      cl(t,-safe,*end);cl(-t,*g)
     else:cl(-safe,*end,*g)
    if cut:
     for vs in combinations(ds,3):cl(*[-v for v in vs])
     if a==c:cl(*ds)
 if cut>=2:
  for i,a,c in product(range(n),Q,Q):
   es={}
   for e,(s,h,k) in enumerate(A):
    if i not in ((s+1)%n,(s+2)%n) or h in (a,c) or k in (a,c):continue
    es[e]={b:T[i,e,a,c,b] for b in Q if (i,e,a,c,b) in T}
   for e,f in combinations(es,2):
    if not set(A[e][1:])&set(A[f][1:]):continue
    for x in combinations(es[e],2):
     for y in combinations(es[f],2):
      if not set(x)&set(y):cl(*[-es[e][b] for b in x],*[-es[f][b] for b in y])
 C.C=list(dict.fromkeys(C.C));return C,G

def decode(C,G,A,n,model,stem):
 z={int(v) for line in Path(model).read_text().splitlines() if line.startswith('v ') for v in line.split()[1:]};assert all(any(v in z for v in cl) for cl in C.C)
 R=[]
 for i in range(n):
  row=[0]*729
  for h,a,b in product(Q,Q,Q):
   if h in (a,b):continue
   w=[c for c in Q if G.get((i,h,a,b,c),0) in z]
   c=w[0] if w else next(c for c in Q if c not in (h,a,b));assert c not in (h,a,b);row[81*h+9*a+b]=c
  R.append(row)
 for s,h,k in A:
  D=[x for x in Q if x not in (h,k)];tot=0
  for w in product(D,repeat=6):
   if any(w[i]==w[i+1] for i in range(5)):continue
   assert any(R[(s+j)%n][81*u+9*w[j]+w[j+2]]==w[j+1] for j in range(4) for u in (h,k));tot+=1
  assert tot==54432
 print('literal PASS',len(A),len(A)*54432);write(stem+'.sol',R)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('stem');p.add_argument('mode');p.add_argument('n',type=int);p.add_argument('--cuts',type=int,default=2);p.add_argument('--model');a=p.parse_args();A=arcs(a.mode);C,G=build(A,a.n,a.cuts);print('arcs',A,'vars',C.n,'clauses',len(C.C),'G',len(G),flush=True)
 if a.model:decode(C,G,A,a.n,a.model,a.stem)
 else:Path(a.stem+'.cnf').write_text(f'p cnf {C.n} {len(C.C)}\n'+''.join(' '.join(map(str,cl))+' 0\n' for cl in C.C))
