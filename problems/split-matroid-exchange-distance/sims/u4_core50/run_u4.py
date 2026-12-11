#!/usr/bin/env python3
"""Reproduce the full U=4 core exclusion. Python 3 standard library + C++17.
Run from any directory: python3 run_u4.py
"""
import collections, json, pathlib, subprocess, tempfile, argparse
from packing_u4 import check_graph
ROOT=pathlib.Path(__file__).resolve().parent
PATS=['1111','211','22','31']
EXPECT={(4,'1111'):(4,16),(6,'1111'):(27,2238),(8,'1111'):(7,0)}
parser=argparse.ArgumentParser()
parser.add_argument('--n',type=int,choices=(2,4,6,8,10))
parser.add_argument('--pattern',choices=PATS)
args=parser.parse_args()
with tempfile.TemporaryDirectory() as td:
 exe=pathlib.Path(td)/'enum_u4_fast'
 subprocess.run(['g++','-O3','-std=c++17','-Wall','-Wextra',str(ROOT/'enum_u4_fast.cpp'),'-o',str(exe)],check=True)
 total=collections.Counter();total_models=0
 for n in ((args.n,) if args.n else (2,4,6,8,10)):
  for pat in PATS:
   if len(pat)>n or (args.pattern and pat!=args.pattern):continue
   r=subprocess.run([str(exe),str(n),pat],text=True,capture_output=True,check=True)
   print(r.stderr.strip().splitlines()[-1],flush=True)
   models=[json.loads(line) for line in r.stdout.splitlines()]
   stats=collections.Counter()
   for m in models:
    s,f=check_graph(m,n)
    stats.update(s)
    assert f is None,(n,pat,m,f)
   assert (len(models),stats['cut_matchings'])==EXPECT.get((n,pat),(0,0)),(n,pat,len(models),stats)
   total_models+=len(models);total.update(stats)
   print('LITERAL',n,pat,len(models),dict(stats),flush=True)
 assert total['packing_survivors']==0
 if not args.n and not args.pattern:
  assert total_models==38 and total['cut_matchings']==2254
  print('U4 EXCLUDED',total_models,dict(total),flush=True)
 else:print('SELECTED CASES EXCLUDED',total_models,dict(total),flush=True)
