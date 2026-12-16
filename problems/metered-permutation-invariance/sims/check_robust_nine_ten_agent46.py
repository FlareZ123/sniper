#!/usr/bin/env python3
"""Agent 46 exact all-length certificates for adjacent meters 9,10, n=24..29."""
import argparse, os, pathlib, subprocess
P=argparse.ArgumentParser()
P.add_argument("bin")
P.add_argument("--threads",default="5")
P.add_argument("--dir",default="cert910-agent46")
P.add_argument("--reuse",action="store_true")
a=P.parse_args()
D=pathlib.Path(a.dir);D.mkdir(exist_ok=True)
TABLE=[
 (24,9,11,28,22261720,782202508),
 (24,10,10,60,23578988,485155594),
 (25,9,11,27,132640010,944252679),
 (25,10,10,43,102608540,508485886),
 (26,9,11,26,72945853,1055130495),
 (26,10,10,40,72924889,498463244),
 (27,9,10,66,165405617,256049944),
 (27,10,10,37,22940627,491219216),
 (28,9,10,30,149223872,665887081),
 (28,10,9,47,81170323,434166943),
 (29,9,10,28,222604509,818793345),
 (29,10,9,42,144900784,442343659),
]
for n,t,L,expected_h,expected_min,expected_prefix in TABLE:
 p=D/f"{n}-{t}-{L}.log"
 if not a.reuse or not p.exists():
  with p.open("w") as f,p.with_suffix(".err").open("w") as e:
   subprocess.run([a.bin,str(t),str(n),str(L),"90",str(1 if t==9 else -1),"98",str(10*(n-9))],stdout=f,stderr=e,check=True,env={**os.environ,"OMP_NUM_THREADS":a.threads})
 rows=[tuple(map(int,l.split())) for l in p.read_text().splitlines()]
 assert rows and all(len(r)==5 and r[0]==i and 0<r[3]<=n and 0<=r[4]<=2147483643 and -r[4]<=r[1]<=r[2]<=r[4] for i,r in enumerate(rows,1)),(n,t)
 h,mn,emp,div,mx=rows[-1]
 pref=min((r[2] for r in rows if 21<=r[0]<h),default=2147483643)
 assert h>=t and mn>0 and pref>0,(n,t,rows[-1],pref)
 assert (h,mn,pref)==(expected_h,expected_min,expected_prefix),(n,t,h,mn,pref)
 print(n,t,L,h,mn,pref,flush=True)
print("All 12 exact finite certificates PASS")
