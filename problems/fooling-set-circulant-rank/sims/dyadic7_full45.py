#!/usr/bin/env python3
"""Complete b=7 strict-support replay, with exact aggregate census digest."""
import os,sys,json,hashlib,glob
from collections import Counter
from multiprocessing import get_context
from dyadic7_adjacent45 import cover
from dyadic_fastcheck45 import FastCheck,expand_bits
from dyadic_exact6_agent49 import exclude,canon
from dyadic_residual62 import check as inherited_check

EXPECTED_DIGEST='ba836a79d74b4879230a2c9b68749d1b19d8b6011ca2dcac1ae524633377dbdb'
EXPECTED_TOTAL=(404,3061030,22774,1385906)

def profiles():
 out=[]
 for p,a,q in cover.profiles(7):
  P=p**a;T=cover.target((128,P,q))
  if q==127 and P<128:T=128+127*P-p**(a-2)
  out.append((7,p,a,q,T))
 assert len(out)==404
 return out

def run_batch(batch):
 ct=Counter();left=[]
 for m,mul in batch:
  x=FC.exclude(m);ct[x]+=mul
  if x=='surviving':left.append([mul,FC.tuple(m)])
 return dict(ct),left

def solve(exe,profile):
 global FC
 b,p,a,q,T=profile
 T,n,mins=cover.search(b,p,a,q,T,exe)
 if not mins:return dict(profile=profile,nodes=n,minima=0,masks=0,counts={},residual=[])
 FC=FastCheck(b,p,a,q)
 full=expand_bits(b,p,a,q,T,mins,FC);N=len(full)
 reps=[]
 for m in full:
  t=FC.twist(m)
  if t<m and t in full:continue
  reps.append((min(m,t),1+int(t!=m and t in full)))
 assert sum(v for _,v in reps)==N
 # Deterministic reference check of the underlying exact linear decisions
 # on up to 16 selected masks of every nonempty profile.
 stride=max(1,len(reps)//16)
 for m,_ in sorted(reps)[::stride][:16]:
  assert FC.check(m)==bool(inherited_check(frozenset(FC.tuple(m)),b,p,a,q)),(profile,m)
 del full
 ct=Counter();left=[]
 if len(reps)>20000:
  workers=min(5,os.cpu_count() or 1)
  with get_context('fork').Pool(workers) as pool:
   for c,r in pool.imap_unordered(run_batch,(reps[i:i+256] for i in range(0,len(reps),256)),chunksize=1):
    ct.update(c);left.extend(r)
 else:
  c,left=run_batch(reps);ct.update(c)
 assert sum(ct.values())==N
 assert not left,(profile,left[:5])
 return dict(profile=profile,nodes=n,minima=len(mins),masks=N,counts=dict(ct),residual=left)

def verify(rows):
 assert sorted(tuple(x['profile']) for x in rows)==sorted(profiles())
 assert all(not x['residual'] and sum(x['counts'].values())==x['masks'] for x in rows)
 totals=(len(rows),sum(x['nodes'] for x in rows),sum(x['minima'] for x in rows),sum(x['masks'] for x in rows))
 data=sorted(list(x['profile'])+[x['nodes'],x['minima'],x['masks']] for x in rows)
 digest=hashlib.sha256(json.dumps(data,separators=(',',':')).encode()).hexdigest()
 print('TOTAL',totals,'census digest',digest,flush=True)
 assert totals==EXPECTED_TOTAL and digest==EXPECTED_DIGEST
 print('COMPLETE EXPONENT SEVEN PASS',flush=True)

if __name__=='__main__':
 if sys.argv[1]=='--verify':
  rows=[r for f in glob.glob(sys.argv[2]) for r in json.load(open(f))]
  verify(rows)
 else:
  exe=sys.argv[1];shard=int(sys.argv[2]) if len(sys.argv)>2 else 0;shards=int(sys.argv[3]) if len(sys.argv)>3 else 1
  assert 0<=shard<shards
  rows=[]
  for profile in profiles()[shard::shards]:
   r=solve(exe,profile);rows.append(r)
   print('PROFILE',r['profile'],r['nodes'],r['minima'],r['masks'],r['counts'],flush=True)
  with open(f'dyadic7-shard-{shard}.json','w') as f:json.dump(rows,f,indent=2)
  if shards==1:verify(rows)
