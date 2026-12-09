#!/usr/bin/env python3
"""Shard the accelerated six-clique frontier, preserving UNKNOWN explicitly."""
import argparse, concurrent.futures as cf, json, pathlib as P, subprocess as sp, time
p=argparse.ArgumentParser()
p.add_argument('--order',type=int,required=True,choices=[33,34])
p.add_argument('--shard',type=int,required=True)
p.add_argument('--shards',type=int,required=True)
p.add_argument('--timeout',type=int,default=240)
p.add_argument('--jobs',type=int,default=2)
p.add_argument('--out',required=True)
p.add_argument('--solver',required=True)
p.add_argument('--filter',required=True)
a=p.parse_args()
out=P.Path(a.out);out.mkdir(parents=True,exist_ok=True)
manifest=json.loads((P.Path(__file__).parent/'frontier33_agent17.json').read_text())
raw=sp.check_output([a.filter,str(a.order),str(a.shard),str(a.shards)],text=True)
rows=[]
for line in raw.splitlines():
    x=line.split();i=int(x[0]);g=tuple(map(int,x[1:7]));allowed=int(x[7].split('=')[1])
    if a.order==33 and i not in manifest['unresolved']:continue
    rows.append((i,g,allowed))
rows.sort(key=lambda t:(t[2],t[1]))
def run(row):
    i,g,allowed=row
    start=time.monotonic()
    with (out/f'{i:04d}.log').open('w') as err:
        try:
            r=sp.run([a.solver,*map(str,g)],stdout=sp.PIPE,stderr=err,text=True,timeout=a.timeout)
            terminal=[l for l in r.stdout.splitlines() if l.startswith(('EXCLUDED ','FOUND '))]
            status=terminal[0].split()[0] if r.returncode==0 and len(terminal)==1 else 'ERROR'
            v=dict(i=i,g=g,allowed=allowed,status=status,code=r.returncode,output=r.stdout)
        except sp.TimeoutExpired as e:
            v=dict(i=i,g=g,allowed=allowed,status='TIMEOUT',output=(e.stdout or b'').decode() if isinstance(e.stdout,bytes) else (e.stdout or ''))
    v['seconds']=time.monotonic()-start
    (out/f'{i:04d}.json').write_text(json.dumps(v,sort_keys=True)+'\n')
    print(i,g,status if 'status' in locals() else 'TIMEOUT',round(v['seconds'],3),flush=True)
    return v
with cf.ThreadPoolExecutor(a.jobs) as pool:
    results=list(pool.map(run,rows))
(out/'summary.json').write_text(json.dumps(dict(order=a.order,shard=a.shard,shards=a.shards,results=results),indent=2)+'\n')
print('TOTAL',len(results),{s:sum(r['status']==s for r in results) for s in ('EXCLUDED','FOUND','TIMEOUT','ERROR')})
