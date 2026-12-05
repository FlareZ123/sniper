"""Replay the 132 completed shards, excluding explicitly unresolved scaled ranges.
Build six_neighborhood_agent55.cpp with assertions enabled; pass executable as argv[1].
"""
from itertools import combinations
from math import prod
from collections import Counter
import concurrent.futures, subprocess, sys
P=[2,13,151,34649,64783,929765438293]
U=2**64-1
exe=sys.argv[1] if len(sys.argv)>1 else './six_neighborhood'
jobs=[]
for a in range(1,6):
 for rem in combinations(range(6),a):
  m=sum(1<<j for j in rem)
  keep=[p for j,p in enumerate(P) if j not in rem]
  if len(keep)>=2:assert (prod(2*p-1 for p in keep)+1)%prod(keep)!=0
  for b in range(1,6-a):
   cap=U
   if m==32 and b>=2:cap=46*2**(b-1)
   if m in (8,16) and b==4:cap=368
   jobs.append((m,b,2,cap,2,U))
for lo,hi in [(34652,34670),(34671,34700),(34801,35000),(35001,36000),(36001,40000),(40001,50000),(50001,75000),(75001,U)]:
 jobs.append((8,4,368,370,lo,hi))
assert len(jobs)==132
def run(j):
 p=subprocess.run([exe,*map(str,j)],capture_output=True,text=True,check=True)
 lines=p.stdout.splitlines()
 assert not any(l.startswith(('ONE ','PAIR ','INCOMPLETE ')) for l in lines)
 rows=[l for l in lines if l.startswith('COMPLETE ')]
 assert len(rows)==1
 c=Counter({k:int(v) for k,v in (w.split('=') for w in rows[0].split()[7:] if not w.startswith('seconds='))})
 return j,c
total=Counter()
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
 for future in concurrent.futures.as_completed([pool.submit(run,j) for j in jobs]):
  j,c=future.result();total.update(c);print(j,dict(c),flush=True)
expected={'raw_width':1873926335,'sum_trials':297248291,'prefix_primes':135093703,'terminal':117424968,'compatible':117424639,'small_residue':116399599,'prime_trials':115645955,'full_residue':972409,'minimum':42979,'nodes':11554,'first_primes':10076,'first_compatible':8514}
assert all(total[k]==v for k,v in expected.items()),total
assert total['pairs']==total['one']==total['product_trials']==0
print('PASS 132 completed shards',dict(total))
