#!/usr/bin/env python3
"""Replay a disjoint set of exact marked profiles for new length bands; each log is a complete shard."""
import concurrent.futures as cf, subprocess as sp, pathlib, sys, os, time
c,m,free,lo,hi=sys.argv[1:];lo,hi=int(lo),int(hi)
assert 44<=lo<=hi<=55
tasks=[(M,L) for M in range(lo,hi+1) for L in range(6,13)]
def run(t):
 M,L=t;p=pathlib.Path('out')/f'logs{M}';p.mkdir(parents=True,exist_ok=True)
 fn=p/f'c{c}-m{m}-L{L}.log';start=time.monotonic()
 with open(fn,'w') as f,open(fn.with_suffix('.err'),'w') as e:
  rc=sp.run(['./sampled37','cores.txt',c,m,str(L),str(L),str(M),free,'baseline.txt',str(M)],stdout=f,stderr=e).returncode
 return M,L,rc,round(time.monotonic()-start,2)
bad=0
with cf.ThreadPoolExecutor(max_workers=min(4,os.cpu_count() or 2)) as E:
 for f in cf.as_completed([E.submit(run,t) for t in tasks]):
  M,L,rc,seconds=f.result();print('M',M,'L',L,'exit',rc,'seconds',seconds,flush=True);bad+=bool(rc)
sys.exit(bool(bad))
