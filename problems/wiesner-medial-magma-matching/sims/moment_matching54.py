#!/usr/bin/env python3
"""Optional matching-based cuts on the fast exact population model."""
import numpy as np,sys,json,time
from moment_fast54 import Model as Base,make_domain
from nonheavy_profiles54 import comps
from exact_hall54 import ExactHall
from mixed_match54 import MixedMatch
from mixed_support54 import MixedSupport

class DegreeModel(Base):
 def init_rank(self):
  super().init_rank();self.exacthall=ExactHall(self)
 def regret_cut(self,x):
  ok,v=super().regret_cut(x)
  for q in self.exacthall.separate(x,self.seen):ok=self.add(*q) or ok
  return ok,v
class RectangleModel(Base):
 def __init__(self,g,H,rank_union=False):
  super().__init__(g,H,rank_union)
  if self.N:self.match=MixedMatch(self)
 def packing(self,x):
  n=super().packing(x)
  for q in self.match.separate(x,self.seen):n+=self.add(*q)
  return n
class SupportModel(Base):
 def __init__(self,g,H,rank_union=False):
  super().__init__(g,H,rank_union)
  if self.N:self.ms=MixedSupport(self)
 def packing(self,x):
  n=super().packing(x)
  for q in self.ms.separate(x,self.seen):n+=self.add(*q)
  return n

if __name__=='__main__':
 m=int(sys.argv[1]);allH=np.array(list(comps(19,m)),dtype=np.int16)
 modeltype=DegreeModel if '--degree' in sys.argv else RectangleModel if '--rectangle' in sys.argv else SupportModel
 for line in sys.stdin:
  i,*vals=map(int,line.split());g=np.array(vals,dtype=np.int16).reshape(m,m);start=time.monotonic();H,req=make_domain(g,allH);model=modeltype(g,H,True);r=model.solve(int(sys.argv[2]) if len(sys.argv)>2 else 100)
  r.update(i=i,N=len(H),seconds=round(time.monotonic()-start,3));print(json.dumps(r,separators=(',',':')),flush=True);print({k:v for k,v in r.items() if k!='cert'},file=sys.stderr,flush=True)
