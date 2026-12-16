#!/usr/bin/env python3
"""Replay only the 44 remaining order-33 profiles, without inferring exclusion from timeout."""
import argparse, concurrent.futures as cf, json, pathlib as P, subprocess as sp, time
from replay_clique_six_agent17 import patterns, admissible

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--shard',type=int,required=True)
    p.add_argument('--shards',type=int,default=22)
    p.add_argument('--timeout',type=int,default=600)
    p.add_argument('--jobs',type=int,default=2)
    p.add_argument('--solver',required=True)
    p.add_argument('--out',required=True)
    a=p.parse_args()
    assert 0<=a.shard<a.shards and a.timeout>0 and a.jobs>0
    out=P.Path(a.out);out.mkdir(parents=True,exist_ok=True)
    manifest=json.loads((P.Path(__file__).parent/'frontier33_rotation_agent17.json').read_text())
    ps=list(patterns(33));surv=[g for g in ps if admissible(g)]
    assert len(surv)==manifest['bare_admissible']==527
    records=manifest['previous_ci']['records']
    assert len(records)==46 and len({r['i'] for r in records})==46
    assert all(tuple(r['g'])==surv[r['i']] for r in records)
    ids=manifest['unresolved']
    assert ids==[r['i'] for r in records if r['status']=='TIMEOUT'] and len(ids)==44
    rows=[(i,surv[i]) for pos,i in enumerate(ids) if pos%a.shards==a.shard]
    def run(row):
        i,g=row;start=time.monotonic()
        with (out/f'{i:04d}.log').open('w') as err:
            try:
                r=sp.run([a.solver,*map(str,g)],stdout=sp.PIPE,stderr=err,text=True,timeout=a.timeout)
                terminal=[l for l in r.stdout.splitlines() if l.startswith(('EXCLUDED ','FOUND '))]
                status=terminal[0].split()[0] if r.returncode==0 and len(terminal)==1 else 'ERROR'
                v=dict(i=i,g=g,status=status,code=r.returncode,output=r.stdout)
            except sp.TimeoutExpired as e:
                v=dict(i=i,g=g,status='TIMEOUT',output=(e.stdout or b'').decode() if isinstance(e.stdout,bytes) else (e.stdout or ''))
        v['seconds']=time.monotonic()-start
        (out/f'{i:04d}.json').write_text(json.dumps(v,sort_keys=True)+'\n')
        print(i,g,v['status'],round(v['seconds'],3),flush=True)
        return v
    with cf.ThreadPoolExecutor(a.jobs) as pool:
        results=list(pool.map(run,rows))
    (out/'summary.json').write_text(json.dumps(dict(order=33,shard=a.shard,shards=a.shards,results=results),indent=2)+'\n')
    print('TOTAL',len(results),{s:sum(r['status']==s for r in results) for s in ('EXCLUDED','FOUND','TIMEOUT','ERROR')},flush=True)
if __name__=='__main__':main()
