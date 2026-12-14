#!/usr/bin/env python3
"""448 mask596 cases: 112 analytical A35 exclusions + 336 Lean LRAT refutations."""
import argparse,hashlib,itertools,json,pathlib,subprocess,sys,time
from Mask596Static33 import build,dimacs

def verify_sat(model,clauses):
 return all(any((l>0)==(abs(l) in model) for l in clause) for clause in clauses)

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',default='replay596');p.add_argument('--first',type=int,default=0);p.add_argument('--last',type=int,default=448);p.add_argument('--cadical',default='cadical');p.add_argument('--checker',default='./Mask594LRAT33');p.add_argument('--status-only',action='store_true');args=p.parse_args()
 assert 0<=args.first<args.last<=448
 root=pathlib.Path(args.root);root.mkdir(parents=True,exist_ok=True)
 cases=list(itertools.product(range(4),range(4),itertools.combinations(range(8),6)))
 manifest=[];beg=time.monotonic()
 for idx in range(args.first,args.last):
  m1,m2,odd=cases[idx]
  # At site 3 the (a,b)=(0,1) profile forbids even u3=2, independently
  # of the other SAT clauses; retain these cases explicitly in the manifest.
  if 3 not in odd:
   manifest.append({'case':idx,'missing':[0,m1,m2,1],'odd':list(odd),'status':'A35_ANALYTICALLY_EXCLUDED'})
   continue
  n,cls,var=build(m1,m2,odd);data=dimacs(n,cls)
  ident=f'{idx:03d}_{m1}{m2}_{"".join(map(str,odd))}'
  cnf=root/(ident+'.cnf');lrat=root/(ident+'.lrat');cnf.write_bytes(data)
  proc=subprocess.run([args.cadical,'-q','--lrat','--no-binary',str(cnf),str(lrat)],capture_output=True,text=True,timeout=60)
  if proc.returncode==20:
   if not args.status_only:
    ck=subprocess.run([args.checker,str(cnf),str(lrat)],capture_output=True,text=True,timeout=60)
    if ck.returncode!=0 or 'PASS Lean Std.LRAT' not in ck.stdout:
     raise RuntimeError(f'{ident} proof rejected: {ck.returncode} {ck.stdout} {ck.stderr}')
   status='LEAN_UNSAT' if not args.status_only else 'SOLVER_UNSAT'
  elif proc.returncode==10:
   positives=set()
   for line in proc.stdout.splitlines():
    if line.startswith('v '):positives.update(int(x) for x in line.split()[1:] if int(x)>0)
   if not verify_sat(positives,cls):raise RuntimeError(f'{ident}: claimed SAT does not satisfy all clauses')
   status='SAT_RELAXATION_ONLY'
  else:raise RuntimeError(f'{ident} solver unexpected exit {proc.returncode}: {proc.stderr[-500:]}')
  rec={'case':idx,'missing':[0,m1,m2,1],'odd':list(odd),'vars':n,'clauses':len(cls),'cnf_sha256':hashlib.sha256(data).hexdigest(),'status':status}
  if proc.returncode==20:rec['lrat_sha256']=hashlib.sha256(lrat.read_bytes()).hexdigest()
  manifest.append(rec)
  if len(manifest)%28==0:print(f'checked {len(manifest)}/{args.last-args.first}; elapsed {time.monotonic()-beg:.1f}s',flush=True)
  if not args.status_only and lrat.exists():lrat.unlink()
  cnf.unlink()
 result=root/f'manifest_{args.first}_{args.last}.json'
 result.write_text(json.dumps(manifest,separators=(',',':'),sort_keys=True)+'\n')
 print('CASE COUNT',len(manifest),'UNSAT',sum(r['status']=='LEAN_UNSAT' for r in manifest),'A35 ANALYTIC',sum(r['status']=='A35_ANALYTICALLY_EXCLUDED' for r in manifest),'SAT RELAXATION',sum(r['status']=='SAT_RELAXATION_ONLY' for r in manifest),'MANIFEST',result,'SHA256',hashlib.sha256(result.read_bytes()).hexdigest())
 return 0
if __name__=='__main__':sys.exit(main())
