#!/usr/bin/env python3
"""Exact signed saturation-transfer certificates, adjacent 9-to-10, n=30..211."""
import argparse,subprocess,pathlib,os
p=argparse.ArgumentParser()
p.add_argument('bin')
p.add_argument('--lo',type=int,default=30)
p.add_argument('--hi',type=int,default=211)
p.add_argument('--dir',default='cert910')
p.add_argument('--threads',default='4')
p.add_argument('--reuse',action='store_true')
args=p.parse_args()
assert 30<=args.lo<=args.hi<=211
d=pathlib.Path(args.dir);d.mkdir(exist_ok=True)
for n in range(args.lo,args.hi+1):
 a=98;b=10*(n-9)
 for t in (9,10):
  L=(10 if t==9 else 9) if n<40 else 9 if n<50 else 8 if n<60 else 7 if n<100 else 6 if n<180 else 5
  path=d/f'{n}-{t}-{L}-{a}.log'
  if not args.reuse or not path.exists():
   with path.open('w') as f, path.with_suffix('.err').open('w') as e:
    subprocess.run([args.bin,str(t),str(n),str(L),'65',str(1 if t==9 else -1),str(a),str(b)],stdout=f,stderr=e,check=True,env={**os.environ,'OMP_NUM_THREADS':args.threads})
  rows=[tuple(map(int,l.split())) for l in path.read_text().splitlines()]
  assert rows and all(len(r)==5 and r[0]==i and 0<r[3]<=n and 0<=r[4]<=2147483643 and -r[4]<=r[1]<=r[2]<=r[4] for i,r in enumerate(rows,1)),(n,t)
  H,mn,emp,div,mx=rows[-1];assert H>=t and H<=65 and mn>0,(n,t,rows[-1])
  pref=min((r[2] for r in rows if 21<=r[0]<H),default=2147483643);assert pref>0,(n,t,pref)
  print(n,t,L,a,H,mn,pref,flush=True)
