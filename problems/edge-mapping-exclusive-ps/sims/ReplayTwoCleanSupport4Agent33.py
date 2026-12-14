#!/usr/bin/env python3
"""Regenerate all 48 literal CNFs; require verified Lean Std LRAT for each."""
import argparse,hashlib,itertools,json,pathlib,subprocess,sys,time
from TwoCleanSupport4Agent33 import build,dimacs

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',default='replay-two-clean33');p.add_argument('--first',type=int,default=0);p.add_argument('--last',type=int,default=48);p.add_argument('--cadical',default='cadical');p.add_argument('--checker',default='./Mask594LRAT33');p.add_argument('--keep',action='store_true');args=p.parse_args()
 assert 0<=args.first<args.last<=48
 root=pathlib.Path(args.root);root.mkdir(parents=True,exist_ok=True)
 cases=list(itertools.product((10,18,20),range(4),range(4)))
 assert len(cases)==48
 output=[];start=time.time()
 for idx in range(args.first,args.last):
  mask,m0,m1=cases[idx]
  dat=dimacs(build(mask,m0,m1))
  src=root/f'{idx:02d}-{mask}-{m0}{m1}.cnf';proof=src.with_suffix('.lrat')
  src.write_bytes(dat)
  solver=subprocess.run([args.cadical,'-q','--lrat','--no-binary',str(src),str(proof)],capture_output=True,text=True,timeout=60)
  if solver.returncode!=20:raise RuntimeError(f'{idx}: solver was not UNSAT, exit{solver.returncode} {solver.stdout[-100:]}')
  checked=subprocess.run([args.checker,str(src),str(proof)],capture_output=True,text=True,timeout=60)
  if checked.returncode!=0 or 'PASS Lean Std.LRAT' not in checked.stdout:raise RuntimeError(f'{idx}: Lean check failed, {checked.stdout} {checked.stderr}')
  output.append({'idx':idx,'mask':mask,'omissions':[m0,m1],'cnf_sha256':hashlib.sha256(dat).hexdigest(),'lrat_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),'status':'LEAN_UNSAT'})
  if not args.keep:src.unlink();proof.unlink()
 manifest=root/f'manifest_{args.first}_{args.last}.json'
 manifest.write_text(json.dumps(output,separators=(',',':'),sort_keys=True)+'\n')
 print('LEAN_UNSAT',len(output),'elapsed',round(time.time()-start,2),'manifest_sha256',hashlib.sha256(manifest.read_bytes()).hexdigest(),'manifest',manifest)
if __name__=='__main__':main()
