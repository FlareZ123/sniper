#!/usr/bin/env python3
"""Bounded deterministic replay. Only Lean-checked UNSAT is counted."""
import argparse,hashlib,json,pathlib,re,subprocess,sys,tempfile
p=argparse.ArgumentParser()
p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int,default=1479)
p.add_argument('--step',type=int,default=1);p.add_argument('--seconds',type=int,default=150)
p.add_argument('--cutoff',type=int,default=5);p.add_argument('--rank',choices=['compare','perm'],default='compare')
p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean')
p.add_argument('--out',required=True);p.add_argument('--skip',default='')
args=p.parse_args();here=pathlib.Path(__file__).resolve().parent
raw=subprocess.check_output([sys.executable,str(here/'census309_agent9.py')])
assert hashlib.sha256(raw).hexdigest()=='96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81'
rows=[list(map(int,l.split()))for l in raw.decode().splitlines()];assert len(rows)==len(set(map(tuple,rows)))==1479
assert 0<=args.start<=args.end<=len(rows) and args.step>0 and args.seconds>0
skip={int(i)for i in args.skip.split(',')if i}
with open(args.out,'w')as out:
 for i in range(args.start,args.end,args.step):
  if i in skip:continue
  with tempfile.TemporaryDirectory()as d:
   cnf=pathlib.Path(d)/'a.cnf';proof=pathlib.Path(d)/'a.lrat'
   flags=['--cutoff',str(args.cutoff),'--rank',args.rank,'--redundant']
   subprocess.run([sys.executable,str(here/'rank_channel19.py'),str(cnf),*map(str,rows[i]),*flags],check=True,capture_output=True)
   rec={'index':i,'masks':rows[i],'cnf_sha256':hashlib.sha256(cnf.read_bytes()).hexdigest(),'cutoff':args.cutoff,'rank':args.rank,'redundant':True,'status':'UNRESOLVED'}
   try:
    run=subprocess.run([args.cadical,'--lrat','--no-binary','--quiet','-t',str(args.seconds),str(cnf),str(proof)],capture_output=True,timeout=args.seconds+15)
    rec['solver_exit']=run.returncode
    if run.returncode==20:
     check=subprocess.run([args.lean,'--run',str(here/'CheckRankLRAT9.lean'),str(cnf),str(proof)],capture_output=True,text=True,timeout=240)
     match=re.search(r'LRAT check PASS: (\d+) clauses, (\d+) proof actions',check.stdout)
     if check.returncode==0 and match:
      rec.update(status='UNSAT_LRAT',clauses=int(match[1]),actions=int(match[2]))
     else:rec['status']='CHECK_FAILED'
    elif run.returncode==10:rec['status']='SAT_RELAXATION'
   except subprocess.TimeoutExpired:rec['status']='TIMEOUT'
   line=json.dumps(rec,separators=(',',':'));out.write(line+'\n');out.flush();print(line,flush=True)
