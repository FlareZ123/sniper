#!/usr/bin/env python3
import sys,math,itertools,time
from collections import Counter
from rational_sparse_gate34 import det_bareiss,factor,order

def norms(q,mode):
 seen=set();out={};ws={};bad=0
 for s,t in itertools.combinations(range(2,q),2):
  I=(0,1,s,t)
  exps=I if mode==3 else [(u+v)%q for u,v in itertools.combinations(I,2)]
  E=Counter(exps)
  z=abs(det_bareiss([[E[(i-j)%q] for j in range(q)] for i in range(q)]));n=len(exps)
  assert z and z%n==0
  z//=n
  if z in seen:continue
  seen.add(z)
  fs=factor(z)
  for p,e in fs.items():
   if p==q:continue
   f=order(p,q);assert e%f==0
   if f>4:bad+=1;continue
   if e//f>out.get(p,0):out[p]=e//f;ws[p]=(s,t,z)
 return out,len(seen),bad,ws
if __name__=='__main__':
 for q in map(int,sys.argv[1:] or [11,13,17,19,23]):
  for mode in [3,2]:
   tm=time.monotonic();b,n,bad,w=norms(q,mode);print(q,mode,'norms',n,'bounds',b,'prod',math.prod(p**e for p,e in b.items()),'bad',bad,'secs',time.monotonic()-tm,flush=True)
