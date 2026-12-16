import networkx as nx
from itertools import combinations
from collections import defaultdict, Counter
import sys,json,time
n=int(sys.argv[1]) if len(sys.argv)>1 else 8
E=list(combinations(range(n),2)); eindex={e:i for i,e in enumerate(E)}
N=len(E)
# mask is symmetric adjacency matrix, bit n*u+v.
def adj(m,a,b):return (m>>(n*a+b))&1
def add(m,a,b):return m|(1<<(n*a+b))|(1<<(n*b+a))
def legal(m,a,b):
 return not adj(m,a,b) and not any(adj(m,a,x) and adj(m,x,y) and adj(m,y,b) for x in range(n) for y in range(n))
def graph(m):
 g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from((a,b) for a,b in E if adj(m,a,b));return g
def invariant(g):
 # Degree + neighborhood degrees + second refinement. Equal for isomorphic graphs.
 d=dict(g.degree()); a={u:(d[u],tuple(sorted(d[v] for v in g[u]))) for u in g}
 return tuple(sorted((a[u],tuple(sorted(a[v] for v in g[u]))) for u in g))
rows=[{'mask':0,'depth':0,'children':[]}]; G=[graph(0)]; buckets=defaultdict(list);buckets[invariant(G[0])].append(0)
for i,r in enumerate(rows):
 m=r['mask']; d=r['depth']
 if i%1000==0:print('at',i,'of',len(rows),'depth',d,flush=True)
 for a,b in E:
  if not legal(m,a,b):continue
  q=add(m,a,b);g=graph(q);key=invariant(g)
  for j in buckets[key]:
   gm=nx.algorithms.isomorphism.GraphMatcher(g,G[j])
   if gm.is_isomorphic():
    p=[gm.mapping[u] for u in range(n)];break
  else:
   j=len(rows);buckets[key].append(j);rows.append({'mask':q,'depth':d+1,'children':[]});G.append(g);p=list(range(n))
  r['children'].append((a,b,j,p))
for r in reversed(rows):
 vals={rows[j]['value'] for a,b,j,p in r['children']};v=0
 while v in vals:v+=1
 r['value']=v
print('n',n,'classes',len(rows),'moves',sum(len(r['children']) for r in rows),'grundy',rows[0]['value'])
print('depths',sorted(Counter(r['depth'] for r in rows).items()));print('values',sorted(Counter(r['value'] for r in rows).items()))
with open(f'cert{n}.json','w') as f:json.dump(rows,f,separators=(',',':'))
