import json,gzip,traceback,random,sys
from pathlib import Path
from multiprocessing import Pool
from extended4 import EBranch
from check_branch4 import check
HERE=Path(__file__).parent
def run(job):
 k,o=job;path=HERE/'extcerts'/f'{k}-{o}.json.gz'
 if path.exists():
  d=json.load(gzip.open(path,'rt'))
  if d.get('closed'):return {a:d.get(a,0) for a in ('root','ori','closed','stats','seconds')}
 try:
  B=EBranch(k,o,500,18);r=B.run(path)
  if not path.exists():
   with gzip.open(path,'wt') as f:json.dump(r,f)
  return r
 except Exception as e:return {'root':k,'ori':o,'closed':False,'error':repr(e),'trace':traceback.format_exc()[-2000:]}
if __name__=='__main__':
 import time
 workers=int(sys.argv[1]) if len(sys.argv)>1 else 2
 cutoff=float(sys.argv[2]) if len(sys.argv)>2 else time.time()+900
 known=set()
 p0=HERE/'extended_census.jsonl'
 if p0.exists():known={(r['root'],r['ori']) for r in map(json.loads,p0.read_text().splitlines())}
 (HERE/'extcerts').mkdir(exist_ok=True)
 with Pool(workers) as p,open(p0,'a',buffering=1) as f:
  while time.time()<cutoff:
   data=[json.loads(l) for l in (HERE/'local_census.jsonl').read_text().splitlines()]
   D={(r['root'],r['ori']):r for r in data}
   jobs=[j for j,r in D.items() if not r.get('closed') and j not in known]
   random.Random(4404).shuffle(jobs)
   if not jobs:
    if len(D)>=792:break
    time.sleep(3);continue
   for r in p.imap_unordered(run,jobs,chunksize=1):
    known.add((r['root'],r['ori']));f.write(json.dumps(r,separators=(',',':'))+'\n');print('RESULT',json.dumps(r,separators=(',',':')),flush=True)
