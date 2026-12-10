#!/usr/bin/env python3
import argparse,hashlib,subprocess,tempfile,pathlib,time,sys,json,concurrent.futures as cf
from rank_sat19 import encode

def main():
 p=argparse.ArgumentParser();p.add_argument('input');p.add_argument('--lo',type=int,default=0);p.add_argument('--hi',type=int,default=10**9);p.add_argument('--mod',type=int,default=1);p.add_argument('--rem',type=int,default=0);p.add_argument('--seconds',type=int,default=180);p.add_argument('--jobs',type=int,default=1);p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean');p.add_argument('--checker',default=str(pathlib.Path(__file__).with_name('CheckRankLRAT9.lean')));p.add_argument('--mode',choices=['profile','literal'],default='profile');p.add_argument('--no-lean',action='store_true');a=p.parse_args()
 rows=[tuple(map(int,l.split()))for l in open(a.input)if l.strip()];assert all(len(r)==9 for r in rows)
 def one(i):
  row=rows[i];start=time.monotonic()
  with tempfile.TemporaryDirectory(prefix='rank19-')as d:
   cnf=pathlib.Path(d)/'in.cnf';proof=pathlib.Path(d)/'proof.lrat';c,_=encode(row[1:],a.mode);c.write(cnf);digest=hashlib.sha256(cnf.read_bytes()).hexdigest()
   args=[a.cadical,'-t',str(a.seconds),str(cnf)]
   if not a.no_lean:args=[a.cadical,'--lrat','--no-binary','-t',str(a.seconds),str(cnf),str(proof)]
   r=subprocess.run(args,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
   verdict='UNRESOLVED';check=''
   if r.returncode==20:
    if a.no_lean:verdict='UNSAT_NO_REPLAY'
    else:
     q=subprocess.run([a.lean,'--run',a.checker,str(cnf),str(proof)],capture_output=True,text=True);check=q.stdout+q.stderr
     if q.returncode==0 and 'LRAT check PASS' in check:verdict='UNSAT_LRAT'
     else:verdict='CHECK_FAILED'
   elif r.returncode==10:verdict='SAT_RELAXATION' if a.mode=='profile'else'SAT_LITERAL'
   return dict(index=i,row=row,mode=a.mode,cnf=digest,vars=c.n,clauses=len(c.clauses),exit=r.returncode,verdict=verdict,lean=check.strip(),seconds=round(time.monotonic()-start,3))
 ids=[i for i in range(a.lo,min(len(rows),a.hi))if i%a.mod==a.rem]
 with cf.ThreadPoolExecutor(max_workers=a.jobs)as pool:
  for f in cf.as_completed([pool.submit(one,i)for i in ids]):print(json.dumps(f.result(),separators=(',',':')),flush=True)
if __name__=='__main__':main()
