"""Exact integral first homology of every reported rooted completion.
Usage: python flag_h1_63.py n output.txt expected_roots [--classes]
Requires SymPy; --classes additionally requires NetworkX.
"""
import sys,collections
from itertools import combinations as C
from sympy import Matrix
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ

def incidence(F,n):
 import networkx as nx
 G=nx.Graph();G.add_nodes_from(range(n),color=0);G.add_nodes_from(range(n,n+len(F)),color=1);G.add_edges_from((i,j+n) for j,f in enumerate(F) for i in f);return G

def h1(F,n):
 T=set(t for q in F for t in C(q,3));ix={e:i for i,e in enumerate(C(range(1,n),2))};mat=[]
 for a,b,c in sorted(T):
  row=[0]*len(ix)
  for e,k in [((a,b),1),((b,c),1),((a,c),-1)]:
   if e in ix:row[ix[e]]=k
  mat.append(row)
 D=smith_normal_form(Matrix(mat),domain=ZZ);d=[abs(D[j,j]) for j in range(min(D.shape))];return len(ix)-sum(x!=0 for x in d),tuple(int(x) for x in d if x>1)

if __name__=='__main__':
 n=int(sys.argv[1]);classes=[];counts=collections.Counter();h=[];hc=collections.Counter();roots=[];pending=0
 for l in open(sys.argv[2]):
  if l.startswith('ROOT '):
   z=l.split();roots.append(int(z[1]));assert pending==int(z[7]);pending=0;continue
  if not l.startswith('FACETS'):continue
  pending+=1
  F=[tuple(i for i in range(n) if m>>i&1) for m in map(int,l.split()[1:])]
  hom=h1(F,n);hc[hom]+=1
  if '--classes' not in sys.argv:continue
  import networkx as nx
  G=incidence(F,n)
  c=next((j for j,J in enumerate(classes) if nx.is_isomorphic(G,J,node_match=nx.algorithms.isomorphism.categorical_node_match('color',None))),None)
  if c is None:
   c=len(classes);classes.append(G);h.append(hom)
  counts[c]+=1
 assert pending==0
 assert sorted(roots)==list(range(int(sys.argv[3]))), 'Missing or repeated root'
 print('H1 (free rank,torsion invariants)',dict(hc))
 if '--classes' in sys.argv:print('CLASSES',len(classes),'counts',dict(counts),'H1',h)
