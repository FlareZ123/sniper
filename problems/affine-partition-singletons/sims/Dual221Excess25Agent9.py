#!/usr/bin/env python3
"""Generate and independently verify exact e25 certificates.
g++ -O3 -std=c++17 ModDual2219.cpp -o moddual
./moddual 25 hist25.txt
python Dual221Excess25Agent9.py generate hist25.txt cert25.jsonl 4
python Dual221Excess25Agent9.py verify hist25.txt cert25.jsonl
The generator requires SciPy+NumPy; verifier uses only NumPy+standard library.
"""
from Dual221High9 import *
from functools import lru_cache
import multiprocessing as mp
EXPECTED=sorted([
([13,2,1,1,0,0,0,0,1,7,8,39],497),
([13,3,0,0,1,0,0,0,0,8,9,38],497),
([14,0,1,0,0,1,0,0,0,9,6,40],463),
([14,1,0,0,0,0,0,1,0,9,7,39],463),
([14,1,1,0,1,0,0,0,0,7,11,37],497),
([14,2,0,0,0,0,1,0,0,9,8,38],497),
([15,0,1,0,0,0,0,0,3,9,4,40],497),
([15,0,1,0,0,0,0,1,0,12,3,40],497),
([15,0,1,0,0,0,0,1,1,9,6,39],497),
([15,0,1,0,0,0,1,0,0,8,10,37],497),
([15,0,3,0,0,0,0,0,1,9,4,41],497),
([15,1,1,1,0,0,0,0,1,8,6,40],497),
([15,2,0,0,1,0,0,0,0,9,7,39],497),
([16,0,1,0,1,0,0,0,0,8,9,38],497),
([16,1,0,0,0,0,1,0,0,10,6,39],497),
([17,0,0,0,0,0,0,0,0,10,10,36],497),
([17,0,1,1,0,0,0,0,1,9,4,41],497),
([17,1,0,0,1,0,0,0,0,10,5,40],497),
([18,0,0,0,1,0,0,0,0,0,24,31],497)])
EXPECTED=[(tuple(h),e) for h,e in EXPECTED]

def vectors(H,n=18):
 def rec(i,left,V):
  if i==len(H):yield tuple(V);return
  for x in range(min(left,H[i])+1):yield from rec(i+1,left-x,V+[x])
 yield from rec(0,n,[])

def candidate_lines(H,E):
 N=sum(H);D=6*(N-72+(E==463));assert D>=0
 js=list(feasible_j(H,E,25));assert js==([(12,2)] if E==463 else [(12,0)])
 assert H[0]-D>=2 and N+(E==463)<89
 for M in vectors(H):
  if sum((i+1)*v for i,v in enumerate(M))%17!=13:continue
  off=[h-m for h,m in zip(H,M)]
  cost=sum(max(0,5-i)*v for i,v in enumerate(off))
  if cost>D:continue
  yield M,off

def star_blocks(off,M,a):
 O=list(off);O[a-1]-=1;assert O[a-1]>=0
 hm=[18-sum(M)]+list(M);types=[i+1 for i,v in enumerate(O) if v];h=tuple(O[i-1] for i in types)
 cols={}
 for b,c in enumerate(hm):
  if c:cols[b]=[v for v in vectors(h,16) if (sum(x*y for x,y in zip(v,types))+a+b)%17==13]
 order=sorted([b for b,c in enumerate(hm) for _ in range(c)],key=lambda b:len(cols[b]))
 @lru_cache(None)
 def dfs(j,rem,start):
  if j==18:return not any(rem)
  b=order[j];same=j<17 and order[j+1]==b
  if j==17:
   return rem in cols[b][start:]
  for i in range(start,len(cols[b])):
   v=cols[b][i]
   if any(x>y for x,y in zip(v,rem)):continue
   rr=tuple(y-x for x,y in zip(v,rem))
   if dfs(j+1,rr,i if same else 0):return True
  return False
 return dfs(0,h,0)

def terminal():
 total=0
 for H,E in EXPECTED:
  for m,o in candidate_lines(H,E):
   total+=1
   assert any(not star_blocks(o,m,a) for a in sorted([a for a in range(1,13) if o[a-1]],key=lambda a:(o[a-1],-a))), (H,m)
 assert total==23,total
 print('terminal six-double PASS',len(EXPECTED),'histograms',total,'candidate lines')

def job(item):
 H,E=item
 if item in EXPECTED:return H,E,None
 C,b=instance(H);y=solve(C,b);return H,E,[y,len(C),check(C,b,y)]
if __name__=='__main__':
 assert __debug__
 mode,hist,cert,*more=sys.argv[1:]
 data=[]
 for line in open(hist):
  x=list(map(int,line.split()));H=tuple(x[:-1]);E=x[-1]
  assert len(H)==12 and list(feasible_j(H,E,25))
  if star(H,E,25):data.append((H,E))
 assert len(data)==7756 and len(set(data))==7756
 assert set(EXPECTED)<=set(data)
 if mode=='generate':
  with mp.Pool(int(more[0]) if more else 1) as pool,open(cert,'w') as f:
   for H,E,ans in pool.imap_unordered(job,data,chunksize=8):
    if ans is not None:f.write(json.dumps([H,E,*ans])+'\n')
 elif mode=='verify':
  by={}
  for line in open(cert):
   H,E,y,n,s=json.loads(line);H=tuple(H);assert (H,E) not in by
   by[H,E]=y,n,s
  assert set(by)==set(data)-set(EXPECTED)
  for (H,E),(y,n,s) in by.items():
   C,b=instance(H);assert n==len(C) and check(C,b,y)==s
  assert len(by)==7737
  print('exact integer cuts PASS',len(by))
 else:raise ValueError(mode)
 terminal()
