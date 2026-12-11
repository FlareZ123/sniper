#!/usr/bin/env python3
"""Recreate exact finite exclusions. Run in an empty scratch directory.
Pass absolute path to the sims directory. Exits nonzero on any missing profile.
"""
import argparse, json, os, pathlib, subprocess, sys
from itertools import combinations_with_replacement

ap=argparse.ArgumentParser()
ap.add_argument('sims',type=pathlib.Path)
ap.add_argument('E',type=int,choices=(24,25))
ap.add_argument('--workers',type=int,default=3)
args=ap.parse_args()
sims=args.sims.resolve();E=args.E;n={24:906,25:938}[E]
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1'

def run(cmd,**kw):
 return subprocess.run([str(x) for x in cmd],check=True,**kw)
def py(name,*a,**kw):return run([sys.executable,sims/name,*a],**kw)
def build(name,src):run(['g++','-O3','-std=c++17',sims/src,'-o',name])
for target,src in [('orbits','orbits77.cpp'),('balls','balls77.cpp')]:
 if not pathlib.Path(target).exists():build(target,src)
if not pathlib.Path('types_6_10.txt').exists():py('anticodes77.py',6)
for cut in ('','2','3','4','5'):
 for s in range(11):
  if not pathlib.Path(f'orb_6_{cut}_{s}.rhs').exists():run(['./orbits',6,cut,s])
 for p in ((12,14,16,18,20,22,24,26,28) if not cut else (12,16,18,24,28)):
  if not pathlib.Path(f'orbball_6_{cut}_{p}.rhs').exists():run(['./balls',6,cut,p])
seen=set();ledgers={}

def stage(name,model,ids,cut='',full=False):
 ids=[i for i in ids if i not in seen]
 if not ids:return
 f=pathlib.Path(f'{E}_{name}.jsonl')
 if not f.exists():
  cmd=[E,*ids,'--workers',args.workers] if model=='six_sorted_shadow77.py' else [6,E,*ids,'--cuts',cut,'--workers',args.workers]+(['--fullcap'] if full else [])
  with f.open('w') as out:py(model,*cmd,stdout=out)
 rows=[json.loads(line) for line in f.read_text().splitlines() if line.strip()]
 for r in rows:
  i=r['index']
  assert 0<=i<n
  if r['certificate'] and i not in seen:
   assert i in ids
   seen.add(i);ledgers.setdefault(model,[]).append(r)
 print('stage',name,'covered',len(seen),'of',n,flush=True)

if E==24:
 if not pathlib.Path('families.txt').exists():
  build('precompute_shadow','six_sorted_shadow77.cpp');run(['./precompute_shadow'])
 stage('shadow','six_sorted_shadow77.py',range(227))
 stage('orbitroot','orbit_model77.py',range(n))
 stage('orbit3','orbit_model77.py',range(n),'3')
for cut in ('','3','2','4','5'):
 stage('ball'+(cut or 'root'),'orbit_ball_model77.py',range(n),cut)
for cut in ('2','3','4','5',''):
 stage('full'+(cut or 'root'),'orbit_ball_model77.py',range(n),cut,True)
for model,rows in ledgers.items():
 f=pathlib.Path(f'{E}_{model}.certified.jsonl');f.write_text(''.join(json.dumps(r,separators=(',',':'))+'\n' for r in rows))
 prefix=[E] if model=='six_sorted_shadow77.py' else [6,E]
 py(model,*prefix,'--verify',f,'--workers',args.workers)
missing=sorted(set(range(n))-seen)
print('FINAL',len(seen),'of',n,'missing',missing,flush=True)
if missing:sys.exit(1)
