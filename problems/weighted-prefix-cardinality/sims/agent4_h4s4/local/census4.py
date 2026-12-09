import os,time,json,traceback,gzip
from multiprocessing import Pool
from pathlib import Path
from branch_agap4 import Branch
from root_lp4 import ROOTS
HERE=Path(__file__).parent
def run(job):
 k,o=job;path=HERE/'certs'/f'{k}-{o}.json.gz'
 if path.exists():
  d=json.load(gzip.open(path,'rt'))
  if d.get('closed'):return {a:d.get(a,0) for a in ('root','ori','closed','stats','seconds')}
 try:
  B=Branch(k,o,160,9,2);r=B.run(path)
  if not path.exists():
   with gzip.open(path,'wt') as f:json.dump(r,f)
  return r
 except Exception as e:
  return {'root':k,'ori':o,'closed':False,'error':repr(e),'trace':traceback.format_exc()[-2000:]}
if __name__=='__main__':
 import sys
 start=int(sys.argv[1]) if len(sys.argv)>1 else 0;end=int(sys.argv[2]) if len(sys.argv)>2 else len(ROOTS)
 jobs=[(k,o) for k in range(start,end) for o in (0,1)]
 import random;random.Random(4404).shuffle(jobs)
 (HERE/'certs').mkdir(exist_ok=True)
 with Pool(4) as p,open(HERE/'local_census.jsonl','a',buffering=1) as f:
  for r in p.imap_unordered(run,jobs,chunksize=1):
   f.write(json.dumps(r,separators=(',',':'))+'\n');print('RESULT',json.dumps(r,separators=(',',':')),flush=True)
