#!/usr/bin/env python3
"""Deterministic exact coordinate search; optimize the two profiles independently."""
import argparse, random, subprocess, pathlib
p=argparse.ArgumentParser()
p.add_argument("binary");p.add_argument("rank",type=int);p.add_argument("out")
p.add_argument("--trials",type=int,default=80);p.add_argument("--seed",type=int,default=19);p.add_argument("--Q",type=int,default=8)
a=p.parse_args();r=a.rank;n=3*r+1;Q=a.Q;rng=random.Random(a.seed)
out=pathlib.Path(a.out);out.mkdir(parents=True,exist_ok=True)
old=list(map(int,pathlib.Path("problems/bence-muk-matching-lp-q62/sims/uncapped_r32_agent98.txt").read_text().split()[2:100]))
def clamp(t,v):return min(r+1,max(t//3+1,v))
def scan(u):
 z=subprocess.run([a.binary,"scan"],input=f"{r} {Q}\n"+" ".join(map(str,u))+"\n",text=True,capture_output=True,check=True)
 vals=dict(line.split() for line in z.stdout.splitlines() if len(line.split())==2)
 return int(vals["HIGH_VALUE"]),int(vals["LANE_VALUE"]),int(vals["A"])-2*int(vals["U"])
best=[None,None];profiles=[None,None];seen=set()
def test(u):
 key=tuple(u)
 if key in seen:return
 seen.add(key);x,y,base=scan(u)
 for i,v in enumerate([x,y]):
  if best[i] is None or v>best[i]:best[i]=v;profiles[i]=u[:]
 gap=base+sum(best)
 print("trial",len(seen),"values",x,y,"best",*best,"gap",gap,flush=True)
 if gap>0:
  inp=f"{r} {Q}\n"+"\n".join(" ".join(map(str,z)) for z in profiles)+"\n"
  (out/"positive.input").write_text(inp)
  cert=out/"positive.cert"
  subprocess.run([a.binary,"solve",str(cert)],input=inp,text=True,check=True)
  subprocess.run([a.binary,"verify","positive"],input=cert.read_text(),text=True,check=True)
  raise SystemExit(0)
for mode in range(4):
 if mode==0:u=[clamp(t,old[min(t,97)]) for t in range(n+1)]
 elif mode==1:u=[clamp(t,t//3+old[round(t*97/n)]-round(t*97/n)//3) for t in range(n+1)]
 elif mode==2:u=[clamp(t,t//3+1) for t in range(n+1)]
 else:u=[clamp(t,t//3+max(1,int((t*(n-t)/n)**.5/2))) for t in range(n+1)]
 test(u)
for j in range(a.trials):
 k=j%2;u=profiles[k][:]
 if j%7==0:
  i=rng.randrange(1,n);length=rng.randrange(1,10);delta=rng.choice([-1,1])
  for t in range(i,min(n+1,i+length)):u[t]=clamp(t,u[t]+delta)
 else:
  i=rng.randrange(1,n);u[i]=clamp(i,u[i]+rng.choice([-1,1]))
 test(u)
inp=f"{r} {Q}\n"+"\n".join(" ".join(map(str,z)) for z in profiles)+"\n"
(out/"best.input").write_text(inp)
subprocess.run([a.binary,"solve",str(out/"best.cert")],input=inp,text=True,check=True)
