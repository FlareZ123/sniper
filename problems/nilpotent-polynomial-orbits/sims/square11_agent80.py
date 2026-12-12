#!/usr/bin/env python3
"""Complete prime-square t=11 census below certified 2^32 cutoff.
Extract quotient_eleven_prime_powers_agent80.tar.gz next to this wrapper.
"""
from finite11_agent80 import *
from multiprocessing import Pool

def cases(pmin,pmax):
 for p in primes(pmax):
  if p<pmin or p*p>=2**32:continue
  # positive p^2 is 1 mod3 except p=3; k^2-k-10 has no root mod3
  if p==3:yield p,p*p
  yield p,-p*p

def worker(args):
 p,a=args;typ,i,j=run(a);return p,a,typ,i,j
if __name__=='__main__':
 pmin,pmax=map(int,sys.argv[1:3]);nworker=int(sys.argv[3]) if len(sys.argv)>3 else 4
 cc=list(cases(pmin,pmax));counts=Counter();intervals=dim=0;start=time.monotonic()
 with Pool(nworker) as pool:
  for p,a,typ,i,j in pool.imap_unordered(worker,cc,chunksize=4):
   counts[typ]+=1;intervals+=i;dim=max(dim,j)
   if typ=='lattice':print('LATTICE',p,a,i,j,round(time.monotonic()-start,2),flush=True)
 assert sum(counts.values())==len(cc)
 print('PASS',pmin,pmax,len(cc),dict(counts),intervals,dim,round(time.monotonic()-start,3),flush=True)
