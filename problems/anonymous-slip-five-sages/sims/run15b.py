#!/usr/bin/env python3
import argparse, pathlib, subprocess, concurrent.futures, time, sys
p=argparse.ArgumentParser();p.add_argument('ids',nargs='+',type=int);p.add_argument('--mode',type=int,default=1);p.add_argument('--workers',type=int,default=4);p.add_argument('--chunk',type=int,default=100);p.add_argument('--timeout',type=int,default=300);p.add_argument('--exe',default='./pattern15b');a=p.parse_args()
base=pathlib.Path('runs15b')/f'm{a.mode}';base.mkdir(parents=True,exist_ok=True)
n=sum(1 for _ in open('pack16.txt'));assert n==16884
jobs=[(i,l,min(l+a.chunk,n)) for i in a.ids for l in range(0,n,a.chunk)]
def job(t):
 i,l,h=t;path=base/f'{i}-{l}-{h}.log';tmp=path.with_suffix('.tmp')
 old=pathlib.Path('runs15')/f'm{a.mode}'/path.name
 if old.exists():return(t,'cached-A')
 if path.exists():return (t,'cached-B')
 with tmp.open('w') as f:
  try:r=subprocess.run([a.exe,'profiles.txt',str(i),'pack16.txt',str(l),str(h),str(a.mode),'0','0','3'],stdout=f,stderr=subprocess.STDOUT,timeout=a.timeout)
  except subprocess.TimeoutExpired:return(t,'TIMEOUT')
 if r.returncode==0:
  line=tmp.read_text().splitlines()[-1];assert f'roots={h-l} ' in line and 'wins=0 stopped=0' in line,line
  tmp.rename(path);return(t,line)
 if r.returncode==4:tmp.rename(path.with_suffix('.witness'));return(t,'WITNESS')
 return(t,'ERROR '+str(r.returncode))
with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as e:
 for t,s in e.map(job,jobs):
  print(t,s,flush=True)
