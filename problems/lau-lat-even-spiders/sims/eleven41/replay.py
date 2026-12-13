#!/usr/bin/env python3
"""Literal edge data -> independently checked rows -> strict Lean modules."""
import argparse, concurrent.futures, hashlib, os, subprocess, sys
from pathlib import Path
from pack import materialize
ALPH='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_'
ROOT=Path(__file__).resolve().parent

def cases(path):
 out={}
 for line in Path(path).read_text().splitlines():
  k,H,O,h,s=line.split(); k,H,O,h=map(int,(k,H,O,h));assert k not in out and len(s)==22*k
  es=[64*ALPH.index(s[i])+ALPH.index(s[i+1]) for i in range(0,len(s),2)];rows=[]
  for i in range(k):
   e=es[11*i:11*i+11];v=[(O if j%2==0 else H)-e[j]-(e[j+1] if j<10 else 0) for j in range(11)];rows.append(e+v)
  assert H!=O and h+sum(r[0] for r in rows)==H
  assert sorted([h]+[x for r in rows for x in r])==list(range(1,22*k+2))
  for r in rows:
   assert all(r[11+j]+r[j]+(r[j+1] if j<10 else 0)==(O if j%2==0 else H) for j in range(11))
  out[k]=(H,O,h,s)
 assert sorted(out)==list(range(3,85));return out

def generate(data,build):
 build.mkdir(parents=True,exist_ok=True)
 for f in ('Core.lean','Bound.lean'):(build/f).write_bytes((ROOT/f).read_bytes())
 for k,(H,O,h,s) in data.items():
  es=[64*ALPH.index(s[i])+ALPH.index(s[i+1]) for i in range(0,len(s),2)]
  rows=[]
  for i in range(k):
   e=es[11*i:11*i+11];v=[(O if j%2==0 else H)-e[j]-(e[j+1] if j<10 else 0) for j in range(11)];rows.append(e+v)
  (build/f'W{k}.lean').write_text(f'''import Core\nnamespace SpiderEleven41\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\ndef rows{k} : List (List Nat) := {rows}\ntheorem witness{k} : LiteralTwo {k} {H} {O} {h} rows{k} := by\n  apply check_sound\n  rfl\n#print axioms witness{k}\nend SpiderEleven41\n''')
 imports='import Bound\n'+''.join(f'import W{k}\n' for k in data)
 disj=' ∨ '.join(f'k = {k}' for k in data); pats=' | '.join('rfl' for _ in data); casestr=''.join(f'    · exact ⟨_,_,_,_,witness{k}⟩\n' for k in data)
 (build/'Aggregate.lean').write_text(imports+f'''namespace SpiderEleven41\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\ntheorem exact_two11 (k : Nat) (hk : 3 ≤ k) : (∃ H O h rs, LiteralTwo k H O h rs) ↔ k ≤ 84 := by\n  constructor\n  · rintro ⟨H,O,h,rs,hw⟩\n    by_cases h : k ≤ 84\n    · exact h\n    · exact False.elim (no_two11 (by omega) hw)\n  · intro hle\n    have hc : {disj} := by omega\n    rcases hc with {pats}\n{casestr}#print axioms exact_two11\nend SpiderEleven41\n''')

def main():
 p=argparse.ArgumentParser();p.add_argument('--data',default=None);p.add_argument('--data-only',action='store_true');p.add_argument('--generate-only',action='store_true');p.add_argument('--build',default=str(ROOT/'fastbuild'));p.add_argument('--lean',default='lean');p.add_argument('--jobs',type=int,default=4);p.add_argument('--low',type=int,default=3);p.add_argument('--high',type=int,default=84);p.add_argument('--aggregate',action='store_true');p.add_argument('--resume',action='store_true');a=p.parse_args()
 if a.data is None:
  raw=materialize(ROOT).encode();assert hashlib.sha256(raw).hexdigest()=='f2b8a6108c22794153d0b7de3a34fe022d39e12686b0ed3dddfe5ab7006b7116'
  a.data=str(Path(a.build).resolve()/'decoded-edges11.txt');Path(a.data).parent.mkdir(parents=True,exist_ok=True);Path(a.data).write_bytes(raw)
 data=cases(a.data);print('literal PASS:',len(data),'cases,',sum(data),'legs; sha256',hashlib.sha256(Path(a.data).read_bytes()).hexdigest(),flush=True)
 if a.data_only:return
 build=Path(a.build).resolve();generate(data,build)
 if a.generate_only:return
 env=dict(os.environ,LEAN_PATH=str(build));
 def run(name):
  log=build/(name+'.log');r=subprocess.run([a.lean,'-DwarningAsError=true','-j','1','-o',name+'.olean',name+'.lean'],cwd=build,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT);log.write_bytes(r.stdout)
  if r.returncode:raise RuntimeError(name+': '+r.stdout.decode(errors='replace'))
  for line in r.stdout.decode().splitlines():
   if 'depends on axioms:' in line:
    axioms=line.split('depends on axioms:',1)[1].strip().strip('[]');assert set(x.strip() for x in axioms.split(',') if x.strip())<={'propext','Classical.choice','Quot.sound'},line
  print('Lean PASS',name,flush=True)
 for n in ('Core','Bound'):
  if not a.resume or not (build/(n+'.olean')).exists():run(n)
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as ex:
  list(ex.map(run,[f'W{k}' for k in range(a.low,a.high+1) if not a.resume or not (build/f'W{k}.olean').exists()]))
 if a.aggregate or (a.low==3 and a.high==84):run('Aggregate')
if __name__=='__main__':main()
