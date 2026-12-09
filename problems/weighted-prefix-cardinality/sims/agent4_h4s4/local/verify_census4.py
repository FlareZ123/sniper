import json,gzip,traceback,hashlib,sys
from pathlib import Path
from multiprocessing import Pool
from check_branch4 import check
HERE=Path(__file__).parent
def run(j):
 k,o,method=j;p=HERE/method/f'{k}-{o}.json.gz'
 try:
  assert check(p)
  return {'root':k,'ori':o,'method':method,'verified':True,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}
 except Exception as e:return {'root':k,'ori':o,'method':method,'verified':False,'error':repr(e),'trace':traceback.format_exc()[-1200:]}
if __name__=='__main__':
 out=HERE/'checked.jsonl';seen=set()
 if out.exists():seen={(r['root'],r['ori'],r['method']) for r in map(json.loads,out.read_text().splitlines())}
 jobs=[]
 for name,method in [('extended_census.jsonl','extcerts'),('local_census.jsonl','certs')]:
  if not (HERE/name).exists():continue
  for r in map(json.loads,(HERE/name).read_text().splitlines()):
   j=(r['root'],r['ori'],method)
   if r.get('closed') and j not in seen:jobs.append(j)
 with Pool(int(sys.argv[1]) if len(sys.argv)>1 else 3) as p,out.open('a',buffering=1) as f:
  for r in p.imap_unordered(run,jobs,chunksize=1):
   f.write(json.dumps(r,separators=(',',':'))+'\n');print(json.dumps(r),flush=True)
