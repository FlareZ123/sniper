#!/usr/bin/env python3
"""Exact standard-library replay of the strict exterior for sharp unrestricted C6."""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
from pathlib import Path
import json,sys,gzip,importlib.util
def module(name,filename):
 spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(filename));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
verify=module('trace_replay','check-adaptive-sextic-cover-agent45.py').verify
K=Q(2304883,1000000);S0=Q(53,100);E0=Q(3,1000);SL=Q(444,1000);SH=Q(449,1000)
REGIONS=(((E0,Q(59,100)),(Q(0),Q(1)),(Q(1,3),S0)),((Q(0),E0),(Q(0),Q(1)),(Q(1,3),SL)),((Q(0),E0),(Q(0),Q(1)),(SH,S0)))
@lru_cache(None)
def point(p):
 e,t,s=p;a=Q(1,3)+e*(1+t)/3;b=Q(1,3)+e*(1-2*t)/3;c=Q(1,3)+e*(t-2)/3;return a,b,c,s
def target(s):return 2-(1-s)/K
def root_lower(q,D=10**14):
 lo=0;hi=D*2;assert q<Q(hi,D)**6
 while hi-lo>1:
  m=(lo+hi)//2
  if Q(m,D)**6<=q:lo=m
  else:hi=m
 return Q(lo,D),Q(hi,D)
def main(filename):
 assert Q(816,25)+Q(784,25)*S0**6<=target(S0)**6
 assert Q(816,25)+Q(784,25)==target(Q(1))**6
 sf=lambda t:(2-t)**6/(243*(2+t**6))
 assert sf(Q(739,1000))<SL**6<SH**6<sf(Q(725,1000))
 t=Q(732,1000);p=(64+2*(1-t)**6)/(729*(2+t**6));pl,pu=root_lower(p);sl,su=root_lower(sf(t));assert 2-3*pu>0 and 1-su>K*(2-3*pl)
 print('PASS strict rational cyclic lower witness >',K,flush=True)
 if str(filename).endswith('.gz'):
  with gzip.open(filename,'rt') as f:data=json.load(f)
 else:data=json.loads(Path(filename).read_text())
 assert Q(data['K'])==K and data['box'] is True
 rows=[]
 for cert in data['certs']:
  a,_=verify(cert);t=tuple(map(Q,cert['t']));h=6*sum(t)**5;rows.append(tuple(x*h for x in a))
 @lru_cache(None)
 def passed(p):
  l=point(p);p6=tuple(x**6 for x in l);tar=target(l[-1])**6;mask=0
  for i,a in enumerate(rows):
   if sum(v*w for v,w in zip(a,p6))<=tar:mask|=1<<i
  return mask
 stack=[(r,0) for r in REGIONS];nodes=leaves=depth=tri=discard=0
 while stack:
  box,d=stack.pop();nodes+=1;depth=max(depth,d);vs=tuple(product(*box));ls=[point(p) for p in vs]
  if all(a>s for a,b,c,s in ls) or all(c<0 for a,b,c,s in ls):leaves+=1;discard+=1;continue
  if all(1+s+2*c<=target(s) for a,b,c,s in ls):leaves+=1;tri+=1;continue
  mask=(1<<len(rows))-1
  for p in vs:
   mask &= passed(p)
   if not mask:break
  if mask:leaves+=1;continue
  assert d<60,'uncertified box'
  center=tuple((a+b)/2 for a,b in box)
  def edge(ax):
   others=[j for j in range(3) if j!=ax];v=[]
   for fixed in product(*(box[j] for j in others)):
    a=list(center);b=list(center);a[ax],b[ax]=box[ax]
    for i,j in enumerate(others):a[j]=b[j]=fixed[i]
    v.append(sum((x-y)**2 for x,y in zip(point(tuple(a)),point(tuple(b)))))
   return max(v)
  ax=max(range(3),key=edge);mid=center[ax];a=list(box);b=list(box);a[ax]=(box[ax][0],mid);b[ax]=(mid,box[ax][1]);stack.extend(((tuple(a),d+1),(tuple(b),d+1)))
 assert nodes==2*leaves-len(REGIONS)
 print('PASS BOX',K,'nodes',nodes,'leaves',leaves,'certs',len(rows),'depth',depth,'triangle',tri,'discard',discard,flush=True)
if __name__=='__main__':main(sys.argv[1])
