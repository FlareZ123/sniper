import concurrent.futures as cf, subprocess as sp, json, glob, os, sys,time
jobs=json.load(open('unresolved.json'))
def completed():
 out={}
 for f in glob.glob('runs/*.log'):
  try:
   x=json.loads(open(f).read().splitlines()[-1]);out[x['root'],x['orientation']]=x
  except Exception: pass
 return out
old=completed();todo=[(r,o) for r,o in jobs if old.get((r,o),{}).get('status')!='EXACT_CLOSED']
# Complete single-missing roots first.
from collections import Counter
C=Counter(r for r,o in todo);todo.sort(key=lambda t:(C[t[0]],t[0],t[1]))
print('todo',len(todo),flush=True)
def run(t):
 r,o=t;f=f'runs/{r}-{o}.log';start=time.monotonic()
 with open(f,'w') as log:
  p=sp.run([sys.executable,'closure_h4.py','--root',str(r),'--orientation',o,'--seconds','300','--nodes','4000','--detail'],stdout=log,stderr=sp.STDOUT,env={**os.environ,'OPENBLAS_NUM_THREADS':'1','OMP_NUM_THREADS':'1'})
 try:res=json.loads(open(f).read().splitlines()[-1]);print(r,o,res['status'],res.get('stats',{}).get('nodes'),round(time.monotonic()-start,1),flush=True)
 except Exception:print(r,o,'ERROR',p.returncode,flush=True)
with cf.ThreadPoolExecutor(max_workers=5) as ex:list(ex.map(run,todo))
