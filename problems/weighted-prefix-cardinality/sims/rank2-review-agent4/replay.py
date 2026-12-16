import json,subprocess,tempfile
from pathlib import Path
from reduced_profiles import WINDOWS,PROBS,profiles
root=Path(__file__).parent
with tempfile.TemporaryDirectory() as d:
 exe=Path(d)/'literal';subprocess.run(['g++','-std=c++17','-O3',str(root/'reduced_literal.cpp'),'-o',str(exe)],check=True)
 count=cases=nodes=tests=0
 for e,S in WINDOWS:
  for r in (1,2):
   for m in range(S+1):
    P=profiles(e,S,m,r)
    if not P:continue
    count+=len(P);cases+=1
    inp='\n'.join([f'{e} {S} {m} {r} {len(P)}']+[' '.join(str(v) for row in p[1:] for v in row) for p in P])+'\n'
    run=subprocess.run([str(exe)],input=inp,text=True,capture_output=True)
    print(run.stdout.strip(),flush=True)
    if run.returncode:print(run.stderr);raise SystemExit(run.returncode)
    fields=dict(x.split('=') for x in run.stdout.split())
    nodes+=int(fields['nodes']);tests+=int(fields['tests'])
 print('TOTAL',count,'nonempty cases',cases,'nodes',nodes,'tests',tests,flush=True)
 assert (count,cases,nodes,tests)==(149,8,3667,98096)
