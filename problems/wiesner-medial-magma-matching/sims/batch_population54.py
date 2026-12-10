#!/usr/bin/env python3
"""Parallel independent profile jobs, using the fast population model.
Input is the indexed profile census. Output directory must already exist.
Each JSON result is atomically written; no timeout or LP limit is a proof.
"""
import sys,os,time,json
from concurrent.futures import ProcessPoolExecutor,as_completed
import numpy as np
from moment_fast54 import Model,make_domain
from nonheavy_profiles54 import comps

def init(m):
 global allH
 allH=np.array(list(comps(19,m)),dtype=np.int16)
def work(args):
 i,vals,m,iters,enhanced=args;g=np.array(vals,dtype=np.int16).reshape(m,m);start=time.monotonic();H,req=make_domain(g,allH);model=Model(g,H,enhanced);r=model.solve(iters);r.update(i=i,N=len(H),seconds=round(time.monotonic()-start,3));return r
if __name__=='__main__':
 m=int(sys.argv[1]);iters=int(sys.argv[2]);jobs=[];out=sys.argv[3];workers=int(sys.argv[4]);enhanced='--rank-union' in sys.argv
 for line in sys.stdin:
  i,*vals=map(int,line.split());jobs.append((i,vals,m,iters,enhanced))
 with ProcessPoolExecutor(max_workers=workers,initializer=init,initargs=(m,)) as p:
  futures=[p.submit(work,j) for j in jobs]
  for f in as_completed(futures):
   r=f.result();print({k:v for k,v in r.items() if k!='cert'},flush=True)
   with open(f'{out}/{r["i"]}.json.tmp','w') as w:json.dump(r,w,separators=(',',':'))
   os.replace(f'{out}/{r["i"]}.json.tmp',f'{out}/{r["i"]}.json')
