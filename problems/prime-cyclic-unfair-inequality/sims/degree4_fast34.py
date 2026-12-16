#!/usr/bin/env python3
import sys,math,itertools,time
from collections import Counter,defaultdict
from rational_sparse_gate34 import det_bareiss,factor,order,roots_split
from degree4_gate34 import ratio as generic

def norms(q,mode):
 seen=set();ns=set();out={};ws={};bad=0;orbits=0
 for s,t in itertools.combinations(range(2,q),2):
  I=(0,1,s,t)
  if I in seen:continue
  for a,b in itertools.permutations(I,2):
   z=pow((b-a)%q,-1,q);seen.add(tuple(sorted((x-a)*z%q for x in I)))
  orbits+=1
  exps=I if mode==3 else [(u+v)%q for u,v in itertools.combinations(I,2)]
  E=Counter(exps);z=abs(det_bareiss([[E[(i-j)%q] for j in range(q)] for i in range(q)]));n=len(exps)
  assert z and z%n==0;z//=n
  if z in ns:continue
  ns.add(z)
  for p,e in factor(z).items():
   if p==q:continue
   f=order(p,q);assert e%f==0
   if f>4:bad+=1;continue
   if e//f>out.get(p,0):out[p]=e//f;ws[p]=(s,t,z)
 return out,len(ns),bad,ws

def ratio(q,mode,p,e):
 if (p-1)%q:return generic(q,mode,p,e)
 m=p**e;rs=roots_split(p,e,q);ans=set()
 if mode==3:
  groups=defaultdict(list)
  for i,j in itertools.combinations(range(q),2):groups[(rs[i]+rs[j])%m].append((i,j))
  for i,j in itertools.combinations(range(q),2):
   for k,l in groups[-(rs[i]+rs[j])%m]:
    if j>=k:continue
    a,b,c,d=rs[i],rs[j],rs[k],rs[l]
    A=a*b%m;B=c*d%m;C=(a+b)%m;D=(c+d)%m
    ans.add((A*B%m,-(A*D+B*C)%m,(A+B+C*D)%m,0,1))
 else:
  for a,b,c,d in itertools.combinations(rs,4):
   A=a*b%m;B=c*d%m;C=(a+b)%m;D=(c+d)%m
   if (A+B+C*D)%m:continue
   ans.add((A*B%m,-(A*D+B*C)%m,0,-(C+D)%m,1))
 return sorted(ans)

def data(q,mode):
 bs=norms(q,mode)[0];out=[]
 for p,e in sorted(bs.items()):
  rr=[]
  for v in range(1,e+1):
   rs=ratio(q,mode,p,v)
   if rs:rr.append((p**v,rs))
  if rr:out.append((p,rr))
 return out

if __name__=='__main__':
 qs=[int(x) for x in sys.argv[1:] if x!='--scan']
 if '--scan' in sys.argv:
  import degree4_kbounded34 as kb
  kb.norms=norms;kb.ratio=ratio
  for q in qs:kb.scan(q)
 else:
  for q in qs:
   for mode in [3,2]:
    tm=time.monotonic();ds=data(q,mode)
    print(q,mode,[(p,[(m,len(rs)) for m,rs in rr]) for p,rr in ds], 'classes',math.prod(1+sum(len(rs) for m,rs in rr) for p,rr in ds)-1,'sec',time.monotonic()-tm,flush=True)
