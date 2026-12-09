import sys
from pillai_six_exact import factors,lucas,prime,divisors
from math import prod
from collections import Counter
from time import perf_counter
N=8193613126657808805087106
counters=Counter();t=perf_counter();hits=[]
for i,l in enumerate(open(sys.argv[1])):
 _,k,A,B,c,D,K,*ps=l.split();k,A,B,c,D,K=map(int,(k,A,B,c,D,K));ps=tuple(map(int,ps));assert A==prod(ps) and B==prod(2*p-1 for p in ps) and D==4*B-c*A and K==4*B*B-D*(B+1)
 counters[k,'tasks']+=1
 f=factors(K);assert all(lucas(p) for p in f)
 for u in divisors(f):
  if u*u>=K:continue
  counters[k,'pairs']+=1
  x,rx=divmod(u+2*B,D);y,ry=divmod(K//u+2*B,D)
  if rx or ry or x<=ps[-1] or A*x*y>N:continue
  counters[k,'integral']+=1
  if not prime(x) or not prime(y):continue
  pp=ps+(x,y);n=A*x*y
  assert prod(2*p-1 for p in pp)+1==c*n
  hits.append((n,pp,c,D));print('HIT',hits[-1],flush=True)
 if (i+1)%1000==0:print('PROGRESS',i+1,'sec',perf_counter()-t,flush=True)
print('COUNTS',sorted(counters.items()),'HITS',sorted(hits),'sec',perf_counter()-t,flush=True)
