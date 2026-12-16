from six_gate import *
import pickle,sys
from collections import defaultdict

def combine_survivors(surv,t=6):
 by=defaultdict(list)
 for i,v in enumerate(surv):by[len(v[0][1])].append(i)
 def rec(left,k,small,lo,hi):
  if left==0:
   yield tuple(surv[i] for i in k),lo,hi;return
  for e in range(small,left+1):
   for i in by[e]:
    if k and len(surv[k[-1]][0][1])==e and i<k[-1]:continue
    a,b=surv[i][-2:];l=max(lo,a);h=min(hi,b)
    if l>h or h<=0:continue
    yield from rec(left-e,k+[i],e,l,h)
 yield from rec(t,[],1,F(0),F(1))

def flatten_surv(cs):
 comp=flatten([x[0] for x in cs]);
 if comp is None:return None
 ed=[];rem=[];groups=[]
 for i,(c,ed0,rem0,lo,hi) in enumerate(cs):
  offset=len(rem);ed.extend((j+offset,k+offset,cnt,ell) for j,k,cnt,ell in ed0);rem+=rem0;groups.extend([i]*len(rem0))
 return comp,tuple(ed),rem,groups
