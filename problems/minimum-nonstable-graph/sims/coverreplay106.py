#!/usr/bin/env python3
import concurrent.futures as cf, subprocess, pathlib, time
root=pathlib.Path(__file__).resolve().parent
expected={13:13319,14:40804,15:101613,16:194756,17:278169,18:288994,19:215307,20:108225,21:29257}
keys=[(n,m) for n in range(13,22) for m in range(n-1,21)]
start=time.monotonic()
def run(key):
 n,m=key
 p=subprocess.check_output([str(root/'cover106'),str(n),str(m)],text=True).strip()
 f=p.split(); assert tuple(map(int,f[:2]))==key
 d={k:int(v) for k,v in (x.split('=') for x in f[2:])}; assert d['bad']==0 and d['complete']==1
 if m==20: assert d['distinct']==expected[n],(key,d)
 return key,p,d
if __name__=='__main__':
 results={}
 with cf.ThreadPoolExecutor(max_workers=4) as pool:
  for f in cf.as_completed([pool.submit(run,k) for k in keys]):
   k,p,d=f.result();results[k]=(p,d);print(p,flush=True)
 assert len(results)==len(keys)
 for m in range(12,21):
  rows=[d for (n,mm),(p,d) in results.items() if mm==m]
  print('AGG',m,len(rows),*[sum(d[k] for d in rows) for k in ('nodes','matrices','accepted','distinct','gmp')],flush=True)
 print('PASS',len(results),'seconds',round(time.monotonic()-start,1),flush=True)
