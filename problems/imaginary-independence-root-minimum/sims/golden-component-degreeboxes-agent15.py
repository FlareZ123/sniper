#!/usr/bin/env python3
"""Replay the two degree-box certificates using the first Agent15 archive.
Usage after extracting the archive: python3 replay_degreeboxes.py ./outer degreeboxes-small.json
No numerical optimizer is invoked."""
import json,sys,subprocess
from pathlib import Path
import markedhull
from markedhull import Hull
D=json.load(open(sys.argv[2]));H=D['hull']
P=[tuple(map(int,l.split())) for l in subprocess.check_output([str(Path(sys.argv[1]).resolve()),'11','3'],text=True).splitlines()]
assert all(min(p[i] for p in P)==H['min'][i] and max(p[i] for p in P)==H['max'][i] for i in range(4))
for n,b in H['facets']:assert max(sum(x*y for x,y in zip(n,p)) for p in P)==b
markedhull.hull=lambda r,m:H if (r,m)==(11,3) else None
seen=set()
for v in D['boxes']:
 U,V=v['U'],v['V'];M=Hull(11,7,1,0,3,2)
 M.eq({M.idx['X',1,0,k]:1 for k in range(V[0],V[1]+1)},1)
 M.eq({M.idx['Y',1,0,k]:1 for k in range(U[0],U[1]+1)},1)
 for u in range(U[0],U[1]+1):
  for k in range(V[0],V[1]+1):
   assert (u,k) not in seen;seen.add((u,k))
 w=[0]*len(M.rows)
 for i,a in v['w']:
  assert w[i]==0 and type(a)==int and a>0;w[i]=a
 gap=M.check(w);assert gap>0;print('PASS',U,V,gap)
assert seen=={(u,v) for u in range(1,7) for v in range(11)}
print('ALL 66 degree pairs covered by two exact boxes')
