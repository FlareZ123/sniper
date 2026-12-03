"""Independent GL(5,2) automorphism enumeration and Burnside count.
Usage: python rank5_band_data.py upper_max lower_max
"""
from rank5_joint_sample_agent17 import SIGNATURES as S, terms
from functools import lru_cache
from collections import defaultdict
from itertools import permutations
import sys
@lru_cache(None)
def autom(core):
 s=S[core];span={0:0};basis=[]
 for x in s:
  if x not in span:
   span.update({y^x:z^(1<<len(basis)) for y,z in list(span.items())});basis.append(x)
 assert len(basis)==5
 codes=[span[x] for x in s];lookup={x:i for i,x in enumerate(s)};out=[]
 for images in permutations(s,5):
  mapped=[0]
  for v in images:mapped += [x^v for x in mapped]
  if len(set(mapped))!=32:continue
  if all(mapped[x] in lookup for x in codes):out.append(tuple(lookup[mapped[x]] for x in codes))
 return tuple(sorted(set(out)))

def cyc(P):
 V=set(range(len(P)));r=[]
 while V:
  i=min(V);k=0
  while i in V:V.remove(i);i=P[i];k+=1
  r.append(k)
 return tuple(r)

def coeff(cycles,M,L,need):
 dp={(0,0):1}
 for c in cycles:
  nd=defaultdict(int)
  for (m,r),v in dp.items():
   for ell in range(1,L+1):
    if m+c*ell<=M:nd[m+c*ell,min(need,r+(c if ell<=3 else 0))]+=v
  dp=nd
 return dp.get((M,need),0)

if __name__=='__main__':
 L=int(sys.argv[1]);lower=int(sys.argv[2]);assert 1<=lower<=L<=12
 for c,s in S.items():
  p=len(s);g=autom(c);t=terms(c)
  assert all(sum((a&v).bit_count()%2 for v in s)>=3 for a in range(1,32))
  with open(f'band-{c}-{L}-{lower}.txt','w') as f:
   print(p,len(g),len(t),file=f)
   for P in g:print(*P,file=f)
   for m,k,v in t:print(m,k,v,file=f)
   for M in range(48,56):
    z=sum(coeff(cyc(P),M,L,p-10)-coeff(cyc(P),M,lower-1,p-10) for P in g);assert z%len(g)==0;print(z//len(g),file=f)
