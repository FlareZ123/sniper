#!/usr/bin/env python3
"""Complete exact census, with independently derived per-size enumeration counts.
Build both sources with g++ -O3 -std=c++17 ... -lgmpxx -lgmp.
Usage python3 census_width3.py CAP [FLOOR] [WORKERS]; default FLOOR=3.
CAP<=94; each shard is recomputed, and its reported count is checked.
"""
import concurrent.futures as cf
import pathlib, subprocess, re, sys
root=pathlib.Path(__file__).resolve().parent
cap=int(sys.argv[1]); floor=int(sys.argv[2]) if len(sys.argv)>2 else 3
workers=int(sys.argv[3]) if len(sys.argv)>3 else 4
assert 3<=floor<=cap<=94 and workers>=1
jobs=[('three',n,s,min(n-2,s+3)) for n in range(floor,cap+1) for s in range(1,n-1,4)]
jobs += [(mode,cap,s,min(s+3,cap-3)) for mode in ('tail','ribbon') for s in range(1,cap-2,4)]
def run(j):
 mode,n,s,t=j
 cmd=([str(root/'census3'),str(n),str(s),str(t)] if mode=='three' else [str(root/'census_tail_ribbon'),mode,str(n),str(s),str(t),str(floor)])
 output=subprocess.check_output(cmd,text=True)
 if 'BAD ' in output:print(output,flush=True)
 rows=re.findall(r'^DONE .*?N=(\d+).*?count=(\d+) nonreal=(\d+) fallback=(\d+).*?splits=(\d+) maxsplit=(\d+)',output,re.M)
 assert len(rows)==(1 if mode=='three' else cap-floor+1),(j,output)
 return mode,rows
sums={(mode,n):[0,0,0,0,0] for mode in ('three','tail','ribbon') for n in range(floor,cap+1)}
with cf.ThreadPoolExecutor(max_workers=workers) as e:
 for f in cf.as_completed([e.submit(run,j) for j in jobs]):
  mode,rows=f.result()
  for n,ct,bad,fb,splits,mx in rows:
   a=sums[mode,int(n)];v=list(map(int,(ct,bad,fb,splits,mx)))
   for i in range(4):a[i]+=v[i]
   a[4]=max(a[4],v[4])
for (mode,n),a in sums.items():
 if mode=='three':expected=sum(min(s,n-s-t)*min(t,n-s-t) if s>t else min(s,n-2*s)*(min(s,n-2*s)+1)//2 for s in range(1,n-1) for t in range(1,min(s,n-s-1)+1))
 elif mode=='tail':expected=sum(min(s,b) for s in range(1,n-2) for b in range(1,n-s-1))
 else:expected=sum(1 for s in range(1,n-2) for t in range(1,min(s,n-s-2)+1))
 assert a[0]==expected,(mode,n,a,expected)
 print(mode,n,*a,flush=True)
for mode in ('three','tail','ribbon'):
 rows=[a for (m,n),a in sums.items() if m==mode]
 print('TOTAL',mode,*[sum(a[i] for a in rows) for i in range(4)],max(a[4] for a in rows))
