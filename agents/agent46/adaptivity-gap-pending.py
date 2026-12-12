from itertools import combinations
from functools import lru_cache
from math import ceil
import importlib.util
from pathlib import Path
p=Path(__file__).with_name('lollipop-pending.py')
if not p.exists(): p=Path(__file__).with_name('lollipop_check_agent46.py')
spec=importlib.util.spec_from_file_location('lollipop',p)
mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
deck,word,at=mod.deck,mod.word,mod.at

def histograms(r):
 H=r-1;bs=[j%2 for j in range(r)];D=[]
 for d in range(H):
  a=bs.copy();a[d]^=1;a[d+1]^=1;D.append(deck(word(a),(0,1,0)))
 return [[at(A,s) for A in D] for s in range(1,2*r+4)]

def partition(values):
 groups={}
 for i,v in enumerate(values):groups[v]=groups.get(v,0)|(1<<i)
 return tuple(sorted(groups.values()))

def check(r,exhaustive):
 H=r-1;h=H//2;hs=histograms(r)
 parts=sorted(set(partition(v) for v in hs));
 def qset(sizes):return len({tuple(hs[s-1][i] for s in sizes) for i in range(H)})
 k,rem=divmod(h,3);sizes=[2*j+5 for a in range(k) for j in (3*a,3*a+1)]
 if rem==1:sizes.append(2*(h-1)+2)
 if rem==2:sizes.append(2*(h-2)+4)
 assert len(sizes)==ceil((H-1)/3) and qset(sizes)==H
 for q in range(ceil((H-1)/3)):
  a,b=divmod(q,2);sizes=[2*j+5 for u in range(a) for j in (3*u,3*u+1)]
  if b:sizes.append(2*(3*a)+4)
  assert len(sizes)==q and qset(sizes)==min(H,3*q+1),(r,q,sizes,qset(sizes))
 if exhaustive:
  P={( (1<<H)-1,)}
  for q in range(ceil((H-1)/3)+1):
   assert max(map(len,P))==min(H,3*q+1),(r,q,max(map(len,P)))
   if q<ceil((H-1)/3):P={tuple(sorted(x&y for x in p for y in t if x&y)) for p in P for t in parts}
  @lru_cache(None)
  def best(mask,q):
   if not mask:return 0
   if q==0 or mask.bit_count()==1:return 1
   return max(sum(best(mask&b,q-1) for b in p if mask&b) for p in parts)
  for q in range(ceil(H/4)+1):
   expected=1 if q==0 else min(H,4*q)
   assert best((1<<H)-1,q)==expected,(r,q,best((1<<H)-1,q),expected)
 return H,ceil((H-1)/3),ceil(H/4)

if __name__=='__main__':
 for r in range(3,18,2):print('exact',r,check(r,True),flush=True)
 for r in list(range(19,42,2))+[49,65,97,129]:print('construction',r,check(r,False),flush=True)
 print('PASS')
