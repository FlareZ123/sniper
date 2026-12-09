#!/usr/bin/env python3
"""Exact cover exclusion; SciPy proposes weights, C++ checks all branches.
Usage: python3 threshold_replay.py 10 [workers]; 11 optional longer replay.
"""
import itertools as it
import os, sys, tempfile, subprocess
from pathlib import Path
from multiprocessing import Pool
import numpy as np
from scipy.sparse import csr_matrix
from scipy.optimize import linprog
P=list(it.permutations(range(4))); n=24; N=n*n
I={p:i for i,p in enumerate(P)}
T=np.array([[I[tuple(a[x] for x in b)] for b in P] for a in P],dtype=np.int64)
inv=np.array([list(r).index(0) for r in T]); ids=np.arange(N); x=ids//n;y=ids%n
D=[p for p in P if all(i!=j for i,j in enumerate(p))]
B=[(i,j) for i,a in enumerate(P) for j,b in enumerate(P)
   if not any(all(c[z]!=a[z] and c[z]!=b[z] for z in range(4)) for c in D)]
assert len(B)==80
S=[sorted(int(T[a,i])*n+int(T[b,j]) for a,b in B) for i,j in it.product(range(n),repeat=2)]
assert len({tuple(s) for s in S})==N
A=csr_matrix((np.ones(N*80,dtype=np.int64),np.array(S).ravel(),np.arange(0,N*80+1,80)),shape=(N,N)).T.tocsr()
U=set(range(N)); SS=list(map(set,S))
WITNESS=[2,36,75,92,145,189,270,281,305,394,409,539,550,565]
assert U==set().union(*(SS[i] for i in WITNESS))
# independent check of actual matchings, from leaf color to core color
for a,b in it.product(P,repeat=2):
 assert any(not any(all(c[z]!=a[P[inv[j//n]][z]] and c[z]!=b[P[inv[j%n]][z]] for z in range(4)) for c in D) for j in WITNESS)
conj=lambda c,z:T[T[c,z],inv[c]]
gens=[conj(c,x)*n+conj(c,y) for c in range(n)]+[y*n+x,inv[x]*n+T[inv[x],y]]
for g in gens:
 assert set(map(int,g))==U and g[0]==0
 assert all(set(map(int,g[S[i]]))==SS[g[i]] for i in range(N))
G=[ids];seen={ids.tobytes()}
for p in G:
 for g in gens:
  q=g[p];key=q.tobytes()
  if key not in seen:seen.add(key);G.append(q)
assert len(G)==144;G=np.array(G)
par=[sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))%2 for p in P]
H={i for i in range(N) if par[i//n]==par[i%n]==0};assert len(H)==144
pairs=set(it.combinations(sorted(H-{0}),2));reps=[]
while pairs:
 a,b=min(pairs);reps.append((a,b));t=[0,a,b];orb=set()
 for h in t:
  z=[int(T[u//n,inv[h//n]])*n+int(T[u%n,inv[h%n]]) for u in t if u!=h]
  orb.update(tuple(sorted(map(int,q))) for q in G[:,z])
 assert (a,b) in orb and all(i in H and j in H for i,j in orb)
 pairs.difference_update(orb)
assert len(reps)==54

def propose(t):
 a,b=t; R=sorted(U-SS[0]-SS[a]-SS[b]); Q=A[R]
 # Floating LP only proposes weights. Any nonnegative integer weights are safe.
 r=linprog(np.ones(N),A_ub=-Q,b_ub=-np.ones(len(R)),bounds=(0,None),method='highs')
 assert r.success
 w=[int(max(0,float(z))*1000000) for z in -r.ineqlin.marginals]
 assert all(z>=0 for z in w)
 v=[(u,z) for u,z in zip(R,w) if z]; assert v
 C=max(sum(w[i] for i,u in enumerate(R) if u in s) for s in SS)
 assert sum(w)>6*C  # independently exact LP dual check for nine sets
 return a,b,v

def main():
 target=int(sys.argv[1]) if len(sys.argv)>1 else 10; workers=int(sys.argv[2]) if len(sys.argv)>2 else 1
 assert target in (10,11)
 print('upper witness PASS; normalized parity triple representatives',len(reps),flush=True)
 with tempfile.TemporaryDirectory() as d:
  d=Path(d); data=d/'data.txt';exe=d/'search';src=Path(__file__).with_name('cover_search.cpp')
  subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
  with Pool(workers) as pool, data.open('w') as f:
   for s in S:print(*s,file=f)
   for a,b,v in pool.map(propose,reps):print(a,b,len(v),*(z for q in v for z in q),file=f)
  subprocess.run([str(exe),str(target-3),str(data)],check=True)
  print('PASS: no cover of size',target,flush=True)
if __name__=='__main__':main()
