#!/usr/bin/env python3
"""Local ordinary-degree prime bound and local Pollard/terminal row test."""
import sys
from functools import lru_cache
from collections import Counter
p=int(sys.argv[1]);fn,fd={47:(70,33),53:(88,37)}[p]
# Import only the necessary scalar test definitions, not the CLI row loop.
from pathlib import Path
ns={'__name__':'local_prime','__file__':str(Path(__file__).with_name('quotient97.py'))}
old=sys.argv;sys.argv=[old[0],str(p),'1','1'];exec(Path(ns['__file__']).read_text().split('\ncs=Counter()')[0],ns);sys.argv=old
localtest=lru_cache(None)(ns['test'])

def test(r):
 b,c,s,t,b0,b1,c0,c1,s0,s1=r;B=(b0,b1);C=(c0,c1)
 for i in range(2):
  bi,ci=B[i],C[i];di=max(0,t-min(C[1-i],p-s1))
  if min(bi,ci,di)==0:continue
  if bi*di*fd>fn*s0:return 'localF'
  if localtest(bi,ci,s0,2*di) not in ('D','O'):return 'local-'+localtest(bi,ci,s0,2*di)
 return 'keep'
if __name__=='__main__':
 cnt=Counter()
 for l in sys.stdin:
  r=tuple(map(int,l.split()));kind=test(r);cnt[kind]+=1
  if kind=='keep':print(*r)
 print(cnt,'cache',localtest.cache_info(),file=sys.stderr)
