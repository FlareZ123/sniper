import subprocess,concurrent.futures,os,time,sys
from pathlib import Path
N=int(sys.argv[1]);threads=int(sys.argv[2]) if len(sys.argv)>2 else 2
D=Path(f'ternary{N}');D.mkdir(exist_ok=True)
jobs=[]
for h in range(1,10):
 for n in range(N+1):
  if (N-2*n)%3!=1:continue
  for n1 in range(n if h>=2 else 0,N+1):
   if (N-2*n1)%3!=(1 if h>=2 else 0):continue
   for a in range(max(0,n+n1-N),min(n,n1)+1):
    if n==n1==a or n+n1==N and a==0:continue
    jobs.append((h,n,n1,a))
# Finish smaller h first, split branch counts for all h.
def run(j):
 h,n,n1,a=j;base=D/f'{h}-{n:02d}-{n1:02d}-{a:02d}'
 if Path(str(base)+'.done').exists():return
 with open(str(base)+'.out','w') as f,open(str(base)+'.log','w') as e:
  x=subprocess.run(['./ternary-mitm2',str(N),str(h),str(n),str(n1),str(a)],stdout=f,stderr=e)
 if x.returncode:raise RuntimeError((j,x.returncode))
 Path(str(base)+'.done').touch(); print(j,'done',flush=True)
print('jobs',len(jobs),flush=True)
with concurrent.futures.ThreadPoolExecutor(threads) as e:
 for _ in e.map(run,jobs):pass
