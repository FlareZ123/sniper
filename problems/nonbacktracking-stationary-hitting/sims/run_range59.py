"""Reproduce every even degree in the specified inclusive interval (default 82..998)."""
from range_profile59 import certify
from concurrent.futures import ProcessPoolExecutor
from collections import Counter
from pathlib import Path
import sys,json,time,os

def one(d):
 c,m=certify(d);return d,c,m
if __name__=='__main__':
 lo,hi=map(int,sys.argv[1:3]) if len(sys.argv)>=3 else (82,998)
 assert 82<=lo<=hi<=998 and lo%2==hi%2==0
 start=time.monotonic();total=Counter();mmin=10**100;rows=[]
 with ProcessPoolExecutor(max_workers=int(os.environ.get('NB_WORKERS','4'))) as ex:
  for d,c,m in ex.map(one,range(lo,hi+1,2),chunksize=2):
   total.update(c);mmin=min(mmin,m);rows.append([d,c,m]);print(d,c,'margin/8S',m,'PASS',flush=True)
 print('TOTAL',len(rows),dict(total),'minmargin/8S',mmin,'seconds',round(time.monotonic()-start,3),flush=True)
 Path(f'range59_{lo}_{hi}.json').write_text(json.dumps({'degrees':rows,'total':dict(total),'minmargin_scaled8':mmin},sort_keys=True,indent=2)+'\n')
