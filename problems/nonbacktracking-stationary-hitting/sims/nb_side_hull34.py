"""Small minimum-cut sides: marked degree profiles and projected leverage hulls."""
from nb_block_finish34 import *
from itertools import product
import networkx as nx
from functools import lru_cache

def marked(s,k,pmin,pmax):
 for H in nx.graph_atlas_g():
  if len(H)!=s or min(dict(H.degree()).values())<k or nx.edge_connectivity(H)<k:continue
  E=list(H.edges());h=[H.degree(i) for i in range(s)]
  for b in product(range(k),repeat=s):
   if sum(b)!=k:continue
   p=tuple(hh+bb for hh,bb in zip(h,b))
   if min(p)<pmin or max(p)>pmax:continue
   yield E,p,b

@lru_cache(None)
def profile_configs(s,k,pmin,ps):
 configs=set()
 for E,pp,b in marked(s,k,pmin,max(ps)):
  v=tuple(pp.count(x) for x in ps);m=tuple(sum(1 for u,v in E if tuple(sorted((pp[u],pp[v])))==(x,y)) for x,y in combinations_with_replacement(ps,2));configs.add((v,m))
 return sorted(configs)

def degree_profile_hull(lp,ts,q,k,sides,Dmax,tail=False,pmin=3):
 ps=tuple(sorted(set(t.pl if tail else t[1] for t in ts)));N=len(ts);pairs=list(combinations_with_replacement(range(N),2))
 def p(i):return ts[i].pl if tail else ts[i][1]
 for side,s in enumerate(sides):
  if s==1 or s>7:continue
  configs=profile_configs(s,k,pmin,ps)
  if not configs:return False
  for l in range(len(configs)):lp.add(('thetaP',side,l))
  lp.eq([(('thetaP',side,l),1) for l in range(len(configs))],F(1,q))
  for x in ps:
   lp.eq([(('V',side,i),1) for i in range(N) if p(i)==x]+[(('thetaP',side,l),-v[ps.index(x)]) for l,(v,m) in enumerate(configs)])
  for a,(x,y) in enumerate(combinations_with_replacement(ps,2)):
   lp.eq([(('M',side,i,j),1) for i,j in pairs if tuple(sorted((p(i),p(j))))==(x,y)]+[(('thetaP',side,l),-m[a]) for l,(v,m) in enumerate(configs)])
 return True

