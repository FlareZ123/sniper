#!/usr/bin/env python3
import os,sys,time,subprocess,tempfile,concurrent.futures,argparse,shutil
from independent_sat49 import incidence,leaf_assign,problem
from cnf49 import CNF

def cases(k,L,M,a):
 q=k//2+M-L;idx=0
 for p in range(min(a,L)+1):
  if a-p<2*(M-L+1)-(k%2):continue
  for rows,b in incidence(a,p):
   if b+(k-a-b)//2<=q or k-b<=q:continue
   c=k-a-b
   if c<0:continue
   for lam in leaf_assign(rows,b,c,L,p):
    idx+=1;yield idx,rows,b,lam,q

def main():
 p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('L',type=int);p.add_argument('M',type=int);p.add_argument('a',type=int);p.add_argument('--indices');p.add_argument('--workers',type=int,default=2);p.add_argument('--timeout',type=int,default=300);p.add_argument('--proofdir');p.add_argument('--expect',type=int);p.add_argument('--cadical',default=os.getenv('CADICAL') or shutil.which('cadical'));args=p.parse_args()
 k,L,M,a=args.k,args.L,args.M,args.a;inds=set(map(int,args.indices.split(','))) if args.indices else None;cad=args.cadical
 if not cad:raise SystemExit('Specify --cadical or install cadical')
 def solve(case):
  idx,rows,b,lam,q=case;start=time.monotonic();c=CNF();c.read(problem(k,L,M,rows,b,lam,q));
  with tempfile.TemporaryDirectory() as td:
   cnf=os.path.join(td,'input.cnf');c.write(cnf);cmd=[cad,'-t',str(args.timeout),'-q',cnf]
   if args.proofdir:
    os.makedirs(args.proofdir,exist_ok=True);cnf=os.path.join(args.proofdir,f'case{idx}.cnf');c.write(cnf);cmd=[cad,'-t',str(args.timeout),'-q','--lrat','--no-binary',cnf,os.path.join(args.proofdir,f'case{idx}.lrat')]
   r=subprocess.run(cmd,capture_output=True,text=True);status={10:'sat',20:'unsat',0:'unknown'}.get(r.returncode,'error')
   return idx,status,round(time.monotonic()-start,2),r.stdout[:1000] if status!='unsat' else ''
 todo=[c for c in cases(k,L,M,a) if inds is None or c[0] in inds];counts={}
 with concurrent.futures.ThreadPoolExecutor(args.workers) as ex:
  for f in concurrent.futures.as_completed([ex.submit(solve,c) for c in todo]):
   i,status,t,details=f.result();counts[status]=counts.get(status,0)+1;print(i,status,t,details,flush=True)
 print('TOTAL',len(todo),counts,flush=True)
 if args.expect is not None and len(todo)!=args.expect:sys.exit(1)
 if counts.get('unsat',0)!=len(todo):sys.exit(1)
if __name__=='__main__':main()
