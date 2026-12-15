"""Split-pool refinement; asserts exact unique residual, not exclusion."""
import itertools as I
from collections import Counter
from functools import lru_cache
import numpy as np
from mass_p1_three_exceptions_agent44 import modbad,dual,primes
from mass_p1_four_arrangement44 import all_patterns
from mass_p1_four_exceptions_agent44 import data4,inds4,first_stage
def comps(n,k):
 if k==1:yield(n,);return
 for a in range(n+1):
  for b in comps(n-a,k-1):yield(a,)+b
def minus_in(r,pat,k):
 return any(pat[(1<<j)-1 if j<3 else 6]==-1 for j in range(sum(r[:k]),sum(r[:k+1])))
def exact_min(As,inds,pmin):
 for Q,A in As:
  M=A[:,inds]
  if np.any(np.all(M==0,axis=1)):return 1,1,()
  if not modbad(M):continue
  dc=dual(M)
  if dc is None:continue
  rhs,n=dc;exc=tuple(p for p in primes(rhs)if p>=pmin)
  if all(any(dual(B[:,inds],p)for _,B in As if p>=2**31 or modbad(B[:,inds],p))for p in exc):return rhs,n,exc
 return None
def capacity_vectors(g,lower):
 for a in comps(2,4):
  if a[g]:continue
  yield tuple(a[i]+lower*(i==g)for i in range(4))
@lru_cache(maxsize=24)
def cached_data(*key):return data4(*key)
def systems(E,r,g,cap,cmax=4):
 q=sum(v//2 for v in r)
 for C in range(2,cmax+1):
  for s in comps(C+1-q,4):
   if any(x>y for x,y in zip(s,cap)):continue
   yield (E,r,g,C,s)
RES=(None,None,-1,None,-1,-1,None)
E0=(4,5,8,12);R0=(0,0,1,3)
def solve_large(fails):
 pats=all_patterns(-8,6,17);ext={}
 assert len(pats)==22680
 for pat in pats:
  orig=tuple(v if v is not None and -4<=v<=2 else None for v in pat);ext.setdefault(orig,[]).append(pat)
 bad=[];hist=Counter();N=0;ex=Counter();noext=0
 for E,r,g,pat in fails:
  if pat not in ext:noext+=1;continue
  for cap in capacity_vectors(g,5):
   if any(cap[i] and minus_in(r,pat,i)for i in range(4)):continue
   ss=list(systems(E,r,g,cap))
   for p4 in ext[pat]:
    N+=1;ok=None
    for key in ss:
     C,s=key[-2:];maps,As=cached_data(*key)
     dc=exact_min(As,inds4(p4,maps),17)
     if dc:ok=(C,s,dc);break
    if ok:hist[ok[0],ok[2][0]]+=1;ex.update(ok[2][2])
    else:bad.append((E,r,g,cap,pat,p4))
 print('LARGE',N,'closed',sum(hist.values()),'noext',noext,'bad',bad,'hist',hist,'ex',ex,flush=True)
 assert (N,sum(hist.values()),noext)==(720,719,39)
 assert bad==[(E0,R0,0,(5,2,0,0),RES,RES)]
def residues(x,p):
 return tuple(sum(x[i]for i in range(3)if u>>i&1)%p for u in range(1,8))
def pat_of(y,p,lo=-4,hi=2):
 return tuple(next((k for k in range(lo,hi+1)if (k-v)%p==0),None)for v in y)
def inds_mod(y,p,maps):
 return tuple(sorted(set(maps.get((0,0),[])+[i for (u,v),rows in maps.items()if u and (v-y[u-1])%p==0 for i in rows])))
def solve_small(fails,p):
 ps={}
 for x in I.product(range(p),repeat=3):
  if 1 in x or (-2-sum(x))%p==1:continue
  y=residues(x,p);ps.setdefault(pat_of(y,p),[]).append(y)
 N=0;bad=[];hist=Counter()
 for E,r,g,pat in fails:
  if pat not in ps:continue
  for cap in capacity_vectors(g,(p+3)//4):
   if any(cap[i] and minus_in(r,pat,i)for i in range(4)):continue
   ss=list(systems(E,r,g,cap))
   for y in ps[pat]:
    N+=1;ok=None
    for key in ss:
     C,s=key[-2:];maps,As=cached_data(*key)
     inds=inds_mod(y,p,maps)
     for Q,A in As:
      M=A[:,inds]
      if modbad(M,p) and dual(M,p):ok=(C,s);break
     if ok:break
    if ok:hist[ok[0]]+=1
    else:bad.append((E,r,g,cap,pat,y))
 print('SMALL',p,N,'closed',sum(hist.values()),'bad',bad,'hist',hist,flush=True)
 assert (N,sum(hist.values()))==(312,311)
 assert bad==[(E0,R0,0,((p+3)//4,2,0,0),RES,residues(((p-1)//2,)*3,p))]
if __name__=='__main__':
    fails=first_stage()
    solve_small(fails,11);solve_small(fails,13);solve_large(fails)
    print('PASS: four-exception classification; one pure good-cross family remains',flush=True)
