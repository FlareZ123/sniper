#!/usr/bin/env python3
"""Seed the exact population relaxation with independently rebuilt valid cuts
from nearby profiles. This is a proposal engine, not a transfer proof."""
import numpy as np,json,sys,time,glob,os
from moment_fast54 import Model as Base,make_domain
from nonheavy_profiles54 import comps
from verify_population_matching54 import coefficients

class Model(Base):
 def seed(self,sources,limit=250):
  used=0
  for r in sources:
   for lab,w in sorted(r['cert'],key=lambda p:-p[1]):
    if lab[0] not in ('lower','upper','union','moment','multi','anchormoment'):continue
    lab=tuple(lab)
    if lab in self.seen:continue
    row,b=coefficients(lab,self.g,self.H)
    if np.max(np.abs(row))>32767:continue
    if self.a*int(row.max())<=b:continue
    used+=self.add(lab,row,b)
    if used>=limit:return used
  return used

def load_sources(paths):
 D={}
 for p in paths:
  for f in glob.glob(p+'/*.json'):
   try:r=json.load(open(f))
   except (ValueError,OSError):continue
   if 'cert' in r:D[r['i']]=r
 return D

if __name__=='__main__':
 m=int(sys.argv[1]);allH=np.array(list(comps(19,m)),dtype=np.int16);P=np.loadtxt(sys.argv[2],dtype=np.int16).reshape(-1,m,m);D=load_sources(sys.argv[4:]);ix=np.array(sorted(D),dtype=int)
 for line in sys.stdin:
  i,*vals=map(int,line.split());g=np.array(vals,dtype=np.int16).reshape(m,m);start=time.monotonic();H,req=make_domain(g,allH);model=Model(g,H,True);dist=np.abs(P[ix-1]-g).sum((1,2));order=ix[np.argsort(dist)[:4]];ns=model.seed([D[j] for j in order],220);r=model.solve(int(sys.argv[3]));r.update(i=i,N=len(H),seconds=round(time.monotonic()-start,3),seeded=ns,sources=order.tolist());print(json.dumps(r,separators=(',',':')),flush=True);print({k:v for k,v in r.items() if k!='cert'},file=sys.stderr,flush=True)
