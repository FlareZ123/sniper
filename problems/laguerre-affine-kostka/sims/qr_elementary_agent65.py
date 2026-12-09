from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import comb,factorial,prod
import argparse,time
from pathlib import Path

def vectors(w,n):
 if w==0:
  if n==0:yield ()
  return
 for a in range(n+1):
  for b in vectors(w-1,n-a):yield (a,)+b

def build(w,r):
 @lru_cache(None)
 def orbit(mu):return factorial(w)//prod(factorial(v) for v in Counter(mu).values())
 @lru_cache(None)
 def multiply(mu,k):
  groups=tuple(Counter(mu).items());out=defaultdict(int)
  def go(j,left,vals,wt):
   if j==len(groups):
    if not left:out[tuple(sorted(vals,reverse=True))]+=wt
    return
   a,b=groups[j]
   for q in range(min(b,left)+1):go(j+1,left-q,vals+(a+1,)*q+(a,)*(b-q),wt*comb(b,q))
  go(0,k,(),1)
  res={}
  for nu,c in out.items():
   z=c*orbit(mu);d=orbit(nu);assert z%d==0;res[nu]=z//d
  return res
 @lru_cache(None)
 def elem(mu):
  if not mu[0]:return {mu:1}
  k=sum(x>0 for x in mu); prior=tuple(max(0,x-1) for x in mu);out=defaultdict(int)
  for nu,c in elem(prior).items():
   for eta,d in multiply(nu,k).items():out[eta]+=c*d
  return dict(out)
 def to_mu(a):return tuple(sum(a[i:]) for i in range(w))
 def to_alpha(mu):return tuple(mu[i]-(mu[i+1] if i+1<w else 0) for i in range(w))
 def from_mon(vals):
  vals=defaultdict(int,vals);out={}
  # Each elementary-product basis expansion has exponents no larger than its leading mu_1.
  while vals:
   mu=max(vals);v=vals.pop(mu)
   if not v:continue
   out[to_alpha(mu)]=v
   E=elem(mu);assert E.get(mu)==1 and max(E)==mu
   for nu,c in E.items():
    if nu!=mu:vals[nu]-=c*v
  return out
 @lru_cache(None)
 def apply_mon(mu):
  # Choose per variable: absent from selected set, differentiated, or incremented.
  groups=tuple(Counter(mu).items());out=defaultdict(int)
  def go(j,left,vals,wt):
   if j==len(groups):
    if not left:out[tuple(sorted(vals,reverse=True))]+=wt
    return
   a,b=groups[j]
   for up in range(min(b,left)+1):
    for diff in range(min(b-up,left-up)+1):
     if a==0 and diff:continue
     go(j+1,left-up-diff,vals+(a+1,)*up+(a,)*(b-up),wt*comb(b,up)*comb(b-up,diff)*a**diff)
  go(0,r,(),1)
  res={}
  for nu,c in out.items():
   z=c*orbit(mu);d=orbit(nu);assert z%d==0;res[nu]=z//d
  return res
 def apply_elem(a):
  vals=defaultdict(int)
  for mu,c in elem(to_mu(a)).items():
   for nu,d in apply_mon(mu).items():vals[nu]+=c*d
  return from_mon(vals)
 P={}; trans=defaultdict(dict)
 for k in range(r+1):
  for a in vectors(w,k):
   out=defaultdict(int,apply_elem(a))
   for b in product(*(range(x+1) for x in a)):
    if b==a:continue
    z=prod(comb(x,y) for x,y in zip(a,b));d=tuple(x-y for x,y in zip(a,b))
    for c,v in P[b].items():out[tuple(x+y for x,y in zip(c,d))]-=z*v
   P[a]={c:v for c,v in out.items() if v}
   for c,v in P[a].items():trans[tuple(x-y for x,y in zip(c,a))][a]=v
 return P,trans

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('w',type=int);p.add_argument('directory',type=Path);args=p.parse_args()
 assert 3<=args.w<=6;args.directory.mkdir(parents=True,exist_ok=True)
 for r in range(3,args.w+1):
  start=time.monotonic();P,T=build(args.w,r)
  with (args.directory/f'qr_{args.w}_{r}.txt').open('w') as f:
   print(len(T),file=f)
   for d,cs in sorted(T.items()):
    print(*d,len(cs),file=f)
    for b,v in sorted(cs.items()):print(*b,v,file=f)
  print('width',args.w,'r',r,'differential terms',sum(map(len,P.values())),'shifts',len(T),'seconds',time.monotonic()-start,flush=True)
