from rawstats import *
from itertools import product
import json
from collections import defaultdict

def profiles(y):
 half=defaultdict(list)
 for m in product(range(4),repeat=6):
  sm=0
  for a,x in zip(m,y[:6]): sm=add(sm,sc(x,2*a+1))
  half[(sum(m),sm)].append(m)
 for m in product(range(4),repeat=6):
  sm=0
  for a,x in zip(m,y[6:]):sm=add(sm,sc(x,2*a+1))
  for n in half[(13-sum(m),sc(sm,4))]: yield n+m

def witness(y,m):
 counts=[2*a+1 for a in m];counts[-1]-=1
 reach={(0,0):(0,)*12}
 for j,(n,x) in enumerate(zip(counts,y)):
  for _ in range(n):
   if (j+4,sc(x,4)) in reach:
    r=list(reach[(j+4,sc(x,4))]);r[j]+=1;return r
   nex=reach.copy()
   for (b,s),r in reach.items():
    z=(b^(j+4),add(s,x))
    if z not in nex:
     rr=list(r);rr[j]+=1;nex[z]=tuple(rr)
   reach=nex
 return None
if __name__=='__main__':
 rows=[]
 for l in Path('swap104-domains.txt').read_text().splitlines():
  s,i,*v=l.split();v=list(map(int,v[1:]));y=v[:12];k=12;ds=[]
  while k<len(v):n=v[k];ds.append(v[k+1:k+n+1]);k+=n+1
  if any(len(d)>1 for d in ds):continue
  pp=list(profiles(y)); ws=[]
  for m in pp:
   w=witness(y,m);assert w is not None,(s,i,m);ws.append((m,w))
  rows.append((int(s),int(i),y,ws));print(s,i,len(pp),'max witness',max((sum(w) for m,w in ws),default=0),flush=True)
 Path('fixed104.json').write_text(json.dumps(rows))
