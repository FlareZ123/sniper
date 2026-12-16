#!/usr/bin/env python3
import concurrent.futures as cf, subprocess as sp, re, time, pathlib
N={(6,0):87,(6,1):4688,(6,2):7398,(7,0):1,(7,1):407,(7,2):859}
jobs=[(m,u,start,min(count,start+99)) for (m,u),count in N.items() for start in range(1,count+1,100)]
root=pathlib.Path('ranges53');root.mkdir(exist_ok=True)
def replay(j):
 m,u,a,b=j;p=root/f'{m}-{u}-{a}-{b}.log'
 t=time.monotonic();r=sp.run(['./degrees112',*map(str,j)],capture_output=True,text=True)
 ok=r.returncode==0 and not r.stdout.strip() and re.search(rf'done {b-a+1} rejected {b-a+1} surv 0\b',r.stderr)
 p.write_text(r.stderr+'\n'+r.stdout+'\n'+('PASS' if ok else 'FAIL')+f' {m} {u} {a} {b}\n')
 if not ok: raise RuntimeError((j,r.returncode,r.stdout[-1000:],r.stderr[-1000:]))
 return j,round(time.monotonic()-t,3)
with cf.ThreadPoolExecutor(max_workers=2) as pool:
 for j,t in pool.map(replay,jobs): print('PASS',*j,t,flush=True)
print('ALL',len(jobs),sum(N.values()),flush=True)
