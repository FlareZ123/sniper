"""Check a rational planar odd map on every simplex of the cheap order complex."""
from fractions import Fraction
from pathlib import Path
from itertools import combinations
from collections import defaultdict
import json,sys
from check_cycle_certificates import all_vertices

def check(path):
 d=json.loads(Path(path).read_text());n=d['n'];roots=d['points'];assert len(roots)==n
 assert all(len(v)==2 and all(type(x) is int for x in v) for v in roots)
 allv=all_vertices(n);costs=sorted({v[3] for v in allv})
 T=Fraction(d['claimed_value']);t=Fraction(d['previous_cost']);assert t==max(c for c in costs if c<T)
 vs=[v for v in allv if v[3]<=t];values=[]
 for _,P,N,_ in vs:
  p=P.bit_count();q=N.bit_count()
  values.append(tuple(q*sum(roots[i][k] for i in range(n) if (P>>i)&1)-p*sum(roots[i][k] for i in range(n) if (N>>i)&1) for k in (0,1)))
 assert all(a or b for a,b in values),'zero vertex'
 edges={};up=defaultdict(set)
 for i,j in combinations(range(len(vs)),2):
  _,P,N,_=vs[i];_,Q,R,_=vs[j]
  if (P&~Q)==0 and (N&~R)==0:s=1
  elif (P&~R)==0 and (N&~Q)==0:s=-1
  else:continue
  edges[i,j]=s;up[i].add(j)
 def cross(a,b):return a[0]*b[1]-a[1]*b[0]
 def dot(a,b):return a[0]*b[0]+a[1]*b[1]
 def scale(v,s):return (s*v[0],s*v[1])
 for (i,j),s in edges.items():
  a,b=values[i],scale(values[j],s)
  assert cross(a,b) or dot(a,b)>0,('zero edge',i,j)
 tris=0
 for i in range(len(vs)):
  for j in sorted(up[i]):
   for k in sorted(up[i]&up[j]):
    a,b,c=values[i],scale(values[j],edges[i,j]),scale(values[k],edges[i,k])
    cr=(cross(a,b),cross(b,c),cross(c,a))
    assert not(any(cr) and (min(cr)>=0 or max(cr)<=0)),('zero triangle',i,j,k,cr)
    tris+=1
 return {'n':n,'b4_lower_bound':str(T),'previous_cost':str(t),'verified':True,'vertices':len(vs),'edges':len(edges),'triangles':tris,'method':'integer planar-map certificate and Caratheodory'}

if __name__=='__main__':
 for arg in sys.argv[1:]:print(json.dumps(check(arg)),flush=True)
