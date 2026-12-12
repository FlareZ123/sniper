#!/usr/bin/env python3
"""Exhaustive signed prime-power base list and resumable exact replay.
Run census13 executable in the same directory. WARM13 is an optional untrusted
hint file; the executable verifies every accepted hint by exact arithmetic.
"""
import argparse,concurrent.futures as cf,math,os,subprocess,re,json,time
from pathlib import Path

def domain(bits,min_exp):
 X=1<<bits;P=math.isqrt(X-1) if min_exp==2 else int((X-1)**(1/min_exp))+2
 while (P+1)**min_exp<X:P+=1
 while P**min_exp>=X:P-=1
 sieve=bytearray(b'\x01')*(P+1);sieve[:2]=b'\x00\x00'
 for p in range(2,math.isqrt(P)+1):
  if sieve[p]:sieve[p*p:P+1:p]=b'\x00'*((P-p*p)//p+1)
 out=[]
 for p in range(2,P+1):
  if sieve[p]:
   x=p**min_exp;e=min_exp
   while x<X:
    out.extend([(x,p,e),(-x,p,e)]);x*=p;e+=1
 assert len({a for a,p,e in out})==len(out)
 return sorted(out,key=lambda r:(-r[2],-abs(r[0]),-r[0]))

def main():
 p=argparse.ArgumentParser();p.add_argument('--bits',type=int,default=29);p.add_argument('--min-exp',type=int,default=2);p.add_argument('--workers',type=int,default=4);p.add_argument('--out',default='census13.jsonl');p.add_argument('--limit',type=int,default=0);p.add_argument('--warm',default='warm13.txt');ns=p.parse_args();d=domain(ns.bits,ns.min_exp);path=Path(ns.out);done={}
 if path.exists():
  for l in path.read_text().splitlines():
   r=json.loads(l);assert r['a'] not in done;done[r['a']]=r
 todo=[t for t in d if t[0] not in done];print('domain',len(d),'done',len(done),'todo',len(todo),'cube/higher',sum(e>=3 for a,p,e in d),flush=True)
 if ns.limit:todo=todo[:ns.limit]
 def run(t):
  a,p,e=t;env=os.environ.copy()
  if ns.warm and Path(ns.warm).exists():env['WARM13']=ns.warm
  r=subprocess.run(['./census13','0',str(a)],env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=120)
  last=r.stdout.splitlines()[-1] if r.stdout else '';m=re.fullmatch(r'VERIFIED bases 1 intervals (\d+) direct (\d+) integer roots (\d+) tries (\d+) maxdim (\d+) warm (\d+)',last)
  if r.returncode or not m or 'HIT ' in r.stdout:raise RuntimeError((t,r.returncode,r.stdout[-3000:]))
  z=list(map(int,m.groups()));return dict(a=a,p=p,e=e,intervals=z[0],direct=z[1],roots=z[2],tries=z[3],maxdim=z[4],warm=z[5])
 count=0;tm=time.monotonic()
 with path.open('a',buffering=1) as f,cf.ThreadPoolExecutor(max_workers=ns.workers) as pool:
  # Submit all cases; a timed external interruption cannot create a pass record
  # until the exact process has completed successfully.
  for future in cf.as_completed([pool.submit(run,t) for t in todo]):
   r=future.result();f.write(json.dumps(r,separators=(',',':'))+'\n');done[r['a']]=r;count+=1
   if count%25==0:print('completed',count,'total',len(done),'seconds',round(time.monotonic()-tm,2),flush=True)
 selected=[done[a] for a,p,e in d if a in done];print('SUMMARY',len(selected),'of',len(d),'intervals',sum(r['intervals'] for r in selected),'direct',sum(r['direct'] for r in selected),'roots',sum(r['roots'] for r in selected),'warm',sum(r['warm'] for r in selected),'maxdim',max([r['maxdim'] for r in selected]or[0]),flush=True)
 assert len(selected)==len(d) or ns.limit
if __name__=='__main__':main()
