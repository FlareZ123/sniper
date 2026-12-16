#!/usr/bin/env python3
"""Necessary local two-hole test for row twins of V in any fixed resolution.
Enumerates the V column patterns and K columns at a pair of twin holes; each
K column must cover all A rows but its hole. No global existence asserted.
"""
from local_shapes import init
from shapes import shapes
from functools import lru_cache
import sys
N=25;ALL=(1<<N)-1

def bits(m):
 while m:
  b=m&-m;yield b.bit_length()-1;m^=b

def hole_test(h, masks, dom, t):
 e=h//2;pair=3<<(2*e)
 # K_h contains its own hole, no partner, plus a whole resolution-type mask.
 # T is not assumed to be an actual V column.
 out=[];calls=0
 for T in masks:
  if T&pair:continue
  # For A K_h=1-e_h, each selected A column avoids h.
  cols=list(bits(T)); opts={j:tuple(m^(1<<j) for m in dom[j] if not m&(1<<h)) for j in cols}
  if any(not a for a in opts.values()):continue
  @lru_cache(None)
  def can(left,used):
   nonlocal calls
   calls+=1
   if not left:return used==ALL^(1<<h)
   ds=[];u=used
   for j in bits(left):
    a=[m for m in opts[j] if not m&used]
    if not a:return False
    ds.append((len(a),j,a))
    for m in a:u|=m
   if u!=ALL^(1<<h):return False
   _,j,a=min(ds)
   return any(can(left^(1<<j),used|m) for m in a)
  good=[]
  for m in dom[h]:
   if can(T,m^(1<<h)):good.append(m)
  if good:out.append((T|(1<<h),tuple(good)))
 return out,calls

def pair_test(e,masks,dom,t):
 x,y=2*e,2*e+1
 a,c1=hole_test(x,masks,dom,t)
 if not a:return False,c1,0,0
 b,c2=hole_test(y,masks,dom,t)
 if not b:return False,c1+c2,len(a),0
 for L,am in a:
  for M,bm in b:
   if L&M:continue
   if any(v&w==(3<<x) for v in am for w in bm):return True,c1+c2,len(a),len(b)
 return False,c1+c2,len(a),len(b)

def check(t,i,s):
 edges,blocks,labels,masks,dom=init(s)
 if not all(dom):return 'empty-domain',0,-1
 calls=0
 # Try pair with fewest possible V columns first.
 for e in sorted(range(t),key=lambda e:len(dom[2*e])+len(dom[2*e+1])):
  yes,c,a,b=pair_test(e,masks,dom,t);calls+=c
  if not yes:return 'two-hole',calls,e
 return 'survive',calls,-1

if __name__=='__main__':
 t=int(sys.argv[1]);ss=shapes(t);lo=int(sys.argv[2]) if len(sys.argv)>2 else 0;hi=int(sys.argv[3]) if len(sys.argv)>3 else len(ss)
 for i in range(lo,hi):
  result=check(t,i,ss[i]);print(t,i,*result,flush=True)
