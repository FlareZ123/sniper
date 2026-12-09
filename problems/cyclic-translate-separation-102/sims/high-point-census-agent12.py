#!/usr/bin/env python3
"""Replay canonical high-point patterns. Compile the C++ file as ./high-point-census-agent12."""
import subprocess, concurrent.futures, sys, time, itertools
h=int(sys.argv[1]);zero=int(sys.argv[2]);emin=int(sys.argv[3]);emax=int(sys.argv[4]);start=int(sys.argv[5]);stop=int(sys.argv[6]);cap=sys.argv[7] if len(sys.argv)>7 else '0'
N=102
# zero=-1 all covered, zero=0 unique zero fixed, zero=-2 optional zero anywhere
if h==0: patterns=[()]
elif zero<0:patterns=[(0,)+s for s in itertools.combinations(range(1,N),h-1)]
else:patterns=list(itertools.combinations(range(1,N),h))
def comp(total,n):
 if n==0:
  if total==0:yield ()
 elif n==1:
  if total>=1:yield (total,)
 else:
  for x in range(1,total-n+2):
   for rest in comp(total-x,n-1):yield (x,)+rest
cases=[tuple(zip(P,[2+x for x in E])) for P in patterns for e in range(emin,emax+1) for E in comp(e,h)]
if zero<0:cases=[P for P in cases if not P or P==min(tuple(sorted(((x-y)%N,m) for x,m in P)) for y,_ in P)]
print('total cases',len(cases),'range',start,min(stop,len(cases)),flush=True)
def run(P):
 out=subprocess.run(['./high-point-census-agent12',str(zero),cap]+[f'{x}:{m}' for x,m in P],capture_output=True,text=True,timeout=120)
 s=out.stderr;status='UNSAT' if 'RESULT UNSAT' in s else 'SAT' if 'RESULT SAT' in s else 'OTHER';nodes=int(s.split('nodes=')[1].split()[0]) if 'nodes=' in s else -1
 return status,nodes,P,s.strip()
t=time.monotonic();counts={};nodes=0;mx=(0,None)
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
 for stat,n,P,s in ex.map(run,cases[start:stop]):
  counts[stat]=counts.get(stat,0)+1;nodes+=n
  if n>mx[0]:mx=(n,P)
  if stat!='UNSAT':print(stat,P,s,flush=True)
print('RESULT',counts,'nodes',nodes,'max',mx,'elapsed',time.monotonic()-t,flush=True)
assert counts=={'UNSAT':len(cases[start:stop])}, 'Not a complete exclusion'
