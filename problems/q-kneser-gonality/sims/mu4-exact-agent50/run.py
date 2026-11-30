#!/usr/bin/env python3
"""Replay the exact 21-space result. No node/time cutoffs."""
from pathlib import Path
import itertools, re, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
P=Path(__file__).resolve().parent
bases=[
 (1,2,4,8),(1,2,4,16),(24,32,64,128),(24,33,64,128),(24,32,64,130),
 (24,35,64,131),(24,32,68,128),(25,49,66,132),(25,48,66,132),
 (26,36,67,150),(26,36,67,148),(27,53,65,146),(27,54,65,145),
 (28,38,87,133),(28,38,83,133),(29,55,85,129),(29,50,80,129),
 (30,34,84,147),(30,34,82,149),(31,51,86,151),(31,52,81,144)]
def span(b):
 s={0}
 for x in b:s|={x^y for y in s}
 assert len(s)==16
 return frozenset(s-{0})
S=list(map(span,bases))
assert len(set(S))==21 and sum(bool(a&b) for a,b in itertools.combinations(S,2))==18
print('upper witness: 21 distinct spaces, 18 edges',flush=True)
bad={'11122244','11122334','11123333','11222234','11222333','12222233'}
profiles=[''.join(map(str,p)) for p in itertools.combinations_with_replacement(range(1,5),8) if sum(p)==17]
assert len(profiles)==11
def run(args):return subprocess.run(list(map(str,args)),capture_output=True,text=True,check=False)
with tempfile.TemporaryDirectory() as td:
 d=Path(td)
 for name in ['graph','occupancy','embed']:
  subprocess.run(['g++','-O3','-std=c++20',str(P/(name+'.cpp')),'-o',str(d/name)],check=True)
 def profile(p):
  r=run([d/'occupancy',0,10,*p])
  if p in bad:assert r.returncode==0 and 'UNSAT all' in r.stdout,(p,r.stdout,r.stderr)
  else:assert r.returncode==1 and 'SAT orbit' in r.stderr,(p,r.stdout,r.stderr)
  print('occupancy',p,'UNSAT' if p in bad else 'SAT',flush=True)
 with ThreadPoolExecutor(max_workers=4) as ex:list(ex.map(profile,profiles))
 chunks=[(0,20),(20,45),(45,70),(70,86)]
 def graph(ab):
  a,b=ab;r=run([d/'graph',a,b]);assert r.returncode==0,r.stderr
  f=d/f'graphs{a}-{b}.txt';f.write_text(r.stdout);print(r.stderr.strip().splitlines()[-1],flush=True);return f
 with ThreadPoolExecutor(max_workers=4) as ex:files=list(ex.map(graph,chunks))
 cases=d/'cases.txt'
 subprocess.run([sys.executable,str(P/'refine.py'),str(cases),*map(str,files)],check=True)
 rows=cases.read_text().splitlines();assert len(rows)==77 and rows[72].split()[0]=='45'
 def embed(item):
  i,vertical=item;args=[d/'embed',cases,i]
  if vertical:args += [0,0,1000000,'verbose',1]
  r=run(args)
  assert r.returncode==0 and re.match(r'^UNSAT '+str(i)+r'\b',r.stdout),(i,vertical,r.stdout,r.stderr)
  assert ('pairmode 1' in r.stderr)==(i==72)
  m=re.search(r'nodes (\d+) branches (\d+)',r.stdout);assert m,(i,r.stdout)
  print('embedding',i,'vertical' if vertical else '',r.stdout.strip(),flush=True)
  return tuple(map(int,m.groups()))
 with ThreadPoolExecutor(max_workers=4) as ex:stats=list(ex.map(embed,[(i,False) for i in range(77)]+[(72,True)]))
 print('all 78 embedding runs UNSAT; nodes, branches:',tuple(map(sum,zip(*stats))))
