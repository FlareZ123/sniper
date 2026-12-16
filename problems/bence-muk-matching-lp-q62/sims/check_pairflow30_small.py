#!/usr/bin/env python3
from itertools import combinations
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching
import subprocess,sys,re
from math import comb
exe=sys.argv[1] if len(sys.argv)>1 else '/tmp/pairflow30-fixed'
for r in range(1,5):
 n=3*r+1
 paths=[]
 for e in combinations(range(n),r):
  p=tuple(sum(i<t for i in e) for t in range(n+1))
  if any(3*v>t for t,v in enumerate(p)):paths.append(p)
 a=len(paths);rows=[];cols=[]
 def dom(x,y):return all(u>=v for u,v in zip(x,y))
 for i,p in enumerate(paths):
  f=tuple(min(r,(t-p[t])//2) for t in range(n+1))
  cap=[t-2*p[t] for t in range(n+1)]
  g=tuple(min(r,min(cap[t:])) for t in range(n+1)) if min(cap)>=0 else None
  for j,q in enumerate(paths):
   literal=all(2*p[t]+q[t]<=t for t in range(n+1)) or all(p[t]+2*q[t]<=t for t in range(n+1))
   compact=dom(f,q) or (g is not None and dom(g,q))
   assert literal==compact
   if literal:rows.append(i);cols.append(j)
 import numpy as np
 graph=csr_matrix((np.ones(len(rows),dtype=np.int8),(rows,cols)),shape=(a,a))
 flow=int(np.count_nonzero(maximum_bipartite_matching(graph,perm_type='column')>=0))
 out=subprocess.check_output([exe,str(r)],text=True,stderr=subprocess.DEVNULL)
 assert int(re.search(r'EXACT flow (\d+)',out).group(1))==flow
 print(f'r={r} allowed={a} literal directed bipartite edges={len(rows)} exact matching={flow}')
