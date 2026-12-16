# Seven-spoke specialization of the preceding six-spoke rational certificate.
"""Label-forgetting structural incidence cover search, partial exact shorting."""
from fractions import Fraction as F
from pairfilter import compat
from short import perms
from collections import Counter,defaultdict
from functools import lru_cache
import numpy as np
from fastshort import FastShort,second_cap

def search(P,types,partial=True,limit=None):
 groups=defaultdict(list)
 for z in types:groups[(z[0],z[1])].append(z)
 keys=sorted(groups);idx={g:k for k,g in enumerate(keys)};cap=[groups[g][0][4] for g in keys]
 pp=[p for p in perms(P.b) if all((P.w[i][j],P.l[i][j])==(P.w[p[i]][p[j]],P.l[p[i]][p[j]]) for i in range(7) for j in range(7))]
 pmaps=[tuple(idx[(r,tuple(n[p[i]] for i in range(7)))] for r,n in keys) for p in pp]
 pmaps=np.asarray(pmaps,dtype=np.int32)
 def canon(sel):
  if not sel:return ()
  A=np.sort(pmaps[:,sel],axis=1)
  return tuple(int(x) for x in A[np.lexsort(A.T[::-1])[0]])
 by_i=[[] for i in range(7)]
 for j,(r,n) in enumerate(keys):
  for i,t in enumerate(n):
   if t:by_i[i].append(j)
 @lru_cache(None)
 def allowed(i,j,k):
  return any(compat(P,z,w,i) for z in groups[keys[j]] for w in groups[keys[k]])
 best=[[F(0)]*(t+1) for t in P.t]
 for i,t in enumerate(P.t):
  for k in range(1,t+1):best[i][k]=max((cap[j][i]+best[i][k-keys[j][1][i]] for j in by_i[i] if keys[j][1][i]<=k),default=F(-100))
 seen=set();stats=Counter();out=[];FS=FastShort(P)
 def walk(sel):
  sel=canon(sel)
  if sel in seen:return
  seen.add(sel);stats['states']+=1
  if limit is not None and stats['states']>limit:raise RuntimeError('limit')
  rem=tuple(P.t[i]-sum(keys[j][1][i] for j in sel) for i in range(7))
  caps=tuple(sum(cap[j][i] for j in sel) for i in range(7))
  if any(caps[i]+best[i][rem[i]]<=P.need[i] for i in range(7)):stats['cap']+=1;return
  if len(sel)>=2 and (partial or not any(rem)):
   g=tuple(keys[j] for j in sel)
   if not FS.gate(g,rem):stats['short']+=1;return
  if not any(rem):
   g=tuple(keys[j] for j in sel)
   if not second_cap(P,g):stats['second_cap']+=1;return
   stats['leaf']+=1;out.append(g);return
  i=next(i for i,t in enumerate(rem) if t)
  for j in by_i[i]:
   r,n=keys[j]
   if any(x>y for x,y in zip(n,rem)):continue
   ok=True
   for k in range(7):
    if n[k] and P.b[k]==3 and P.t[k]==2 and rem[k]==1:
     old=next(t for t in sel if keys[t][1][k]);
     if not allowed(k,old,j):ok=False;break
   if ok:walk(sel+(j,))
 walk(())
 return out,stats
