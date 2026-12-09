#!/usr/bin/env python3
"""Replay 23-space lower bound given preceding bin and 22-space theorems."""
import os,re,subprocess,sys,tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
P=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as td:
 d=Path(td)
 env=dict(os.environ,N='23',M='23')
 subprocess.run([sys.executable,str(P/'mu5filter.py')],cwd=d,env=env,check=True)
 cases=d/'cases23m23.txt';assert len(cases.read_text().splitlines())==23
 exe=d/'embed23'
 subprocess.run(['g++','-O3','-std=c++20',str(P/'embed23.cpp'),'-o',str(exe)],check=True)
 def embed(i):
  r=subprocess.run([str(exe),str(cases),str(i)],capture_output=True,text=True)
  assert r.returncode==0 and 'pairmode 0' in r.stderr,(i,r.stdout,r.stderr)
  m=re.match(r'UNSAT '+str(i)+r' nodes (\d+) branches (\d+)',r.stdout);assert m
  print(r.stdout.strip(),flush=True);return tuple(map(int,m.groups()))
 with ThreadPoolExecutor(max_workers=4) as ex:stats=list(ex.map(embed,range(23)))
 print('all 23 embeddings UNSAT; nodes,branches:',tuple(map(sum,zip(*stats))))
