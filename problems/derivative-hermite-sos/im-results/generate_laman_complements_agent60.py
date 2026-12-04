"""Generate valid simple collision rays by Henneberg I/II; no completeness premise."""
from pathlib import Path
from itertools import combinations
import json
import time
import quintic_graph_search_agent60 as q

root=Path(__file__).parent
level={(2,(1,))}
start=time.monotonic()
for n in range(3,9):
 out=set()
 for key in level:
  old=q.matrix(key);v=len(old)
  for i,j in combinations(range(v),2):
   a=[row+[0] for row in old]+[[0]*(v+1)]
   a[i][v]=a[v][i]=a[j][v]=a[v][j]=1
   out.add(q.canonical_general(a))
  for i,j in combinations(range(v),2):
   if not old[i][j]:continue
   for k in range(v):
    if k==i or k==j:continue
    a=[row+[0] for row in old]+[[0]*(v+1)]
    a[i][j]=a[j][i]=0
    for z in (i,j,k):a[z][v]=a[v][z]=1
    out.add(q.canonical_general(a))
 level=out
 print(f'n={n}: {len(level)} canonical Henneberg graphs; {time.monotonic()-start:.3f}s',flush=True)
 if n in (7,8):
  graphs=[]
  for key in sorted(level):
   h=q.matrix(key)
   assert sum(map(sum,h))==2*(2*n-3)
   for s in range(2,n+1):
    for subset in combinations(range(n),s):
     assert sum(h[i][j] for i,j in combinations(subset,2))<=2*s-3
   g=[[int(i!=j)-h[i][j] for j in range(n)]for i in range(n)]
   graphs.append(q.canonical_general(g))
  graphs=sorted(set(graphs))
  assert len(graphs)==len(level)
  (root/f'laman_complements_n{n}_agent60.json').write_text(json.dumps(graphs))
  (root/f'laman_graphs_n{n}_agent60.json').write_text(json.dumps(sorted(level)))
  print(f'n={n}: all exact sparsity conditions PASS; complement list saved',flush=True)
