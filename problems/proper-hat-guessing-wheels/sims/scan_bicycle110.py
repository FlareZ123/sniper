#!/usr/bin/env python3
"""Solve necessary full P5 CNFs for minimal connected bicycles.
Only a Lean-checked LRAT proof counts as an exclusion. SAT models are checked
against literal local guessing rules and all proper two-world path words.
"""
import argparse,concurrent.futures as cf,hashlib,itertools,json,os,pathlib,re,subprocess as sp,sys,time
P=pathlib.Path(__file__).resolve().parent

def sha(p):return hashlib.sha256(pathlib.Path(p).read_bytes()).hexdigest()

def check_model(E,keys,model,out):
 E=[tuple(map(int,e)) for e in E.split()];active=sorted(set(itertools.chain.from_iterable(E)));Q=range(10)
 vals={int(x) for l in pathlib.Path(model).read_text().splitlines() if l.startswith('v ') for x in l[2:].split() if int(x)>0}
 T={}
 for k,x in json.loads(pathlib.Path(keys).read_text()):
  if k[0] in ('F','T','M') and x in vals:
   key=tuple(k[:-1]);assert key not in T;T[key]=k[-1]
 n=0
 for h in active:
  for b in Q:
   if h==b:continue
   for s in range(2):assert T['F',s,h,b] not in (h,b)
   for c in Q:
    if c==h:continue
    for s in range(2):assert T['T',s,h,b,c] not in (h,b,c)
    assert T['M',h,b,c] not in (h,b,c)
 def hit(h,w):
  a,b,c,d,e=w
  return (T['F',0,h,b]==a or T['T',0,h,a,c]==b or T['M',h,b,d]==c or T['T',1,h,e,c]==d or T['F',1,h,d]==e)
 for h,k in E:
  D=[x for x in Q if x not in (h,k)]
  for w in itertools.product(D,repeat=5):
   if any(x==y for x,y in zip(w,w[1:])):continue
   n+=1;assert hit(h,w) or hit(k,w),(h,k,w)
 pathlib.Path(out).write_text(json.dumps({'edges':E,'table':[[list(k),v] for k,v in sorted(T.items())]},separators=(',',':'))+'\n')
 return n

def run(job):
 i,case,out,limit,seed,gen=job;edges=case['edges'];name=out/f'{i}-{seed}';cnf=pathlib.Path(str(name)+'.cnf');lrat=pathlib.Path(str(name)+'.lrat');keys=pathlib.Path(str(name)+'.keys');log=pathlib.Path(str(name)+'.log');result=pathlib.Path(str(name)+'.json');start=time.time();rec=dict(index=i,signature=case['signature'],edges=edges,seed=seed,generator=gen)
 try:
  sp.run([sys.executable,str(P/gen),edges,str(name),'full'],check=True,capture_output=True,timeout=60)
  with log.open('w') as f:r=sp.run([os.environ.get('CADICAL','cadical'),'--lrat',f'--seed={seed}','-t',str(limit),str(cnf),str(lrat)],stdout=f,stderr=sp.STDOUT,timeout=limit+20)
  rec['solver_exit']=r.returncode
  if r.returncode==20:
   q=sp.run([os.environ.get('LEAN','lean'),'--error=hasSorry','--run',str(P/'P5GlobalCheck110.lean'),str(cnf),str(lrat)],capture_output=True,text=True,timeout=600)
   rec['checker_exit']=q.returncode;rec['checker_log']=q.stdout[-1000:]+q.stderr[-1000:];m=re.search(r'PASS (\d+) clauses (\d+) actions',q.stdout)
   if q.returncode==0 and m:
    rec.update(status='PASS',clauses=int(m[1]),actions=int(m[2]),cnf=sha(cnf),lrat=sha(lrat));lrat.unlink();cnf.unlink();keys.unlink()
   else:rec['status']='UNCHECKED_UNSAT'
  elif r.returncode==10:
   rec['worlds']=check_model(edges,keys,log,str(name)+'.table.json');rec['status']='SAT_CHECKED'
  else:
   rec['status']='UNKNOWN';lrat.unlink(missing_ok=True);cnf.unlink(missing_ok=True);keys.unlink(missing_ok=True)
 except Exception as e:rec['status']='ERROR';rec['error']=repr(e)
 rec['seconds']=round(time.time()-start,1);result.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps(rec),flush=True);return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('cases',type=pathlib.Path);p.add_argument('--out',type=pathlib.Path,required=True);p.add_argument('--limit',type=int,default=300);p.add_argument('--seed',type=int,default=0);p.add_argument('--jobs',type=int,default=2);p.add_argument('--generator',default='p5_tight_intermediate110.py');p.add_argument('--indices',nargs='*',type=int);a=p.parse_args();cases=json.loads(a.cases.read_text());a.out.mkdir(parents=True,exist_ok=True);indices=a.indices if a.indices is not None else list(range(len(cases)))
 with cf.ThreadPoolExecutor(a.jobs) as ex:rs=list(ex.map(run,[(i,cases[i],a.out,a.limit,a.seed,a.generator) for i in indices]))
 print('TOTAL',len(rs),'checked',sum(r['status']=='PASS' for r in rs),'SAT',sum(r['status']=='SAT_CHECKED' for r in rs),'actions',sum(r.get('actions',0) for r in rs),flush=True)
if __name__=='__main__':main()
