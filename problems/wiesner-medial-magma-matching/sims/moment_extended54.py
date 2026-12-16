#!/usr/bin/env python3
"""Optional stronger cuts; each certificate must pass verify_population_ext54.py."""
import numpy as np,sys,json,time
from moment_fast54 import Model as Fast,make_domain
from moment_population54 import Model as Original
from nonheavy_profiles54 import comps
from anchor_moment54 import AnchorMoments
from hall_population54 import HallCuts

class AnchorModel(Fast):
 def __init__(self,g,H,rank_union=True):
  super().__init__(g,H,rank_union)
  if self.N and rank_union:self.anchor=AnchorMoments(len(g),H)
 def regret_cut(self,x):
  ok,v=super().regret_cut(x)
  for q in self.anchor.separate(x,self.seen):ok=self.add(*q) or ok
  return ok,v

class HallModel(Original):
 def init_rank(self):
  super().init_rank()
  self.hall=HallCuts(self.g,self.H)
 def unions(self,x,limit=24):
  n=super().unions(x,limit)
  for gap,lab,row,b in self.hall.separate(x,self.seen,limit=24):n+=self.add(lab,row,b)
  return n

if __name__=='__main__':
 m=int(sys.argv[1]);allH=np.array(list(comps(19,m)),dtype=np.int16)
 modeltype=HallModel if '--hall' in sys.argv else AnchorModel if '--anchor' in sys.argv else Fast
 for line in sys.stdin:
  i,*vals=map(int,line.split());g=np.array(vals,dtype=np.int16).reshape(m,m);start=time.monotonic();H,req=make_domain(g,allH);model=modeltype(g,H,True);r=model.solve(int(sys.argv[2]) if len(sys.argv)>2 else 100)
  r.update(i=i,N=len(H),seconds=round(time.monotonic()-start,3));print(json.dumps(r,separators=(',',':')),flush=True);print({k:v for k,v in r.items() if k!='cert'},file=sys.stderr,flush=True)
