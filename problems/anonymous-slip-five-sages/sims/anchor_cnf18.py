#!/usr/bin/env python3
"""Independent exact one-hot CNF for the last ten-histogram profiles.
Near-capacity clean-anchor normalization, canceled double-overlap clauses,
short-trade parity channels, optional exact trade sums.
"""
from itertools import permutations, combinations, product
from pathlib import Path
import argparse, sys
P=list(permutations(range(5))); PI={p:i for i,p in enumerate(P)}
W=[[((-1,)+p+(-1,))[i:i+3] for i in range(5)] for p in P]
V=sorted({v for w in W for v in w}); VI={v:i for i,v in enumerate(V)}
SV=[tuple(VI[v] for v in w) for w in W]; VS=[[s for s,w in enumerate(SV) if v in w] for v in range(100)]
T=[(a,b,5-a-b) for a in range(6) for b in range(6-a)]
PROFILES='''417 16 5 32 34 34 2 3 8 9 11 12 13 14 15 16 10 11 15 11 11 16 16 10 10 10
432 16 6 33 33 34 2 3 7 8 11 12 13 14 17 18 11 11 10 15 11 16 16 11 11 8
433 16 6 33 33 34 2 3 7 8 11 12 13 14 17 18 11 10 11 16 10 16 16 11 11 8
434 16 6 33 33 34 2 3 7 8 11 12 13 14 17 18 10 11 11 16 11 15 16 11 11 8
447 16 6 33 33 34 2 4 7 8 11 12 13 14 15 17 11 8 11 15 10 16 16 11 11 11
448 16 6 33 33 34 2 4 7 8 11 12 13 14 15 17 11 8 10 16 11 15 16 11 11 11
449 16 6 33 33 34 2 4 7 8 11 12 13 14 15 17 10 8 11 16 11 16 16 11 10 11'''
PROFILES={p[0]:(p[3:6],[T[t] for t in p[6:16]],p[16:]) for p in (list(map(int,l.split())) for l in PROFILES.splitlines())}
assert len(V)==100 and all(len(w)==6 for w in VS)
# SAT helpers: literals can be signed; None means the constant false.
class CNF:
 def __init__(self):self.n=0;self.cl=[]
 def var(self):self.n+=1;return self.n
 def add(self,*a):
  a=tuple(dict.fromkeys(a));assert all(isinstance(x,int) and x!=0 for x in a)
  if any(-x in a for x in a):return
  self.cl.append(a)
 def one(self,x):
  self.add(*x)
  for a,b in combinations(x,2):self.add(-a,-b)
 def exactsmall(self,x,k,g=None):
  G=[] if g is None else [-g]
  for w in combinations(x,k+1):self.add(*G,*(-a for a in w))
  for w in combinations(x,len(x)-k+1):self.add(*G,*w)
 def totalizer(self,x,cap):
  # Return forward threshold literals up to cap. Actual threshold truth
  # always satisfies the clauses, and >= j true inputs forces output j.
  if not x or cap<=0:return []
  if len(x)==1:return x[:]
  k=len(x)//2;A=self.totalizer(x[:k],cap);B=self.totalizer(x[k:],cap)
  C=[self.var() for _ in range(min(cap,len(A)+len(B)))]
  for i in range(len(A)+1):
   for j in range(len(B)+1):
    if i+j==0:continue
    # Saturate at cap (forward implication for all i+j>=cap).
    l=min(i+j,len(C))
    self.add(*([-A[i-1]] if i else []),*([-B[j-1]] if j else []),C[l-1])
  return C
 def atmost(self,x,k):
  if k>=len(x):return
  if k<0:self.add();return
  if k==0:
   for a in x:self.add(-a)
  elif k==1:
   for a,b in combinations(x,2):self.add(-a,-b)
  else:
   y=self.totalizer(x,k+1);self.add(-y[k])
 def exact(self,x,k):self.atmost(x,k);self.atmost([-a for a in x],len(x)-k)
 def xor(self,a,b):
  c=self.var();self.add(-a,-b,-c);self.add(a,b,-c);self.add(a,-b,c);self.add(-a,b,c);return c
 def parity(self,x):
  if not x:return
  s=x[0]
  for a in x[1:]:s=self.xor(s,a)
  self.add(-s)
 def conj(self,a,b):
  z=self.var();self.add(-z,a);self.add(-z,b);self.add(-a,-b,z);return z
 def write(self,path):
  with open(path,'w') as f:
   print('p cnf',self.n,len(self.cl),file=f)
   for c in self.cl:print(*c,0,file=f)

def trades():
 seeds=[(['02341','10243','12034','20431'],['02431','10234','12043','20341']),(['03142','04231','13240','14032','23041','24130'],['03241','04132','13042','14230','23140','24031']),(['01324','01423','02341','02431','03241','10342','10432','12304','12403','13042','20314','20413','21340','21430','23140'],['01342','01432','02314','02413','03142','10324','10423','12340','12430','13240','20341','20431','21304','21403','23041'])]
 out=[]
 for A,B in seeds:
  orb=set()
  for g in P:
   for r in (False,True):
    def move(S):return tuple(sorted(PI[tuple(g[int(i)] for i in (w[::-1] if r else w))] for w in S))
    a,b=move(A),move(B);orb.add(tuple(sorted((a,b))))
  out.extend(sorted(orb))
 assert len(out)==80
 for A,B in out:
  assert all(sum(v in SV[s] for s in A)==sum(v in SV[s] for s in B) for v in range(100))
 return out

def clean_anchor(m,H,N):
 # Prefer a high single-color count, then many zero/small hole deficits.
 d=[[m[c]-N[j]*h[c] for c in range(3)] for j,h in enumerate(H)]
 options=[]
 for a,h in enumerate(H):
  L=sorted((d[j][c],j,c) for j in range(10) for c in range(3) if j!=a and h[c] and H[j][c])
  M=[];total=0
  for cost,j,c in L:
   if total+cost<N[a]:total+=cost;M.append((j,c))
  # Choose extreme 4+1 if present, otherwise the near-pure 3+2 with 10 seats.
  score=(max(h),sum(h[c] for j,c in M if d[j][c]),len(M),N[a],-a)
  options.append((score,a,M,total))
 return max(options)[1:]

def generate(pid,path,mode=1,scalar=None):
 m,H,N=PROFILES[pid]; f=CNF();X=[[f.var() for c in range(3)] for v in V];Y=[[f.var() for t in H] for s in P]
 for x in X:f.one(x)
 for y in Y:f.one(y)
 for s in range(120):
  for j,h in enumerate(H):
   for c in range(3):
    if scalar is None or c==scalar:f.exactsmall([X[v][c] for v in SV[s]],h[c],Y[s][j])
 for c in range(3):f.exact([x[c] for x in X],m[c])
 for j in range(10):f.exact([y[j] for y in Y],N[j])
 # Cover C[v,j] exactly equivalent to one of six incident rows of type j.
 # Same-type occurrences are disjoint by the at-most-one constraints.
 C=[[f.var() for j in H] for v in V]
 D=[[m[c]-N[j]*H[j][c] for c in range(3)] for j in range(10)]
 for v,ss in enumerate(VS):
  for j,h in enumerate(H):
   y=[Y[s][j] for s in ss];f.atmost(y,1)
   f.add(-C[v][j],*y)
   for a in y:f.add(-a,C[v][j])
   for c in range(3):
    if h[c]==0:f.add(-C[v][j],-X[v][c])
 # Strong near-saturation deficits. For the scalar relaxation, only use
 # actual coordinate quota for the tested color; all are necessary anyway.
 for j,h in enumerate(H):
  for c in range(3):
   if not h[c]:continue
   d=D[j][c]
   if d<=5:
    if d==0:
     for v in range(100):f.add(-X[v][c],C[v][j])
    else:
     z=[f.conj(X[v][c],-C[v][j]) for v in range(100)];f.exact(z,d)
 # View groups have exactly N_j occurrences of type j, for every j.
 groups=[[v for v,w in enumerate(V) if w[1]==a] for a in range(5)]+[[v for v,w in enumerate(V) if w[0]==-1],[v for v,w in enumerate(V) if w[2]==-1]]
 assert all(len(g)==20 for g in groups)
 if mode>=1:
  for g in groups:
   for j in range(10):f.exact([C[v][j] for v in g],N[j])
 # Clean anchor: choose a row avoiding the union of all indicated holes.
 a,Q,ds=clean_anchor(m,H,N);assert ds<N[a]
 f.add(Y[0][a])
 for j,c in Q:
  for v in SV[0]:f.add(-X[v][c],C[v][j])
 # Reversal symmetry in the normalized identity seat's five ordered views.
 for w in product(range(3),repeat=5):
  if w>w[::-1]:f.add(*(-X[v][c] for v,c in zip(SV[0],w)))
 # Optional full-color canceled local collisions at all double overlaps.
 if scalar is None and mode>=1:
  pat={}
  for w in product(range(3),repeat=3):pat.setdefault(tuple(w.count(c) for c in range(3)),[]).append(w)
  E=[]
  for s in range(120):
   for t in range(s):
    z=set(SV[s])&set(SV[t]);assert len(z)<=2
    if len(z)==2:
     E.append((s,t));u=sorted(set(SV[s])-z);v=sorted(set(SV[t])-z)
     for L in pat.values():
      for A in L:
       for B in L:f.add(*(-X[i][c] for i,c in zip(u,A)),*(-X[i][c] for i,c in zip(v,B)))
  assert len(E)==240
 # Group-algebra trade parity, two color channels (third follows).
 if mode>=2:
  B=[[f.var() for c in range(2)] for s in P]
  for s in range(120):
   for j,h in enumerate(H):
    for c in range(2):f.add(-Y[s][j],B[s][c] if h[c]%2 else -B[s][c])
  for A,Z in trades():
   for c in range(2):f.parity([B[s][c] for s in A+Z])
 f.write(path)
 print('profile',pid,'scalar',scalar,'mode',mode,'anchor',H[a],N[a],'deficit sum',ds,'requirements',[(H[j],c,D[j][c]) for j,c in Q],'vars',f.n,'clauses',len(f.cl),flush=True)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('id',type=int);p.add_argument('out');p.add_argument('--mode',type=int,default=1);p.add_argument('--scalar',type=int);a=p.parse_args();generate(a.id,a.out,a.mode,a.scalar)
