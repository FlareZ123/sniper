#!/usr/bin/env python3
"""Replay canonical high-location census (compile high-variable-agent57.cpp to highvar)."""
import subprocess, concurrent.futures, itertools, sys, json, time, os
base=os.path.dirname(os.path.abspath(__file__))
h=int(sys.argv[1])
raw=[(0,)+s for s in itertools.combinations(range(1,102),h-1)]
def canon(H):
 return min(tuple(sorted((x-y)%102 for x in H)) for y in H)
cases=[H for H in raw if H==canon(H)]
start=int(sys.argv[2]) if len(sys.argv)>2 else 0
stop=min(int(sys.argv[3]),len(cases)) if len(sys.argv)>3 else len(cases)
workers=int(sys.argv[4]) if len(sys.argv)>4 else 2
def run(c):
 p=subprocess.run([base+'/highvar','-2','0']+[str(x) for x in c],capture_output=True,text=True,timeout=300)
 return c,p.returncode,p.stdout,p.stderr
t=time.monotonic();n=0;counts={}
with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
 for c,rc,out,err in pool.map(run,cases[start:stop]):
  n+=1
  if rc!=0 or 'RESULT UNSAT' not in out:
   print('FAIL',c,rc,out,err,flush=True)
   raise SystemExit(1)
  data=dict(x.split('=') for x in out.strip().split()[2:])
  for k,v in data.items(): counts[k]=counts.get(k,0)+int(v)
  if n%100==0:print('PROGRESS',h,start+n,counts['nodes'],round(time.monotonic()-t,1),flush=True)
print('COMPLETE',h,start,stop,n,json.dumps(counts),time.monotonic()-t,flush=True)
