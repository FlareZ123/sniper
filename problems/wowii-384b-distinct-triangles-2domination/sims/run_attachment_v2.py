import strict_cut_odd_attachments_v2_agent18 as a
import strict_cut_odd_augmentation_agent18 as p
import json,gzip,base64,sys,time,contextlib,io
from pathlib import Path

def load(path):
 return json.loads(gzip.decompress(base64.b64decode(path.read_text()))) if path.exists() else []
def save(path,rows):
 path.write_text(base64.b64encode(gzip.compress(json.dumps(rows,separators=(',',':')).encode(),mtime=0)).decode()+'\n')
def run(h):
 old=load(Path(f'odd-frontier-{h}.json.gz.b64'));done={(tuple(r[1]),bool(r[2]),bool(r[3])) for r in old};path=Path(f'attachments-v2-residue-{h}.json.gz.b64');out=load(path);prior={(tuple(r[0]),r[1],r[2]):r for r in out};fails=[]
 for aug in (True,False):
  with contextlib.redirect_stdout(io.StringIO()):marks=p.prove(h,int(aug))
  keys=sorted(set((tuple(x[:6]),bool(x[6])) for x in marks));print('KEYS',h,aug,len(keys),'already',sum((z,aug,d) in done for z,d in keys),flush=True)
  for z,d in keys:
   if (z,aug,d) in done or (z,aug,d) in prior and not prior[(z,aug,d)][4]:continue
   start=time.monotonic();rows,fail=a.main(h,z,aug,d)
   for row in rows:a.verify(row)
   r=[z,aug,d,rows,fail];prior[(z,aug,d)]=r;save(path,list(prior.values()));print('PROFILE',h,z,aug,d,'PASS' if not fail else 'FAIL',len(rows),fail,round(time.monotonic()-start,1),flush=True)
   if fail:fails.append((z,aug,d,fail))
  if aug and fails:print('D RESIDUAL',fails,flush=True);break
 print('FINAL RESIDUAL',h,fails,flush=True)
 return not fails
if __name__=='__main__':
 for h in map(int,sys.argv[1:]):run(h)
