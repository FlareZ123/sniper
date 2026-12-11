#!/usr/bin/env python3
"""Exact ternary completion with selected monochromatic seating blocks."""
from high_binary30 import CNF, SV, E, VS
from itertools import product
from collections import Counter
from functools import lru_cache
import sys

def cases(path):
 for i,l in enumerate(open(path)): yield i,tuple(map(int,l.split()))

@lru_cache(None)
def local_patterns(w):
 d={}
 for pat in product(range(3),repeat=len(w)):
  h=tuple(sum(a for a,c in zip(w,pat) if c==j) for j in range(3))
  d.setdefault(h,[]).append(pat)
 return d

@lru_cache(None)
def equal_patterns(w):
 return [p for p in product(range(3),repeat=len(w)) if all(sum(a for a,c in zip(w,p) if c==j)==0 for j in range(3))]

def cnf(case,path):
 i,P=case;PS=set(P);vmap={}
 for s in P:
  for v in SV[s]:
   assert v not in vmap;vmap[v]=s
 n=120
 for v in range(100):
  if v not in vmap:vmap[v]=n;n+=1
 f=CNF();X={v:[f.var() for _ in range(3)] for v in sorted(set(vmap.values()))}
 for x in X.values():f.one(x)
 # Break only global color permutation, not label permutations.
 f.add(X[P[0]][0]);order=list(X)
 for j,v in enumerate(order):f.add(-X[v][2],*(X[u][1] for u in order[:j]))
 # The selected pure seats are a packing. Every other seat meeting one of
 # their views must not be monochromatic, since it would share its color.
 C={s:Counter(vmap[v] for v in SV[s]) for s in range(120)}
 Y={}
 for s in range(120):
  it=sorted(C[s].items(),key=lambda z:(z[1],z[0]));vs,w=zip(*it)
  H=local_patterns(w);restrict=s not in PS and any(v in PS for v in vs)
  Y[s]={h:f.var() for h in sorted(H) if not (restrict and 5 in h)}
  f.one(list(Y[s].values()))
  for h,pp in H.items():
   y=Y[s].get(h)
   for p in pp:
    cl=[-X[v][c] for v,c in zip(vs,p)]
    if y is not None:cl.append(y)
    f.add(*cl)
   if y is None:continue
   for j,v in enumerate(vs):
    allowed={p[j] for p in pp};f.add(-y,*(X[v][c] for c in sorted(allowed)))
 for u,v in E:
  for h in sorted(Y[u].keys()&Y[v].keys()):f.add(-Y[u][h],-Y[v][h])
  diff=C[u].copy();diff.subtract(C[v]);it=sorted(((x,a) for x,a in diff.items() if a),key=lambda z:(z[1],z[0]))
  # Short redundant exact constraints directly on uncancelled variables.
  if not it:f.add()
  elif len(it)<=5:
   vs,w=zip(*it)
   for p in equal_patterns(w):f.add(*(-X[v][c] for v,c in zip(vs,p)))
 f.write(path);return f.n,len(f.cl)
if __name__=='__main__':
 cs=list(cases(sys.argv[1]));i=int(sys.argv[2]);print(i,*cnf(cs[i],sys.argv[3]))
