#!/usr/bin/env python3
"""Run residual twelve-edge cases and accept exclusions only via Lean LRAT."""
import argparse,concurrent.futures as cf,hashlib,json,os,pathlib,re,subprocess as sp,sys,time
P=pathlib.Path(__file__).resolve().parent
RES=[1,2,13,21,22,23,24,29,43,49,60,61,77,81,82,83,122,128,129,130,142,158,159,169,170,172,173,175,176,192,196,237,314,325,332]
PIN='743b9edfc58263831455e3c1861aa76e44301d12bcec0bcda6c7e716b3468d1c'
def sha(p):return hashlib.sha256(pathlib.Path(p).read_bytes()).hexdigest()
def run(job):
 i,edges,out,mode,limit,seed,generator=job
 name=out/f'{i}-{mode}-{seed}';cnf=pathlib.Path(str(name)+'.cnf');lrat=pathlib.Path(str(name)+'.lrat');keys=pathlib.Path(str(name)+'.keys');log=pathlib.Path(str(name)+'.log');result=pathlib.Path(str(name)+'.json');start=time.time();rec=dict(index=i,edges=edges,mode=mode,seed=seed,generator=generator)
 try:
  sp.run([sys.executable,str(P/generator),edges,str(name),mode],check=True,capture_output=True,timeout=60)
  with log.open('w') as f:r=sp.run([os.environ.get('CADICAL','cadical'),'--lrat',f'--seed={seed}','-t',str(limit),str(cnf),str(lrat)],stdout=f,stderr=sp.STDOUT,timeout=limit+20)
  rec['solver_exit']=r.returncode
  if r.returncode==20:
   q=sp.run([os.environ.get('LEAN','lean'),'--error=hasSorry','--run',str(P/'P5GlobalCheck110.lean'),str(cnf),str(lrat)],capture_output=True,text=True,timeout=600)
   rec['checker_exit']=q.returncode;rec['checker_log']=q.stdout[-1000:]+q.stderr[-1000:]
   m=re.search(r'PASS (\d+) clauses (\d+) actions',q.stdout)
   if q.returncode==0 and m:
    rec.update(status='PASS',clauses=int(m[1]),actions=int(m[2]),cnf=sha(cnf),lrat=sha(lrat));lrat.unlink();cnf.unlink();keys.unlink()
   else:rec['status']='UNCHECKED_UNSAT'
  elif r.returncode==10:rec['status']='SAT'
  else:
   rec['status']='UNKNOWN';lrat.unlink(missing_ok=True);cnf.unlink(missing_ok=True);keys.unlink(missing_ok=True)
 except Exception as e:rec['status']='ERROR';rec['error']=repr(e)
 rec['seconds']=round(time.time()-start,1);result.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps(rec),flush=True);return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('--out',type=pathlib.Path,required=True);p.add_argument('--layer',type=pathlib.Path,required=True);p.add_argument('--mode',choices=['center','ends','coupled','full'],default='full');p.add_argument('--generator',choices=['p5_lehman_modes110.py','p5_rank_modes110.py','p5_tight_intermediate110.py','p5_complement_rank110.py'],default='p5_lehman_modes110.py');p.add_argument('--limit',type=int,default=120);p.add_argument('--seed',type=int,default=0);p.add_argument('--jobs',type=int,default=3);p.add_argument('--cases',nargs='*',type=int,default=RES);a=p.parse_args();assert sha(a.layer)==PIN;layer=a.layer.read_text().splitlines();a.out.mkdir(parents=True,exist_ok=True);assert set(a.cases)<=set(RES)
 with cf.ThreadPoolExecutor(a.jobs) as ex:rs=list(ex.map(run,[(i,layer[i].strip(),a.out,a.mode,a.limit,a.seed,a.generator) for i in a.cases]))
 print('TOTAL',len(rs),'checked',sum(r['status']=='PASS' for r in rs),'SAT',sum(r['status']=='SAT' for r in rs),'actions',sum(r.get('actions',0) for r in rs),flush=True)
if __name__=='__main__':main()
