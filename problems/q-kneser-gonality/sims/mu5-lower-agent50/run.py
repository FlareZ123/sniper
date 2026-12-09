#!/usr/bin/env python3
"""Replay 22-space lower bound (requires g++, Python 3 and networkx)."""
import re, subprocess, sys, tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
P=Path(__file__).resolve().parent
def run(a,**kw):return subprocess.run(list(map(str,a)),capture_output=True,text=True,**kw)
with tempfile.TemporaryDirectory() as td:
 d=Path(td)
 for name in ['occ7','embed22']:
  subprocess.run(['g++','-O3','-std=c++20',str(P/(name+'.cpp')),'-o',str(d/name)],check=True)
 jobs=[(p,m,a,min(a+10,n)) for p in ['1133333','1223333','2222333'] for m,n in enumerate([10,10,78]) for a in range(0,n,10)]
 def occ(job):
  p,m,a,b=job;r=run([d/'occ7',m,a,b,*p])
  assert r.returncode==0,(job,r.stdout,r.stderr)
  x=re.match(r'UNSAT all (\d+) cases; nodes (\d+) branches (\d+)',r.stdout);assert x
  print('occupancy',job,r.stdout.strip(),flush=True)
  return int(x.group(1))
 with ThreadPoolExecutor(max_workers=4) as ex:counts=list(ex.map(occ,jobs))
 assert sum(counts)==13720
 subprocess.run([sys.executable,str(P/'mu5filter.py')],cwd=d,check=True)
 cases=d/'cases22.txt';assert len(cases.read_text().splitlines())==14
 def embed(i):
  r=run([d/'embed22',cases,i])
  assert r.returncode==0 and 'pairmode 0' in r.stderr,(i,r.stdout,r.stderr)
  x=re.match(r'UNSAT '+str(i)+r' nodes (\d+) branches (\d+)',r.stdout);assert x
  print(r.stdout.strip(),flush=True);return tuple(map(int,x.groups()))
 with ThreadPoolExecutor(max_workers=4) as ex:stats=list(ex.map(embed,range(14)))
 print('all 14 embeddings UNSAT; nodes,branches:',tuple(map(sum,zip(*stats))))
